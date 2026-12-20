-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatLineReporting.ChatLineReporting.Common.AnalyticsReducer
-- Decompile time: 1.46 ms

local ChatLineReporting = script:FindFirstAncestor("ChatLineReporting")
require(ChatLineReporting.Common.Types)

local AnalyticsActions = require(ChatLineReporting.Common.Constants).AnalyticsActions

return function(a1, a2) -- Line: 7; upvalues: AnalyticsActions (val)
    local v1 = table.clone(a1)
    local type = a2.type

    if type == AnalyticsActions.SetPlaceId then
        v1.place_id = a2.place_id
        return v1
    end

    if type == AnalyticsActions.AccumulateForTimeSpent then
        v1.accumulated_time_ms = a2.accumulated_time_ms
        return v1
    end

    if type == AnalyticsActions.SetReasonSelection then
        v1.reason_selection = a2.reason_selection
        return v1
    end

    if type == AnalyticsActions.SetCommentAdded then
        v1.comment_added = a2.comment_added
        return v1
    end

    if type == AnalyticsActions.SetChatLineSelected then
        v1.chat_line_selected = true
        v1.selected_chat_line_index = a2.selected_chat_line_index

        return v1
    end

    if type == AnalyticsActions.SetChatHistoryInformation then
        v1.selectable_chat_history_size = a2.selectable_chat_history_size
        v1.total_chat_history_size = a2.total_chat_history_size
        v1.num_non_general_channel_chats = a2.num_non_general_channel_chats

        return v1
    end

    if type == AnalyticsActions.SetViewportInformation then
        v1.viewport_size_x = a2.viewport_size_x
        v1.viewport_size_y = a2.viewport_size_y
        v1.is_portrait_mode = a2.is_portrait_mode
    end

    return v1
end