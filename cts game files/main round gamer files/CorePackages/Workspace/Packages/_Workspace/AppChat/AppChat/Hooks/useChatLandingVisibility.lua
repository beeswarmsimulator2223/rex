-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Hooks.useChatLandingVisibility
-- Decompile time: 5.92 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local SharedFlags = require(Parent.SharedFlags)
local GetFFlagEnableAppChatInExperience = SharedFlags.GetFFlagEnableAppChatInExperience
local useAppPolicy = require(AppChat.Hooks.useAppPolicy)
local useIsChatEnabled = require(AppChat.Hooks.useIsChatEnabled)
local useIsInExperience = require(AppChat.Hooks.useIsInExperience)
local getFFlagHideNotificationIconForVR = require(AppChat.Flags.getFFlagHideNotificationIconForVR)
local FFlagAppChatRemoveNotifications = SharedFlags.FFlagAppChatRemoveNotifications
local useSelector = (require(Parent.RoactUtils)).Hooks.RoactRodux.useSelector

return function()
    -- Line: 24
    -- upvalues: useIsInExperience (val), useIsChatEnabled (val), useAppPolicy (val)
    -- upvalues: getFFlagHideNotificationIconForVR (val), useSelector (val), FFlagAppChatRemoveNotifications (val)
    -- upvalues: GetFFlagEnableAppChatInExperience (val)
    local v1 = useIsInExperience()
    local v2 = useIsChatEnabled()
    local v3 = useAppPolicy(function(a1) -- Line: 28
        return a1.getChatHeaderSearch()
    end)
    local v4 = useAppPolicy(function(a1) -- Line: 31
        return a1.getChatHeaderCreateChatGroup()
    end)
    local v5 = useAppPolicy(function(a1) -- Line: 34; upvalues: getFFlagHideNotificationIconForVR (upval)
        return a1.getChatHeaderNotifications()
            and (not getFFlagHideNotificationIconForVR() or a1.getWebViewSupport())
    end)
    local v6 = useSelector(function(a1) -- Line: 39
        local NotificationBadgeCounts = a1.NotificationBadgeCounts
        return NotificationBadgeCounts and NotificationBadgeCounts.TopBarNotificationIcon or 0
    end)

    return {
        topBarShowSearch = v3 and not v1 and v2,
        topBarShowCreateChatGroup = v4 and v2,
        topBarShowNotifications = not v1 and v5 and not FFlagAppChatRemoveNotifications,
        topBarShowSnoozeNotifications = v1 and GetFFlagEnableAppChatInExperience(),
        showSearchRow = v1,
        notificationCount = v6,
    }
end