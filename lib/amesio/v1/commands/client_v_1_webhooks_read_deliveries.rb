# frozen_string_literal: true

# Copyright (c) Amesio <support@amesio.com>

# List the delivery history of a webhook subscription (paginated).
#
# See: https://amesio.com/business/docs/api/operation/client.v1.webhooks.listWebhookDeliveries

module Amesio
  module V1
    module Commands
      class ClientV1WebhooksReadDeliveriesCommand < Command
        # Create a new ClientV1WebhooksReadDeliveriesCommand.
        #
        # @param headers [Hash] Extra request headers for this call.
        # @param params [Hash] Path parameters.
        # @param query [Hash, nil] Query string parameters.
        def initialize(headers: {}, params: nil, query: nil)
          super(
            path: "/v1/integrations/webhooks/{webhookId}/deliveries",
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
