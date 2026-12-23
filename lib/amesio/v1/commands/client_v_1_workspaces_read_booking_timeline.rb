# frozen_string_literal: true

# Copyright (c) Amesio <support@amesio.com>

# Read the history of a booking.
#
# See: https://amesio.com/business/docs/api/operation/client.v1.workspaces.readBookingTimeline

module Amesio
  module V1
    module Commands
      class ClientV1WorkspacesReadBookingTimelineCommand < Command
        # Create a new ClientV1WorkspacesReadBookingTimelineCommand.
        #
        # @param headers [Hash] Extra request headers for this call.
        # @param params [Hash] Path parameters.
        # @param query [Hash, nil] Query string parameters.
        def initialize(headers: {}, params: nil, query: nil)
          super(
            path: "/v1/workspaces/{workspaceId}/bookings/{bookingId}/timeline",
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
