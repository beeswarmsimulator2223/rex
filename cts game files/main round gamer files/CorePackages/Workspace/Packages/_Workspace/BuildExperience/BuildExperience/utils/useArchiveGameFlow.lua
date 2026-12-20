-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.utils.useArchiveGameFlow
-- Decompile time: 3.51 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local React = require(Parent.React)
local GameConfigurationActions = require(BuildExperience.utils.GameConfigurationActions)
local ConfigurationActionTelemetry = require(BuildExperience.Telemetry.ConfigurationActionTelemetry)
local FFlagBuildExperienceActionOutcomeTelemetry = require(BuildExperience.Flags.FFlagBuildExperienceActionOutcomeTelemetry)
local Action = ConfigurationActionTelemetry.Action
local FailureReason = ConfigurationActionTelemetry.FailureReason

return function(a1)
    -- Line: 25
    -- upvalues: React (val), FFlagBuildExperienceActionOutcomeTelemetry (val), ConfigurationActionTelemetry (val)
    -- upvalues: Action (val), GameConfigurationActions (val), FailureReason (val)
    -- types: a1: table
    local u4, u5 = React.useState(nil)
    local context = if not FFlagBuildExperienceActionOutcomeTelemetry then nil else a1.context
    local v1 = React.useCallback(
        function(a1) -- Line: 31; upvalues: u5 (val); types: a1: number
            u5(a1)
        end,
        {}
    )
    local v2 = React.useCallback(
        function() -- Line: 35; upvalues: u5 (val)
            u5(nil)
        end,
        {}
    )
    local v3 = {u4, context}
    local v4 = React.useCallback(
        function()
            -- Line: 39
            -- upvalues: u4 (val), FFlagBuildExperienceActionOutcomeTelemetry (upval)
            -- upvalues: ConfigurationActionTelemetry (upval), Action (upval), context (val)
            -- upvalues: GameConfigurationActions (upval), FailureReason (upval), u5 (val)
            if u4 ~= nil then
                local u4_2 = if not FFlagBuildExperienceActionOutcomeTelemetry then nil else {universeId = u4}

                if FFlagBuildExperienceActionOutcomeTelemetry then
                    ConfigurationActionTelemetry.sendClick(Action.ArchiveGame, u4_2, context)
                end

                local v1 = GameConfigurationActions.archiveGame(u4)

                if FFlagBuildExperienceActionOutcomeTelemetry then
                    (v1:andThen(function()
                        -- Line: 50
                        -- upvalues: ConfigurationActionTelemetry (upval), Action (upval), u4_2 (val), context (upval)
                        ConfigurationActionTelemetry.sendSuccess(Action.ArchiveGame, u4_2, context)
                    end)):catch(function(a1)
                        -- Line: 53
                        -- upvalues: ConfigurationActionTelemetry (upval), Action (upval), u4_2 (val)
                        -- upvalues: FailureReason (upval), context (upval)
                        ConfigurationActionTelemetry.sendFailure(
                            Action.ArchiveGame,
                            u4_2,
                            {reason = FailureReason.RequestFailed, error = a1},
                            context
                        )
                    end)
                end
            end

            u5(nil)
        end,
        v3
    )

    return {isOpen = u4 ~= nil, requestArchive = v1, confirm = v4, cancel = v2}
end