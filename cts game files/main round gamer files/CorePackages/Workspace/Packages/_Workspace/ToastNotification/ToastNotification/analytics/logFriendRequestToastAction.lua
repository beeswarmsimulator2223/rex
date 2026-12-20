-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ToastNotification.ToastNotification.analytics.logFriendRequestToastAction
-- Decompile time: 1.95 ms

local TelemetryService = game:GetService("TelemetryService")
local u5 = {
    eventName = "FriendRequestToastActionCounter",
    description = "\t\tCounts in-experience friend request toast Accept and Decline taps for senders outside the server.\n\t\tCustom field \"action\" is \"accept\" or \"decline\"; \"result\" is \"success\" or \"failure\".\n\t",
    backends = {"RobloxTelemetryCounter"},
    lastUpdated = {26, 11, 30},
}

return function(a1, a2) -- Line: 15; upvalues: TelemetryService (val), u5 (val); types: a1: string, a2: string
    TelemetryService:LogCounter(
        u5,
        {customFields = {action = a1, result = a2}},
        1
    )
end