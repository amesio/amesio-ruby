# frozen_string_literal: true

# Copyright (c) Amesio <support@amesio.com>

# Send a past delivery to the subscription again.
#
# See: https://amesio.com/business/docs/api/operation/client.v1.webhooks.replayWebhookDelivery

module Amesio
  module V1
    module Commands
      class ClientV1WebhooksReplayDeliveryCommand < Command
        # Create a new ClientV1WebhooksReplayDeliveryCommand.
        #
        # @param headers [Hash] Extra request headers for this call.
        # @param params [Hash] Path parameters.
        # @param query [Hash, nil] Query string parameters.
        def initialize(headers: {}, params: nil, query: nil)
          super(
            path: "/v1/integrations/webhooks/{webhookId}/deliveries/{deliveryId}/replay",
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
