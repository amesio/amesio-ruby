# frozen_string_literal: true

# Copyright (c) Amesio <support@amesio.com>

# Get one workspace invoice without the payer.
#
# See: https://amesio.com/business/docs/api/operation/client.v1.finance.getWorkspaceInvoiceSummary

module Amesio
  module V1
    module Commands
      class ClientV1FinanceReadInvoiceSummaryCommand < Command
        # Create a new ClientV1FinanceReadInvoiceSummaryCommand.
        #
        # @param headers [Hash] Extra request headers for this call.
        # @param params [Hash] Path parameters.
        # @param query [Hash, nil] Query string parameters.
        def initialize(headers: {}, params: nil, query: nil)
          super(
            path: "/v1/workspaces/{workspaceId}/invoice-summaries/{invoiceId}",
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
