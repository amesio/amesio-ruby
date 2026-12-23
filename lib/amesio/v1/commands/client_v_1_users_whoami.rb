# frozen_string_literal: true

# Copyright (c) Amesio <support@amesio.com>

# Get the authenticated user identity.
#
# See: https://amesio.com/business/docs/api/operation/client.v1.users.whoAmI

module Amesio
  module V1
    module Commands
      class ClientV1UsersWhoamiCommand < Command
        # Create a new ClientV1UsersWhoamiCommand.
        #
        # @param headers [Hash] Extra request headers for this call.
        # @param params [Hash] Path parameters.
        # @param query [Hash, nil] Query string parameters.
        def initialize(headers: {}, params: nil, query: nil)
          super(
            path: "/v1/auth/whoami",
            method: "get",
            headers: headers,
            params: params,
            query: query,
          )
        end
      end
    end
  end
end
