-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameMenu.Utility.LeaveGame
-- Decompile time: 1.18 ms

local RunService = game:GetService("RunService")
local GuiService = game:GetService("GuiService")
local CorePackages = game:GetService("CorePackages")
local Parent = script.Parent.Parent
local GetDefaultQualityLevel = require(CorePackages.Workspace.Packages.AppCommonLib).GetDefaultQualityLevel
local SendAnalytics = require(Parent.Utility.SendAnalytics)
local Constants = require(Parent.Resources.Constants)

return function()
    -- Line: 12
    -- upvalues: SendAnalytics (val), Constants (val), GuiService (val), RunService (val), GetDefaultQualityLevel (val)
    SendAnalytics(
        Constants.AnalyticsInGameMenuName,
        Constants.AnalyticsLeaveGameName,
        {confirmed = Constants.AnalyticsConfirmedName}
    )

    GuiService.SelectedCoreObject = nil
    RunService.RenderStepped:Wait()
    RunService.RenderStepped:Wait()
    game:Shutdown()

    settings().Rendering.QualityLevel = GetDefaultQualityLevel()
end