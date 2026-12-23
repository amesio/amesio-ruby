# frozen_string_literal: true

# Copyright (c) Amesio <support@amesio.com>

# Read a workspace client by ID.
#
# See: https://amesio.com/business/docs/api/operation/client.v1.workspaces.readWorkspaceClient

module Amesio
  module V1
    module Commands
      class ClientV1WorkspacesReadClientCommand < Command
        # Create a new ClientV1WorkspacesReadClientCommand.
        #
        # @param headers [Hash] Extra request headers for this call.
        # @param params [Hash] Path parameters.
        # @param query [Hash, nil] Query string parameters.
        def initialize(headers: {}, params: nil, query: nil)
          super(
            path: "/v1/workspaces/{workspaceId}/clients/{clientId}",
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
