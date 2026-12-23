# frozen_string_literal: true

# Copyright (c) Amesio <support@amesio.com>

# Delete a webhook subscription.
#
# See: https://amesio.com/business/docs/api/operation/client.v1.webhooks.deleteWebhookSubscription

module Amesio
  module V1
    module Commands
      class ClientV1WebhooksDeleteOneCommand < Command
        # Create a new ClientV1WebhooksDeleteOneCommand.
        #
        # @param headers [Hash] Extra request headers for this call.
        # @param params [Hash] Path parameters.
        # @param query [Hash, nil] Query string parameters.
        def initialize(headers: {}, params: nil, query: nil)
          super(
            path: "/v1/integrations/webhooks/{webhookId}",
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
