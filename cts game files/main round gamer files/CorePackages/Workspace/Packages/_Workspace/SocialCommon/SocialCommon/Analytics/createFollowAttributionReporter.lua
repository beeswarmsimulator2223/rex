-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SocialCommon.SocialCommon.Analytics.createFollowAttributionReporter
-- Decompile time: 1.31 ms

local u0 = {
    eventName = "followSuccess",
    throttlingPercentage = 10000,
    description = "Fires after a user successfully follows another user",
    backends = {"EventIngest"},
    lastUpdated = {2026, 11, 5},
}
return function(a1) -- Line: 31; upvalues: u0 (val); types: a1: function
    return function(a1_2) -- Line: 32; upvalues: a1 (val), u0 (upval); types: a1_2: table
        local v1 = {
            eventContext = "SocialFollow",
            standardizedFields = {
                Enum.TelemetryStandardizedField.AddSessionInfo,
                Enum.TelemetryStandardizedField.AddOsInfo,
            },
        }
        local v2 = {surface = a1_2.surface}
        local source = a1_2.source or a1_2.surface
        v2.source = source
        v1.customFields = v2

        a1(u0, v1)
    end
end