# frozen_string_literal: true

# Copyright (c) Amesio <support@amesio.com>

# List all webhook subscriptions.
#
# See: https://amesio.com/business/docs/api/operation/client.v1.webhooks.listWebhookSubscriptions

module Amesio
  module V1
    module Commands
      class ClientV1WebhooksReadManyCommand < Command
        # Create a new ClientV1WebhooksReadManyCommand.
        #
        # @param headers [Hash] Extra request headers for this call.
        # @param params [Hash] Path parameters.
        # @param query [Hash, nil] Query string parameters.
        def initialize(headers: {}, params: nil, query: nil)
          super(
            path: "/v1/integrations/webhooks",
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
