# frozen_string_literal: true

# Copyright (c) Amesio <support@amesio.com>

# Partial update of a webhook subscription.
#
# See: https://amesio.com/business/docs/api/operation/client.v1.webhooks.updateWebhookSubscription

module Amesio
  module V1
    module Commands
      class ClientV1WebhooksUpdateOneCommand < Command
        # Create a new ClientV1WebhooksUpdateOneCommand.
        #
        # @param headers [Hash] Extra request headers for this call.
        # @param params [Hash] Path parameters.
        # @param query [Hash, nil] Query string parameters.
        # @param body [Object, nil] Request body.
        def initialize(headers: {}, params: nil, query: nil, body: nil)
          super(
            path: "/v1/integrations/webhooks/{webhookId}",
            method: "patch",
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
