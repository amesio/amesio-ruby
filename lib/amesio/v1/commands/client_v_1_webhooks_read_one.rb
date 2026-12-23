# frozen_string_literal: true

# Copyright (c) Amesio <support@amesio.com>

# Get a webhook subscription by ID.
#
# See: https://amesio.com/business/docs/api/operation/client.v1.webhooks.getWebhookSubscription

module Amesio
  module V1
    module Commands
      class ClientV1WebhooksReadOneCommand < Command
        # Create a new ClientV1WebhooksReadOneCommand.
        #
        # @param headers [Hash] Extra request headers for this call.
        # @param params [Hash] Path parameters.
        # @param query [Hash, nil] Query string parameters.
        def initialize(headers: {}, params: nil, query: nil)
          super(
            path: "/v1/integrations/webhooks/{webhookId}",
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
