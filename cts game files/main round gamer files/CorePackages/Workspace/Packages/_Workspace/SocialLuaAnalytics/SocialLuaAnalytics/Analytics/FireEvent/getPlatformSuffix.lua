-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SocialLuaAnalytics.SocialLuaAnalytics.Analytics.FireEvent.getPlatformSuffix
-- Decompile time: 3.71 ms

local Parent = (script:FindFirstAncestor("SocialLuaAnalytics")).Parent
local IsVRAppBuild = (require(Parent.AppCommonLib)).IsVRAppBuild
local getUserInputService = require(script.Parent.getUserInputService)
local PlatformBuckets = require(script.Parent.Parent.Enums.PlatformBuckets)
local PlatformSpecificity = require(script.Parent.Parent.Enums.PlatformSpecificity)
local u29 = {}
u29[Enum.Platform.Windows] = PlatformBuckets.Windows
u29[Enum.Platform.OSX] = PlatformBuckets.Mac
u29[Enum.Platform.IOS] = PlatformBuckets.IOS
u29[Enum.Platform.Android] = PlatformBuckets.Android
u29[Enum.Platform.UWP] = PlatformBuckets.Windows
u29[Enum.Platform.XBox360] = PlatformBuckets.XBox
u29[Enum.Platform.XBoxOne] = PlatformBuckets.XBox
u29[Enum.Platform.PS3] = PlatformBuckets.Playstation
u29[Enum.Platform.PS4] = PlatformBuckets.Playstation
u29[Enum.Platform.PS5] = PlatformBuckets.Playstation
u29[Enum.Platform.None] = PlatformBuckets.None

return function(a1)
    -- Line: 24
    -- upvalues: getUserInputService (val), PlatformSpecificity (val), IsVRAppBuild (val), PlatformBuckets (val)
    -- upvalues: u29 (val)
    local u2 = getUserInputService()
    local u3 = nil

    pcall(function() -- Line: 29; upvalues: u3 (ref), u2 (val)
        u3 = u2:GetPlatform() or Enum.Platform.None
    end)

    if a1 ~= PlatformSpecificity.All then
        if a1 == PlatformSpecificity.BucketsOnly then
            if IsVRAppBuild() then
                return PlatformBuckets.Quest
            end

            return u29[u3] or PlatformBuckets.None
        end

        return ""
    end

    if IsVRAppBuild() then
        return PlatformBuckets.Quest
    end

    local v1 = u3
    v1 = tostring(v1):match(".*%.(.*)")

    if not v1 then
        return PlatformBuckets.None
    end

    return v1
end