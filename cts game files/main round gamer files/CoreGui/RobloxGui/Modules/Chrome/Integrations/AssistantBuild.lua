-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Chrome.Integrations.AssistantBuild
-- Decompile time: 4.55 ms

local v1
local Chrome = script:FindFirstAncestor("Chrome")
local CorePackages = game:GetService("CorePackages")
local VRService = game:GetService("VRService")
local FFlagBuildExperienceInGameShell = require(CorePackages.Workspace.Packages.SharedFlags).FFlagBuildExperienceInGameShell
local React = require(CorePackages.Packages.React)
local Foundation = require(CorePackages.Packages.Foundation)
local Signals = if not FFlagBuildExperienceInGameShell then
    nil
else
    require(CorePackages.Packages.Signals)
local BuildExperience = require(CorePackages.Workspace.Packages.BuildExperience)
local BuildModeLaunch = require(CorePackages.Workspace.Packages.BuildExperiencePlaytestLaunch.BuildModeLaunch)
local Display = if not FFlagBuildExperienceInGameShell then
    nil
else
    require(CorePackages.Workspace.Packages.Display)
local Service = require(Chrome.Service)
local ButtonVariant = Foundation.Enums.ButtonVariant

local function canShowAssistantBuild(a1)
    -- Line: 21
    -- upvalues: BuildModeLaunch (val), VRService (val), FFlagBuildExperienceInGameShell (val), Display (val)
    if BuildModeLaunch:hasBuildMode() and not VRService.VREnabled then
        if not FFlagBuildExperienceInGameShell then
            return true
        end

        local v1 = Display.GetDisplayStore(a1).getDisplaySize(a1)
        local v2 = true

        if v1 ~= nil then
            v2 = v1 == Enum.DisplaySize.Small
        end

        return v2
    end

    return false
end

local v2 = {id = "assistant_build", label = "CommonUI.Features.NavBar.Build"}

if not BuildModeLaunch:hasBuildMode() or VRService.VREnabled then
    v1 = false
elseif FFlagBuildExperienceInGameShell then
    local v3 = Display.GetDisplayStore(false).getDisplaySize(false)
    v1 = true

    if v3 ~= nil then
        v1 = v3 == Enum.DisplaySize.Small
    end
else
    v1 = true
end

local Available = if not v1 then
    Service.AvailabilitySignal.Unavailable
else
    Service.AvailabilitySignal.Available
v2.initialAvailability = Available

function v2.activated(a1) -- Line: 38; upvalues: BuildExperience (val), FFlagBuildExperienceInGameShell (val)
    local v1 = BuildExperience.GetAssistantBuildStore()

    if FFlagBuildExperienceInGameShell then
        v1.activate()
        return
    end

    if v1.getIsDisabled() then
        v1.setIsDisabledTooltipOpen(not v1.getIsDisabledTooltipOpen())
        return
    end

    v1.setIsDisabledTooltipOpen(false)
    BuildExperience.GetPlayButtonStore().setIsActive(true)
end

v2.components = {
    Icon = function(a1) -- Line: 50; upvalues: React (val), BuildExperience (val), ButtonVariant (val)
        return React.createElement(
            BuildExperience.AssistantBuild,
            {variant = ButtonVariant.Utility}
        )
    end,
}
local u117 = Service:register(v2)

if FFlagBuildExperienceInGameShell then
    u117._disposeDisplaySizeEffect = Signals.createEffect(function(a1)
        -- Line: 60
        -- upvalues: BuildModeLaunch (val), VRService (val), FFlagBuildExperienceInGameShell (val), Display (val)
        -- upvalues: u117 (val)
        local v1

        if not BuildModeLaunch:hasBuildMode() or VRService.VREnabled then
            v1 = false
        elseif FFlagBuildExperienceInGameShell then
            local v2 = Display.GetDisplayStore(a1).getDisplaySize(a1)
            v1 = true

            if v2 ~= nil then
                v1 = v2 == Enum.DisplaySize.Small
            end
        else
            v1 = true
        end

        if v1 then
            u117.availability:available()
            return
        end

        u117.availability:unavailable()
    end)
end

return u117