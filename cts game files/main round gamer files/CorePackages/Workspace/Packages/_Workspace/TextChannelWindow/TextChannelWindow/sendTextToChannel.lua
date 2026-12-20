-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.TextChannelWindow.TextChannelWindow.sendTextToChannel
-- Decompile time: 2.52 ms

local TextChannelWindow = script:FindFirstAncestor("TextChannelWindow")
local Parent = TextChannelWindow.Parent
local TextChannelWindowAnalytics = require(TextChannelWindow.TextChannelWindowAnalytics)
local Logger = require(TextChannelWindow.Logger)
local getFFlagExpChatProtectedChatInternalAPIs = require(Parent.SharedFlags).getFFlagExpChatProtectedChatInternalAPIs

return function(a1, a2)
    -- Line: 7
    -- upvalues: getFFlagExpChatProtectedChatInternalAPIs (val), Logger (val), TextChannelWindowAnalytics (val)
    -- types: a1: userdata, a2: string
    local success, err = pcall(function()
        -- Line: 8
        -- upvalues: getFFlagExpChatProtectedChatInternalAPIs (upval), a1 (val), a2 (val)
        if getFFlagExpChatProtectedChatInternalAPIs() then
            a1:SendInternalAsync(a2)
            return
        end

        a1:SendAsync(a2)
    end)

    if not success then
        Logger:warning("SendAsync failed: {}", err)
    end

    TextChannelWindowAnalytics.emit(
        TextChannelWindowAnalytics.Counters.Send,
        {
            has_target = true,
            result = if not success then "failure" else "success",
            target_text_channel_category = TextChannelWindowAnalytics.getChannelCategory(a1.Name),
        }
    )

    return success
end