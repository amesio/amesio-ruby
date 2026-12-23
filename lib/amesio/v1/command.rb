# frozen_string_literal: true

# Copyright (c) Amesio <support@amesio.com>

require "erb"

module Amesio
  module V1
    # Result of an API command execution.
    CommandResult = Struct.new(:success, :status_code, :headers, :body, keyword_init: true)

    # Encapsulates an API request with typed input and HTTP transport logic.
    class Command
      attr_reader :path, :method, :headers, :params, :query, :body

      # Create a new Command.
      #
      # @param path [String] URL path template.
      # @param method [String] HTTP method.
      # @param headers [Hash] Request headers.
      # @param params [Hash, nil] Path parameters.
      # @param query [Hash, nil] Query string parameters.
      # @param body [Object, nil] Request body.
      def initialize(path:, method:, headers: {}, params: nil, query: nil, body: nil)
        @path = path
        @method = method
        @headers = headers
        @params = params
        @query = query
        @body = body
      end

      # Execute the command against the API client.
      #
      # @param client [Client] The client to use for sending the request.
      # @param extra_headers [Hash] Headers added under the command's own (which win).
      # @return [CommandResult] A result with success flag, status code, headers, and body.
      def send(client, extra_headers = {})
        client.execute(
          method: @method,
          path: compile_path,
          headers: extra_headers.merge(@headers),
          query: @query,
          body: @body
        )
      end

      private

      def compile_path
        return @path unless @params

        # Each value is one path segment: "/", "?" and "#" must not reshape the URL.
        @path.gsub(/\{([a-zA-Z0-9]+)\}/) do |match|
          key = Regexp.last_match(1)
          if @params.key?(key)
            ERB::Util.url_encode(@params[key].to_s)
          elsif @params.key?(key.to_sym)
            ERB::Util.url_encode(@params[key.to_sym].to_s)
          else
            match
          end
        end
      end
    end
  end
end
