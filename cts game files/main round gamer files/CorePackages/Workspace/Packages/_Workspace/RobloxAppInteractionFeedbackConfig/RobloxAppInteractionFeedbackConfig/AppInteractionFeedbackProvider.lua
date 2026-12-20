-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.RobloxAppInteractionFeedbackConfig.RobloxAppInteractionFeedbackConfig.AppInteractionFeedbackProvider
-- Decompile time: 5.80 ms

local Parent = script:FindFirstAncestor("RobloxAppInteractionFeedbackConfig").Parent
local React = require(Parent.React)
local Responsive = require(Parent.Responsive)
local AppUserLayers = require(Parent.ExperimentLayers).AppUserLayers
local RoactAppExperiment = require(Parent.RoactAppExperiment)
local InteractionFeedbackContext = require(Parent.InteractionFeedback).InteractionFeedbackContext
local SpatialConfig = require(script.Parent.SpatialConfig)
local DirectionalConfig = require(script.Parent.DirectionalConfig)
local PointerConfig = require(script.Parent.PointerConfig)
local TouchConfig = require(script.Parent.TouchConfig)
local useUserExperiment = RoactAppExperiment.useUserExperiment
local u49 = game:DefineFastFlag("MobileSoundAndHapticsEnabledIXP", false)
local u55 = game:DefineFastFlag("MobileSoundAndHapticsIXPBypass", false)

return function(a1)
    -- Line: 17
    -- upvalues: Responsive (val), u49 (val), useUserExperiment (val), AppUserLayers (val), React (val)
    -- upvalues: SpatialConfig (val), u55 (val), TouchConfig (val), DirectionalConfig (val), PointerConfig (val)
    -- upvalues: InteractionFeedbackContext (val)
    -- types: a1: table
    local u3 = Responsive.useLastInput()
    local u6 = Responsive.useIsSpatial()
    local u15 = nil

    if u49 then
        u15 = useUserExperiment(
            {AppUserLayers.MobileSoundAndHapticsLayer},
            function(a1) -- Line: 22; upvalues: AppUserLayers (upval)
                local v1 = a1[AppUserLayers.MobileSoundAndHapticsLayer] or {}
                return v1.mobileSoundAndHapticsEnabled
            end
        )
    end

    return (React.createElement(
        InteractionFeedbackContext.Provider,
        {
            value = React.useMemo(
                function()
                    -- Line: 28
                    -- upvalues: u6 (val), SpatialConfig (upval), u3 (val), Responsive (upval), u55 (upval), u49 (upval)
                    -- upvalues: u15 (ref), TouchConfig (upval), DirectionalConfig (upval), PointerConfig (upval)
                    if u6 then
                        return SpatialConfig
                    end

                    if u3 ~= Responsive.Input.Touch then
                        if u3 == Responsive.Input.Directional then
                            return DirectionalConfig
                        end

                        if u3 == Responsive.Input.Pointer then
                            return PointerConfig
                        end

                        return {}
                    end

                    if u55 then
                        return TouchConfig
                    end

                    if u49 and u15 then
                        return TouchConfig
                    end

                    return {}
                end,
                {u6, u3}
            ),
        },
        a1.children
    ))
end