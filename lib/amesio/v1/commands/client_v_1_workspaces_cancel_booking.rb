# frozen_string_literal: true

# Copyright (c) Amesio <support@amesio.com>

# Cancel a booking of the workspace.
#
# See: https://amesio.com/business/docs/api/operation/client.v1.workspaces.cancelWorkspaceBooking

module Amesio
  module V1
    module Commands
      class ClientV1WorkspacesCancelBookingCommand < Command
        # Create a new ClientV1WorkspacesCancelBookingCommand.
        #
        # @param headers [Hash] Extra request headers for this call.
        # @param params [Hash] Path parameters.
        # @param query [Hash, nil] Query string parameters.
        def initialize(headers: {}, params: nil, query: nil)
          super(
            path: "/v1/workspaces/{workspaceId}/bookings/{bookingId}/cancel",
            method: "post",
            headers: headers,
            params: params,
            query: query,
          )
        end
      end
    end
  end
end
