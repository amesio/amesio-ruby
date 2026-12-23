# frozen_string_literal: true

# Copyright (c) Amesio <support@amesio.com>

# List the time off the calling app wrote.
#
# See: https://amesio.com/business/docs/api/operation/client.v1.staff.listStaffTimeOff

module Amesio
  module V1
    module Commands
      class ClientV1StaffReadTimeOffCommand < Command
        # Create a new ClientV1StaffReadTimeOffCommand.
        #
        # @param headers [Hash] Extra request headers for this call.
        # @param params [Hash] Path parameters.
        # @param query [Hash, nil] Query string parameters.
        def initialize(headers: {}, params: nil, query: nil)
          super(
            path: "/v1/workspaces/{workspaceId}/staff/time-off",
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
