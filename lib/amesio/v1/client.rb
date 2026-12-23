# frozen_string_literal: true

# Copyright (c) Amesio <support@amesio.com>

require "net/http"
require "uri"
require "json"
require "securerandom"

module Amesio
  module V1
    # Configuration options for the API client.
    class ClientOptions
      # @return [String] Base URL for the API.
      attr_reader :endpoint

      # @return [String, nil] Workspace API key, sent as the X-API-Key header.
      attr_reader :api_key

      # @return [String, nil] OAuth access token, sent as Authorization: Bearer.
      attr_reader :access_token

      # @return [Hash] Default headers.
      attr_reader :headers

      # @return [Float] Request timeout in seconds.
      attr_reader :timeout

      # @return [Integer] Maximum number of retries.
      attr_reader :max_retries

      # @return [Float] Base delay in seconds for exponential backoff.
      attr_reader :retry_base_delay

      # @return [Array<String>, nil] Products named before amesio-ruby/<version> in X-User-Agent.
      attr_reader :user_agent_products

      # @return [Boolean] Whether the client sends no X-User-Agent.
      attr_reader :telemetry_disabled

      # @param endpoint [String] Base URL for the API.
      # @param api_key [String, nil] Workspace API key, sent as the X-API-Key header.
      # @param access_token [String, nil] OAuth access token, sent as Authorization: Bearer.
      # @param headers [Hash] Default headers to include in every request.
      # @param timeout [Float] Request timeout in seconds.
      # @param max_retries [Integer] Maximum number of retries for retryable errors.
      # @param retry_base_delay [Float] Base delay in seconds for exponential backoff.
      # @param user_agent_products [Array<String>, nil] Products that name what is built on this SDK,
      #   each "name/version", sent in this order before amesio-ruby/<version> in X-User-Agent.
      #   A malformed entry or one over 64 characters is dropped, and only the first eight are kept.
      # @param telemetry_disabled [Boolean] Send no X-User-Agent, and ignore
      #   user_agent_products. Setting the environment variable AMESIO_TELEMETRY_DISABLED to 1 or true
      #   does the same. Headers passed in headers are still sent.
      def initialize(endpoint: "https://api.amesio.com", api_key: nil, access_token: nil, headers: {}, timeout: 30.0, max_retries: 3, retry_base_delay: 0.5, user_agent_products: nil, telemetry_disabled: false)
        @endpoint = endpoint
        @api_key = api_key
        @access_token = access_token
        @headers = headers
        @timeout = timeout
        @max_retries = max_retries
        @retry_base_delay = retry_base_delay
        @user_agent_products = user_agent_products
        @telemetry_disabled = telemetry_disabled
      end
    end

    # HTTP client for communicating with the Amesio API.
    class Client
      VERSION = "1.0.8"

      # One product a caller names in front of the SDK: name/version, each half
      # an RFC 9110 token.
      PRODUCT = %r{\A[!\#$%&'*+.^_`|~0-9A-Za-z-]+/[!\#$%&'*+.^_`|~0-9A-Za-z-]+\z}
      MAX_PRODUCTS = 8
      MAX_PRODUCT_LENGTH = 64
      TELEMETRY_DISABLED_ENV = "AMESIO_TELEMETRY_DISABLED"
      CREDENTIAL_HEADERS = %w[x-api-key authorization].freeze

      # The well-formed entries of user_agent_products, in order, at most eight.
      # A malformed or overlong entry is dropped rather than raised: a library
      # that passes an undefined version must never break its users' requests.
      #
      # @param products [Array<String>, nil]
      # @return [Array<String>]
      def self.valid_products(products)
        return [] unless products.is_a?(Array)

        products
          .select { |product| product.is_a?(String) && product.length <= MAX_PRODUCT_LENGTH && PRODUCT.match?(product) }
          .first(MAX_PRODUCTS)
      end

      # The caller's products, then the SDK, e.g.
      # my-crm-sync/2.1.0 amesio-ruby/1.2.3.
      #
      # @param products [Array<String>, nil] See user_agent_products on #initialize.
      # @return [String]
      def self.user_agent(products = nil)
        [*valid_products(products), "amesio-ruby/#{VERSION}"].join(" ")
      end

      # Whether AMESIO_TELEMETRY_DISABLED is 1 or true, in any case, spaces ignored.
      #
      # @return [Boolean]
      def self.telemetry_disabled_by_env?
        %w[1 true].include?(ENV.fetch(TELEMETRY_DISABLED_ENV, "").strip.downcase)
      end

      # Create a new Client with the given configuration options.
      #
      # @param endpoint [String] Base URL for the API.
      # @param api_key [String, nil] Workspace API key, sent as the X-API-Key header.
      # @param access_token [String, nil] OAuth access token, sent as Authorization: Bearer.
      # @param headers [Hash] Default headers to include in every request.
      # @param timeout [Float] Request timeout in seconds.
      # @param max_retries [Integer] Maximum number of retries for retryable errors.
      # @param retry_base_delay [Float] Base delay in seconds for exponential backoff.
      # @param user_agent_products [Array<String>, nil] Products that name what is built on this SDK,
      #   each "name/version", sent in this order before amesio-ruby/<version> in X-User-Agent.
      #   A malformed entry or one over 64 characters is dropped, and only the first eight are kept.
      # @param telemetry_disabled [Boolean] Send no X-User-Agent, and ignore
      #   user_agent_products. Setting the environment variable AMESIO_TELEMETRY_DISABLED to 1 or true
      #   does the same. Headers passed in headers are still sent.
      def initialize(endpoint: "https://api.amesio.com", api_key: nil, access_token: nil, headers: {}, timeout: 30.0, max_retries: 3, retry_base_delay: 0.5, user_agent_products: nil, telemetry_disabled: false)
        if api_key && !api_key.empty? && access_token && !access_token.empty?
          raise ArgumentError, "Pass either api_key or access_token to the Amesio client, not both."
        end

        @endpoint = endpoint
        @max_retries = max_retries
        @retry_base_delay = retry_base_delay
        @timeout = timeout
        @telemetry_disabled = telemetry_disabled || self.class.telemetry_disabled_by_env?
        @user_agent = @telemetry_disabled ? nil : self.class.user_agent(user_agent_products)

        # The SDK names itself only in X-User-Agent and never sets User-Agent,
        # which stays Net::HTTP's own. Caller headers, User-Agent included, win.
        caller_names = headers.keys.map { |name| name.to_s.downcase }
        sdk_headers = @user_agent ? { "X-User-Agent" => @user_agent } : {}
        sdk_headers = sdk_headers.reject { |name, _| caller_names.include?(name.downcase) }

        @default_headers = sdk_headers.merge(headers).merge("Content-Type" => "application/json")

        @default_headers["X-API-Key"] = api_key if api_key && !api_key.empty?
        @default_headers["Authorization"] = "Bearer #{access_token}" if access_token && !access_token.empty?
      end

      # Send a command to the API with automatic retries.
      #
      # @param command [Command] The command instance to execute against the API.
      # @param raise_on_error [Boolean] If true, raises typed exceptions on non-2xx responses.
      # @param api_key [String, nil] A workspace API key for this request only, sent as X-API-Key
      #   in place of every credential the client carries. Every retry of the request carries it;
      #   the client is unchanged.
      # @param access_token [String, nil] An OAuth access token for this request only, sent as
      #   Authorization: Bearer in place of every credential the client carries. Pass api_key or
      #   access_token, not both. Headers set on the command itself still win.
      # @return [CommandResult] A result with success flag, status code, headers, and body.
      # @raise [ArgumentError] When both api_key and access_token are given. No request is sent.
      # @raise [AmesioError] On non-2xx responses (when raise_on_error is true).
      def send_command(command, raise_on_error: true, api_key: nil, access_token: nil)
        credential = request_credential(api_key, access_token)
        client = credential ? with_credential(credential) : self
        last_result = nil
        extra_headers = idempotency_headers(command)

        (@max_retries + 1).times do |attempt|
          last_result = execute_request(client, command, extra_headers)

          return last_result if last_result.success

          status = last_result.status_code.to_i

          break if !retryable?(status) || attempt == @max_retries

          delay = @retry_base_delay * (2**attempt)
          sleep(delay)
        end

        raise_for_status(last_result) if raise_on_error && last_result && !last_result.success

        last_result
      end

      # Execute an HTTP request against the API.
      #
      # @param method [String] HTTP method.
      # @param path [String] Request path.
      # @param headers [Hash] Request headers.
      # @param query [Hash, nil] Query parameters.
      # @param body [Object, nil] Request body.
      # @return [CommandResult] The result of the request.
      def execute(method:, path:, headers: {}, query: nil, body: nil)
        uri = URI.join(@endpoint, path)
        uri.query = URI.encode_www_form(query) if query

        request = build_request(method, uri, headers, body)
        response = Net::HTTP.start(uri.hostname, uri.port, use_ssl: uri.scheme == "https") do |http|
          http.read_timeout = @timeout
          http.open_timeout = @timeout
          http.request(request)
        end

        status_code = response.code.to_i
        response_body = response.body && !response.body.empty? ? JSON.parse(response.body) : nil

        CommandResult.new(
          success: status_code >= 200 && status_code < 300,
          status_code: response.code,
          headers: response.each_header.to_h,
          body: response_body
        )
      end

      protected

      attr_writer :default_headers

      private

      def execute_request(client, command, extra_headers)
        command.send(client, extra_headers)
      end

      # The header for a credential given to send_command, or nil when neither
      # is given. An empty string counts as not given, as on #initialize.
      def request_credential(api_key, access_token)
        has_api_key = api_key && !api_key.empty?
        has_access_token = access_token && !access_token.empty?

        raise ArgumentError, "Pass either api_key or access_token to send_command, not both." if has_api_key && has_access_token

        return { "X-API-Key" => api_key } if has_api_key
        return { "Authorization" => "Bearer #{access_token}" } if has_access_token

        nil
      end

      # A copy of this client for one call, whose default headers carry the
      # given credential in place of every credential this client carries, from
      # api_key, access_token or headers, in any case. This client is untouched,
      # so concurrent calls never see each other's credential.
      def with_credential(credential)
        headers = @default_headers.reject { |name, _| CREDENTIAL_HEADERS.include?(name.to_s.downcase) }

        dup.tap { |client| client.default_headers = headers.merge(credential) }
      end

      # One Idempotency-Key per logical call, reused by every retry of it: a
      # retried POST or PATCH whose first attempt reached the server would
      # otherwise apply twice. A key the caller set on the command is kept.
      def idempotency_headers(command)
        return {} unless %w[POST PATCH].include?(command.method.to_s.upcase)
        return {} if command.headers.keys.any? { |name| name.to_s.casecmp?("idempotency-key") }

        { "Idempotency-Key" => SecureRandom.uuid }
      end

      def retryable?(status_code)
        status_code == 429 || status_code >= 500
      end

      def raise_for_status(result)
        status = result.status_code.to_i
        return if status >= 200 && status < 300

        message = ""
        message = result.body["message"] if result.body.is_a?(Hash) && result.body.key?("message")

        error_class = case status
                      when 400 then ValidationError
                      when 401 then UnauthorizedError
                      when 403 then ForbiddenError
                      when 404 then NotFoundError
                      when 409 then ConflictError
                      when 429 then RateLimitError
                      when 500..599 then ServerError
                      else AmesioError
                      end

        raise error_class.new(message: message, status_code: status, body: result.body)
      end

      def build_request(method, uri, headers, body)
        klass = case method.downcase
                when "get" then Net::HTTP::Get
                when "post" then Net::HTTP::Post
                when "put" then Net::HTTP::Put
                when "patch" then Net::HTTP::Patch
                when "delete" then Net::HTTP::Delete
                end

        request = klass.new(uri)
        @default_headers.merge(headers).each { |key, value| request[key] = value }
        request.body = JSON.generate(body) if body
        request
      end
    end
  end
end
