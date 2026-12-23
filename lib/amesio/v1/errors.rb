# frozen_string_literal: true

# Copyright (c) Amesio <support@amesio.com>

module Amesio
  module V1
    # Base error for all Amesio API errors.
    class AmesioError < StandardError
      # @return [Integer] HTTP status code.
      attr_reader :status_code

      # @return [Object, nil] Raw response body.
      attr_reader :body

      # @param message [String] Human-readable error message.
      # @param status_code [Integer] HTTP status code.
      # @param body [Object, nil] Raw response body.
      def initialize(message: "", status_code: 0, body: nil)
        super(message)
        @status_code = status_code
        @body = body
      end
    end

    # Raised when the request input is invalid (400).
    class ValidationError < AmesioError; end

    # Raised when authentication fails (401).
    class UnauthorizedError < AmesioError; end

    # Raised when the user lacks permission (403).
    class ForbiddenError < AmesioError; end

    # Raised when the resource is not found (404).
    class NotFoundError < AmesioError; end

    # Raised when a resource conflict occurs (409).
    class ConflictError < AmesioError; end

    # Raised when the rate limit is exceeded (429).
    class RateLimitError < AmesioError; end

    # Raised when the server encounters an error (5xx).
    class ServerError < AmesioError; end
  end
end
