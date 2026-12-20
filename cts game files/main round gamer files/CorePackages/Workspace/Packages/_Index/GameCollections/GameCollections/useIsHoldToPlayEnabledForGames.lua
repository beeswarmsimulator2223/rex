-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameCollections.GameCollections.useIsHoldToPlayEnabledForGames
-- Decompile time: 3.06 ms

local Parent = script:FindFirstAncestor("GameCollections").Parent
local useUserExperiment = require(Parent.RoactAppExperiment).useUserExperiment
local AppUserLayers = require(Parent.ExperimentLayers).AppUserLayers
local useUiModeInfo = require(Parent.RobloxAppHooks).useUiModeInfo
local UiMode = require(Parent.RobloxAppEnums).UiMode
local Responsive = require(Parent.Responsive)
local FFlagLuaAppResponsiveEnginePreferredInput = require(Parent.SharedFlags).FFlagLuaAppResponsiveEnginePreferredInput
local useAppPolicy = (require(Parent.UniversalAppPolicy)).useAppPolicy

return function()
    -- Line: 14
    -- upvalues: useUserExperiment (val), AppUserLayers (val), Responsive (val), useUiModeInfo (val), useAppPolicy (val)
    -- upvalues: FFlagLuaAppResponsiveEnginePreferredInput (val), UiMode (val)
    local v1 = useUserExperiment(
        {AppUserLayers.PlatformExcellenceQualityImprovementConsoles},
        function(a1) -- Line: 17; upvalues: AppUserLayers (upval)
            local v1 = a1[AppUserLayers.PlatformExcellenceQualityImprovementConsoles] or {}
            return v1.enableHoldToPlay
        end
    )
    local v2 = Responsive.useLastInput()
    local v3 = useUiModeInfo()
    local v4 = useAppPolicy(function(a1) -- Line: 28
        return a1.getStickyShortcutBarEnabled()
    end)
    local v5 = if not FFlagLuaAppResponsiveEnginePreferredInput then
        nil
    else
        Responsive.usePreferredInput()
    local v6 = v1

    if v6 then
        v6 = if not FFlagLuaAppResponsiveEnginePreferredInput then
            v2 == Responsive.Input.Directional
        else
            v5 == Responsive.Input.Directional

        if v6 then
            v6 = true

            if v3.uiMode ~= UiMode.TenFoot then
                v6 = v4
            end
        end
    end

    return v6
end