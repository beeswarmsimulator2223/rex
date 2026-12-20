-- Script path: game:GetService("CoreGui").RobloxGui.Modules.AbuseReportMenu.Hooks.useCaptureScreenshot
-- Decompile time: 1.71 ms

local AbuseReportMenu = script:FindFirstAncestor("AbuseReportMenu")
local CorePackages = game:GetService("CorePackages")
local React = require(CorePackages.Packages.React)

require(AbuseReportMenu.Components.Types)

local TnSAvatarIdentification = require(CorePackages.Workspace.Packages.TnSAvatarIdentification)
local TnSAdIdentification = require(CorePackages.Workspace.Packages.TnSAdIdentification)
local ScreenshotManager = (require(CorePackages.Workspace.Packages.TnSScreenshot)).ScreenshotManager
local AvatarIdentification = TnSAvatarIdentification.AvatarIdentification
local AdIdentification = TnSAdIdentification.AdIdentification

return function(a1, a2, a3)
    -- Line: 18
    -- upvalues: React (val), ScreenshotManager (val), AvatarIdentification (val), AdIdentification (val)
    -- types: a1: function, a2: function, a3: function
    return React.useCallback(
        function()
            -- Line: 23
            -- upvalues: ScreenshotManager (upval), a2 (val), a1 (val), AvatarIdentification (upval)
            -- upvalues: AdIdentification (upval), a3 (val)
            ScreenshotManager:TakeScreenshotWithCallback(a2, a1)

            local v1, v2 = AvatarIdentification.getVisibleAvatars()
            local v3, v4 = AdIdentification.getVisibleAds()

            a3({identifiedAvatars = v1, identifiedAds = v3, avatarIDStats = v2, adIDStats = v4})
        end,
        {a2, a1, a3}
    )
end