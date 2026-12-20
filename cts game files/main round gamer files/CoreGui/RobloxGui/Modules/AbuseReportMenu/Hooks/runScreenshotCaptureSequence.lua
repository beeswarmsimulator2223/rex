-- Script path: game:GetService("CoreGui").RobloxGui.Modules.AbuseReportMenu.Hooks.runScreenshotCaptureSequence
-- Decompile time: 4.61 ms

local AbuseReportMenu = script:FindFirstAncestor("AbuseReportMenu")
local CorePackages = game:GetService("CorePackages")
local GuiService = game:GetService("GuiService")
local RunService = game:GetService("RunService")

require(AbuseReportMenu.Components.Types)

local FFlagIEMTabFocusNav = (require(CorePackages.Workspace.Packages.SharedFlags)).FFlagIEMTabFocusNav
local TnSAvatarIdentification = require(CorePackages.Workspace.Packages.TnSAvatarIdentification)
local TnSAdIdentification = require(CorePackages.Workspace.Packages.TnSAdIdentification)
local ScreenshotManager = require(CorePackages.Workspace.Packages.TnSScreenshot).ScreenshotManager
local AvatarIdentification = TnSAvatarIdentification.AvatarIdentification
local AdIdentification = TnSAdIdentification.AdIdentification
local u53 = game:DefineFastInt("AbuseReportMenuScreenshotReduceMotionWaitFrames", 20)
local u59 = game:DefineFastInt("AbuseReportMenuScreenshotWaitFrames", 10)
local UserGameSettings = UserSettings():GetService("UserGameSettings")

local function defaultGetWaitFrames() -- Line: 62; upvalues: UserGameSettings (val), u53 (val), u59 (val)
    if UserGameSettings.ReducedMotion then
        return u53
    end

    return u59
end

local function defaultGetWaitTime() -- Line: 69; upvalues: UserGameSettings (val), u53 (val), u59 (val)
    return (if not UserGameSettings.ReducedMotion then u59 else u53) / 60
end

local function defaultDeps()
    -- Line: 73
    -- upvalues: ScreenshotManager (val), AvatarIdentification (val), AdIdentification (val), RunService (val)
    -- upvalues: defaultGetWaitFrames (val), defaultGetWaitTime (val)
    return {
        takeScreenshot = function(a1) -- Line: 75; upvalues: ScreenshotManager (upval)
            return ScreenshotManager:TakeScreenshotWithCallback(a1)
        end,
        getVisibleAvatars = function() -- Line: 78; upvalues: AvatarIdentification (upval)
            return AvatarIdentification.getVisibleAvatars()
        end,
        getVisibleAds = function() -- Line: 81; upvalues: AdIdentification (upval)
            return AdIdentification.getVisibleAds()
        end,
        runService = RunService,
        getWaitFrames = defaultGetWaitFrames,
        getWaitTime = defaultGetWaitTime,
    }
end

local function runIdentification(a1) -- Line: 90; types: a1: table
    local v1, v2 = a1.getVisibleAvatars()
    local v3, v4 = a1.getVisibleAds()

    return {identifiedAvatars = v1, identifiedAds = v3, avatarIDStats = v2, adIDStats = v4}
end

return function(a1, a2)
    -- Line: 101
    -- upvalues: defaultDeps (val), FFlagIEMTabFocusNav (val), GuiService (val)
    -- types: a1: table, a2: table?
    local u4 = a2

    if not u4 then
        u4 = defaultDeps()
    end

    local SelectedCoreObject = nil

    if FFlagIEMTabFocusNav then
        SelectedCoreObject = GuiService.SelectedCoreObject
    end

    a1.hide()

    local u13 = 0
    local u15 = os.clock()
    local u16 = false
    local u17 = nil
    u17 = (u4.runService.Heartbeat:Connect(function()
        -- Line: 116
        -- upvalues: u16 (ref), u13 (ref), u4 (val), a1 (val), u15 (val), u17 (ref), FFlagIEMTabFocusNav (upval)
        -- upvalues: SelectedCoreObject (ref), GuiService (upval)
        if not u16 and u13 >= 1 then
            u16 = true
            u4.takeScreenshot(a1.onScreenshotUploaded)
            a1.onScreenshotTaken()

            local onIdentificationCompleted = a1.onIdentificationCompleted
            local v1, v2 = u4.getVisibleAvatars()
            local v3, v4 = u4.getVisibleAds()

            onIdentificationCompleted({identifiedAvatars = v1, identifiedAds = v3, avatarIDStats = v2, adIDStats = v4})
        end

        local v5 = u13
        local v6 = u4.getWaitFrames() <= v5
        local v7 = os.clock() - u15
        v5 = u4.getWaitTime() <= v7

        if u16 and v6 and v5 then
            u17:Disconnect()
            a1.show()

            if FFlagIEMTabFocusNav and SelectedCoreObject and SelectedCoreObject:IsDescendantOf(game) then
                GuiService.SelectedCoreObject = SelectedCoreObject
            end

            a1.onCaptureEnd()

            return
        end

        u13 = u13 + 1
    end))
end