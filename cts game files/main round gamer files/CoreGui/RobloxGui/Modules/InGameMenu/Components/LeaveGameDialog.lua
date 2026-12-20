-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameMenu.Components.LeaveGameDialog
-- Decompile time: 3.18 ms

local RunService = game:GetService("RunService")
local CorePackages = game:GetService("CorePackages")
local InGameMenuDependencies = require(CorePackages.Packages.InGameMenuDependencies)
local Roact = InGameMenuDependencies.Roact
local RoactRodux = InGameMenuDependencies.RoactRodux
local t = InGameMenuDependencies.t
local Parent = script.Parent.Parent
local withLocalization = require(Parent.Localization.withLocalization)
local CancelLeavingGame = require(Parent.Actions.CancelLeavingGame)
local GlobalConfig = require(Parent.GlobalConfig)
local ConfirmationDialog = require(script.Parent.ConfirmationDialog)
local Constants = require(Parent.Resources.Constants)
local SendAnalytics = require(Parent.Utility.SendAnalytics)
local GetDefaultQualityLevel = require(CorePackages.Workspace.Packages.AppCommonLib).GetDefaultQualityLevel
local u55 = t.strictInterface({isLeavingGame = t.boolean, onCancel = t.callback, sendAnalytics = t.callback})

return RoactRodux.UNSTABLE_connect2(
    function(a1, a2) -- Line: 69
        return {isLeavingGame = a1.leavingGame}
    end,
    function(a1) -- Line: 73; upvalues: CancelLeavingGame (val), SendAnalytics (val), Constants (val)
        return {
            onCancel = function()
                -- Line: 75
                -- upvalues: a1 (val), CancelLeavingGame (upval), SendAnalytics (upval), Constants (upval)
                a1(CancelLeavingGame())

                SendAnalytics(
                    Constants.AnalyticsInGameMenuName,
                    Constants.AnalyticsLeaveGameName,
                    {confirmed = Constants.AnalyticsCancelledName}
                )
            end,
        }
    end
)(function(a1)
    -- Line: 31
    -- upvalues: GlobalConfig (val), u55 (val), withLocalization (val), Roact (val), ConfirmationDialog (val)
    -- upvalues: SendAnalytics (val), Constants (val), RunService (val), GetDefaultQualityLevel (val)
    if GlobalConfig.propValidation then
        assert((u55(a1)))
    end

    return withLocalization({
        bodyText = "CoreScripts.InGameMenu.ConfirmLeaveGame",
        confirmText = "CoreScripts.InGameMenu.Leave",
        titleText = "CoreScripts.InGameMenu.LeaveGameQuestion",
        cancelText = "CoreScripts.InGameMenu.Cancel",
    })(function(a1_2)
        -- Line: 41
        -- upvalues: Roact (upval), ConfirmationDialog (upval), a1 (val), SendAnalytics (upval), Constants (upval)
        -- upvalues: RunService (upval), GetDefaultQualityLevel (upval)
        return Roact.createElement(
            ConfirmationDialog,
            {
                bindReturnToConfirm = true,
                blurBackground = true,
                bodyText = a1_2.bodyText,
                confirmText = a1_2.confirmText,
                titleText = a1_2.titleText,
                cancelText = a1_2.cancelText,
                onCancel = a1.onCancel,
                onConfirm = function()
                    -- Line: 51
                    -- upvalues: SendAnalytics (upval), Constants (upval), RunService (upval)
                    -- upvalues: GetDefaultQualityLevel (upval)
                    SendAnalytics(
                        Constants.AnalyticsInGameMenuName,
                        Constants.AnalyticsLeaveGameName,
                        {confirmed = Constants.AnalyticsConfirmedName}
                    )

                    RunService.Heartbeat:Wait()
                    game:Shutdown()

                    settings().Rendering.QualityLevel = GetDefaultQualityLevel()
                end,
                visible = a1.isLeavingGame,
            }
        )
    end)
end)