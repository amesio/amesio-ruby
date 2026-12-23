# frozen_string_literal: true

# Copyright (c) Amesio <support@amesio.com>

# List a workspace's invoices without the payer (paginated).
#
# See: https://amesio.com/business/docs/api/operation/client.v1.finance.listWorkspaceInvoiceSummaries

module Amesio
  module V1
    module Commands
      class ClientV1FinanceReadInvoiceSummariesCommand < Command
        # Create a new ClientV1FinanceReadInvoiceSummariesCommand.
        #
        # @param headers [Hash] Extra request headers for this call.
        # @param params [Hash] Path parameters.
        # @param query [Hash, nil] Query string parameters.
        def initialize(headers: {}, params: nil, query: nil)
          super(
            path: "/v1/workspaces/{workspaceId}/invoice-summaries",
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
