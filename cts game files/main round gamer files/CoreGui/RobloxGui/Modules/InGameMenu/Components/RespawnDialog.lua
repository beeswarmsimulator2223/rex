-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameMenu.Components.RespawnDialog
-- Decompile time: 3.31 ms

local CorePackages = game:GetService("CorePackages")
local InGameMenuDependencies = require(CorePackages.Packages.InGameMenuDependencies)
local Roact = InGameMenuDependencies.Roact
local RoactRodux = InGameMenuDependencies.RoactRodux
local IGMRespawnControllerBar = require(script.Parent.IGMRespawnControllerBar)
local Parent = script.Parent.Parent
local withLocalization = require(Parent.Localization.withLocalization)
local SetRespawning = require(Parent.Actions.SetRespawning)
local RespawnPlayer = require(Parent.Thunks.RespawnPlayer)
local ConfirmationDialog = require(script.Parent.ConfirmationDialog)
local SendAnalytics = require(Parent.Utility.SendAnalytics)
local Constants = require(Parent.Resources.Constants)

return RoactRodux.UNSTABLE_connect2(
    function(a1, a2) -- Line: 55
        return {
            isRespawning = a1.respawn.dialogOpen,
            inputType = a1.displayOptions.inputType,
        }
    end,
    function(a1) -- Line: 60; upvalues: SetRespawning (val), SendAnalytics (val), Constants (val), RespawnPlayer (val)
        return {
            onCancel = function()
                -- Line: 62
                -- upvalues: a1 (val), SetRespawning (upval), SendAnalytics (upval), Constants (upval)
                a1(SetRespawning(false))

                SendAnalytics(
                    Constants.AnalyticsInGameMenuName,
                    Constants.AnalyticsRespawnCharacterName,
                    {confirmed = Constants.AnalyticsCancelledName}
                )
            end,
            onConfirm = function() -- Line: 70; upvalues: a1 (val), RespawnPlayer (upval)
                a1(RespawnPlayer)
            end,
        }
    end
)(function(a1)
    -- Line: 22
    -- upvalues: Roact (val), IGMRespawnControllerBar (val), withLocalization (val), ConfirmationDialog (val)
    local function renderRespawnDialogControllerBar()
        -- Line: 23
        -- upvalues: Roact (upval), IGMRespawnControllerBar (upval), a1 (val)
        return Roact.createElement(
            IGMRespawnControllerBar,
            {inputType = a1.inputType}
        )
    end

    return withLocalization({
        titleText = "CoreScripts.InGameMenu.RespawnCharacterDialogTitle",
        bodyText = "CoreScripts.InGameMenu.RespawnCharacterDialogBody",
        confirmText = "CoreScripts.InGameMenu.RespawnCharacterDialogConfirm",
        cancelText = "CoreScripts.InGameMenu.Cancel",
    })(function(a1_2)
        -- Line: 34
        -- upvalues: Roact (upval), a1 (val), IGMRespawnControllerBar (upval), ConfirmationDialog (upval)
        local createFragment = Roact.createFragment
        local v1 = {}
        local v2 = a1.isRespawning
            and Roact.createElement(
                IGMRespawnControllerBar,
                {inputType = a1.inputType}
            )
            or nil
        v1.RespawnDialogControllerBar = v2
        v1.ConfirmationDialog = Roact.createElement(
            ConfirmationDialog,
            {
                bindReturnToConfirm = true,
                visible = a1.isRespawning,
                titleText = a1_2.titleText,
                bodyText = a1_2.bodyText,
                confirmText = a1_2.confirmText,
                cancelText = a1_2.cancelText,
                onCancel = a1.onCancel,
                onConfirm = a1.onConfirm,
                inputType = a1.inputType,
            }
        )

        return createFragment(v1)
    end)
end)