# frozen_string_literal: true

# Copyright (c) Amesio <support@amesio.com>

# Check a booking in at the front desk.
#
# See: https://amesio.com/business/docs/api/operation/client.v1.workspaces.checkInBooking

module Amesio
  module V1
    module Commands
      class ClientV1WorkspacesCheckInBookingCommand < Command
        # Create a new ClientV1WorkspacesCheckInBookingCommand.
        #
        # @param headers [Hash] Extra request headers for this call.
        # @param params [Hash] Path parameters.
        # @param query [Hash, nil] Query string parameters.
        def initialize(headers: {}, params: nil, query: nil)
          super(
            path: "/v1/workspaces/{workspaceId}/bookings/{bookingId}/check-in",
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
