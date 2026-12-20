-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AccountUpgrade.AccountUpgrade.SuccessModal.AccountUpgradeSuccessView
-- Decompile time: 5.30 ms

local Parent = script:FindFirstAncestor("AccountUpgrade").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local Localization = require(Parent.Localization)
local AccountUpgradeDialog = require(script.Parent.AccountUpgradeDialog)
local AccountUpgradeIdentityHeader = require(script.Parent.AccountUpgradeIdentityHeader)
local AccountUpgradeDialogActions = require(script.Parent.AccountUpgradeDialogActions)
local Text = Foundation.Text
local View = Foundation.View
local ButtonVariant = Foundation.Enums.ButtonVariant
local useLocalization = Localization.Hooks.useLocalization

return function(a1)
    -- Line: 43
    -- upvalues: useLocalization (val), ButtonVariant (val), React (val), View (val), AccountUpgradeIdentityHeader (val)
    -- upvalues: Text (val), AccountUpgradeDialogActions (val), AccountUpgradeDialog (val)
    -- types: a1: table
    local v1
    local v2 = useLocalization({
        respawnNowText = "Authentication.SignUp.Action.RespawnNow",
        applyLaterText = "Authentication.SignUp.Action.ApplyOnNextRespawn",
        confirmText = "CommonUI.Controls.Action.OK",
        usernameChangedBody = {"Authentication.SignUp.Description.UsernameChanged", platform = a1.linkedAccountType},
        usernameUnchangedBody = {"Authentication.SignUp.Description.UsernameUnchanged", platform = a1.linkedAccountType},
    })
    local didUsernameChange = a1.didUsernameChange and a1.canRespawn ~= false
    local usernameChangedBody = if not didUsernameChange then
        v2.usernameUnchangedBody
    else
        v2.usernameChangedBody

    if not didUsernameChange then
        v1 = {
            {
                text = v2.confirmText,
                variant = ButtonVariant.Emphasis,
                onActivated = a1.onConfirm,
            },
        }
    else
        v1 = {
            {
                text = v2.respawnNowText,
                variant = ButtonVariant.Emphasis,
                onActivated = a1.onRespawnNow,
            },
            {
                text = v2.applyLaterText,
                variant = ButtonVariant.Standard,
                onActivated = a1.onApplyLater,
            },
        }
    end

    return React.createElement(
        AccountUpgradeDialog,
        {
            testId = "account-upgrade-success-dialog",
            hasBackdrop = a1.hasBackdrop,
            children = {
                Content = React.createElement(
                    View,
                    {tag = "col align-x-center gap-xxlarge size-full-0 auto-y"},
                    {
                        IdentityHeader = React.createElement(
                            AccountUpgradeIdentityHeader,
                            {
                                LayoutOrder = 1,
                                userId = a1.userId,
                                displayName = a1.displayName,
                                username = a1.username,
                            }
                        ),
                        BodyAndActions = React.createElement(
                            View,
                            {tag = "col align-x-center gap-xlarge size-full-0 auto-y", LayoutOrder = 2},
                            {
                                Body = React.createElement(
                                    Text,
                                    {
                                        tag = "size-full-0 auto-y text-body-large text-wrap text-align-x-left content-default",
                                        LayoutOrder = 1,
                                        testId = "account-upgrade-success-body",
                                        Text = usernameChangedBody,
                                    }
                                ),
                                Actions = React.createElement(
                                    AccountUpgradeDialogActions,
                                    {LayoutOrder = 2, buttons = v1}
                                ),
                            }
                        ),
                    }
                ),
            },
        }
    )
end