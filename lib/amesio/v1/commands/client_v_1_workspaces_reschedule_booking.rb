# frozen_string_literal: true

# Copyright (c) Amesio <support@amesio.com>

# Move a booking to a new range.
#
# See: https://amesio.com/business/docs/api/operation/client.v1.workspaces.rescheduleBooking

module Amesio
  module V1
    module Commands
      class ClientV1WorkspacesRescheduleBookingCommand < Command
        # Create a new ClientV1WorkspacesRescheduleBookingCommand.
        #
        # @param headers [Hash] Extra request headers for this call.
        # @param params [Hash] Path parameters.
        # @param query [Hash, nil] Query string parameters.
        # @param body [Object, nil] Request body.
        def initialize(headers: {}, params: nil, query: nil, body: nil)
          super(
            path: "/v1/workspaces/{workspaceId}/bookings/{bookingId}/reschedule",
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
