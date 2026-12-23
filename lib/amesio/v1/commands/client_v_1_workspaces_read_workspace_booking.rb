# frozen_string_literal: true

# Copyright (c) Amesio <support@amesio.com>

# Read one booking of a workspace by ID.
#
# See: https://amesio.com/business/docs/api/operation/client.v1.workspaces.readWorkspaceBooking

module Amesio
  module V1
    module Commands
      class ClientV1WorkspacesReadWorkspaceBookingCommand < Command
        # Create a new ClientV1WorkspacesReadWorkspaceBookingCommand.
        #
        # @param headers [Hash] Extra request headers for this call.
        # @param params [Hash] Path parameters.
        # @param query [Hash, nil] Query string parameters.
        def initialize(headers: {}, params: nil, query: nil)
          super(
            path: "/v1/workspaces/{workspaceId}/bookings/{bookingId}",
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
