# frozen_string_literal: true

# Copyright (c) Amesio <support@amesio.com>

# Find a client by email, phone or external reference, and fill it or create it.
#
# See: https://amesio.com/business/docs/api/operation/client.v1.workspaces.upsertWorkspaceClient

module Amesio
  module V1
    module Commands
      class ClientV1WorkspacesUpsertClientCommand < Command
        # Create a new ClientV1WorkspacesUpsertClientCommand.
        #
        # @param headers [Hash] Extra request headers for this call.
        # @param params [Hash] Path parameters.
        # @param query [Hash, nil] Query string parameters.
        # @param body [Object, nil] Request body.
        def initialize(headers: {}, params: nil, query: nil, body: nil)
          super(
            path: "/v1/workspaces/{workspaceId}/clients/upsert",
            method: "post",
            headers: headers,
            params: params,
            query: query,
            body: body,
          )
        end
      end
    end
  end
end
