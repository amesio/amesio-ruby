# frozen_string_literal: true

# Copyright (c) Amesio <support@amesio.com>

require_relative "amesio/v1/errors"
require_relative "amesio/v1/client"
require_relative "amesio/v1/command"
require_relative "amesio/v1/commands/client_v_1_apps_cancel_added_event"
require_relative "amesio/v1/commands/client_v_1_apps_update_added_event"
require_relative "amesio/v1/commands/client_v_1_events_create_event"
require_relative "amesio/v1/commands/client_v_1_events_create_event_invite"
require_relative "amesio/v1/commands/client_v_1_finance_read_invoice_summary"
require_relative "amesio/v1/commands/client_v_1_finance_read_invoice_summaries"
require_relative "amesio/v1/commands/client_v_1_finance_read_workspace_payments"
require_relative "amesio/v1/commands/client_v_1_staff_read_time_off"
require_relative "amesio/v1/commands/client_v_1_staff_remove_time_off"
require_relative "amesio/v1/commands/client_v_1_staff_upsert_time_off"
require_relative "amesio/v1/commands/client_v_1_users_whoami"
require_relative "amesio/v1/commands/client_v_1_webhooks_create_one"
require_relative "amesio/v1/commands/client_v_1_webhooks_delete_one"
require_relative "amesio/v1/commands/client_v_1_webhooks_read_one"
require_relative "amesio/v1/commands/client_v_1_webhooks_read_deliveries"
require_relative "amesio/v1/commands/client_v_1_webhooks_read_many"
require_relative "amesio/v1/commands/client_v_1_webhooks_replay_delivery"
require_relative "amesio/v1/commands/client_v_1_webhooks_rotate_secret"
require_relative "amesio/v1/commands/client_v_1_webhooks_test_one"
require_relative "amesio/v1/commands/client_v_1_webhooks_update_one"
require_relative "amesio/v1/commands/client_v_1_workspaces_approve_booking"
require_relative "amesio/v1/commands/client_v_1_workspaces_archive_client"
require_relative "amesio/v1/commands/client_v_1_workspaces_cancel_booking"
require_relative "amesio/v1/commands/client_v_1_workspaces_check_in_booking"
require_relative "amesio/v1/commands/client_v_1_workspaces_create_booking"
require_relative "amesio/v1/commands/client_v_1_workspaces_create_client"
require_relative "amesio/v1/commands/client_v_1_workspaces_read_one"
require_relative "amesio/v1/commands/client_v_1_workspaces_list_service_types"
require_relative "amesio/v1/commands/client_v_1_workspaces_read_workspace_bookings"
require_relative "amesio/v1/commands/client_v_1_workspaces_read_client_bookings"
require_relative "amesio/v1/commands/client_v_1_workspaces_list_clients"
require_relative "amesio/v1/commands/client_v_1_workspaces_list_slots"
require_relative "amesio/v1/commands/client_v_1_workspaces_read_workspace_staff"
require_relative "amesio/v1/commands/client_v_1_workspaces_mark_no_show"
require_relative "amesio/v1/commands/client_v_1_workspaces_read_booking_timeline"
require_relative "amesio/v1/commands/client_v_1_workspaces_read_service_type"
require_relative "amesio/v1/commands/client_v_1_workspaces_read_workspace_booking"
require_relative "amesio/v1/commands/client_v_1_workspaces_read_client"
require_relative "amesio/v1/commands/client_v_1_workspaces_reject_booking"
require_relative "amesio/v1/commands/client_v_1_workspaces_reschedule_booking"
require_relative "amesio/v1/commands/client_v_1_workspaces_update_client"
require_relative "amesio/v1/commands/client_v_1_workspaces_upsert_client"

# The latest API version, reachable without naming it: Amesio::Client,
# Amesio::NotFoundError and Amesio::Commands resolve through the included
# module's constants. Name Amesio::V1 to stay on that version when a
# later one ships.
module Amesio
  include V1
end
