# frozen_string_literal: true

# Copyright (c) Amesio <support@amesio.com>

# Write a staff member's time off under the app's own reference.
#
# See: https://amesio.com/business/docs/api/operation/client.v1.staff.upsertStaffTimeOff

module Amesio
  module V1
    module Commands
      class ClientV1StaffUpsertTimeOffCommand < Command
        # Create a new ClientV1StaffUpsertTimeOffCommand.
        #
        # @param headers [Hash] Extra request headers for this call.
        # @param params [Hash] Path parameters.
        # @param query [Hash, nil] Query string parameters.
        # @param body [Object, nil] Request body.
        def initialize(headers: {}, params: nil, query: nil, body: nil)
          super(
            path: "/v1/workspaces/{workspaceId}/staff/{memberId}/time-off/{externalRef}",
            method: "put",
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
