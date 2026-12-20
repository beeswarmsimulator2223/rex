-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AuthCommon.AuthCommon.Analytics.reportEphemeralCounter
-- Decompile time: 2.34 ms

local Parent = (script:FindFirstAncestor("AuthCommon")).Parent
local RbxAnalyticsService = game:GetService("RbxAnalyticsService")
local Platform = game:GetService("UserInputService"):GetPlatform()
local FStringLuaAppEphemeralCounterPrefix = (require(Parent.SharedFlags)).FStringLuaAppEphemeralCounterPrefix

return function(a1, a2)
    -- Line: 13
    -- upvalues: Platform (val), FStringLuaAppEphemeralCounterPrefix (val), RbxAnalyticsService (val)
    pcall(function()
        -- Line: 14
        -- upvalues: a1 (ref), a2 (ref), Platform (upval), FStringLuaAppEphemeralCounterPrefix (upval)
        -- upvalues: RbxAnalyticsService (upval)
        assert(type(a1) == "string", "Expected counterName to be a string")

        a1 = a1 or ""
        a2 = a2 or 1

        if Platform == Enum.Platform.Android then
            a1 = "Android-" .. tostring(a1)
        elseif Platform == Enum.Platform.IOS then
            a1 = "iOS-" .. tostring(a1)
        elseif Platform == Enum.Platform.Windows then
            a1 = "Win32-" .. tostring(a1)
        elseif Platform == Enum.Platform.UWP then
            a1 = "UWP-" .. tostring(a1)
        elseif Platform == Enum.Platform.OSX then
            a1 = "Mac-" .. tostring(a1)
        elseif FStringLuaAppEphemeralCounterPrefix ~= "" then
            a1 = FStringLuaAppEphemeralCounterPrefix .. tostring(a1)
        end

        RbxAnalyticsService:ReportCounter(a1, a2)
    end)
end