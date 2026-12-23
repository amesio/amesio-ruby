# frozen_string_literal: true

# Copyright (c) Amesio <support@amesio.com>

# Cancel an event the app added.
#
# See: https://amesio.com/business/docs/api/operation/client.v1.apps.cancelAddedEvent

module Amesio
  module V1
    module Commands
      class ClientV1AppsCancelAddedEventCommand < Command
        # Create a new ClientV1AppsCancelAddedEventCommand.
        #
        # @param headers [Hash] Extra request headers for this call.
        # @param params [Hash] Path parameters.
        # @param query [Hash, nil] Query string parameters.
        def initialize(headers: {}, params: nil, query: nil)
          super(
            path: "/v1/apps/added-events/{externalRef}",
            method: "delete",
            headers: headers,
            params: params,
            query: query,
          )
        end
      end
    end
  end
end
