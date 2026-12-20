-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AmpUpsell.AmpUpsell.Components.AmpWizardUserMismatchModal
-- Decompile time: 2.79 ms

local AmpUpsell = script:FindFirstAncestor("AmpUpsell")
local Parent = AmpUpsell.Parent
local React = require(Parent.React)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local Foundation = require(Parent.Foundation)
local Dialog = Foundation.Dialog
local DialogSize = Foundation.Enums.DialogSize
local ButtonVariant = Foundation.Enums.ButtonVariant
local authModalShown = require(Parent.AuthAnalytics).Events.authModalShown
local GetFFlagEnableAmpUserMismatchTelemetry = require(AmpUpsell.Flags.GetFFlagEnableAmpUserMismatchTelemetry)

return function(a1)
    -- Line: 22
    -- upvalues: useLocalization (val), React (val), GetFFlagEnableAmpUserMismatchTelemetry (val), authModalShown (val)
    -- upvalues: Dialog (val), DialogSize (val), ButtonVariant (val)
    -- types: a1: table
    local navigation = a1.navigation
    local entryPointEventCtx = a1.entryPointEventCtx
    local v1 = useLocalization({
        title = "Amp.ErrorScreen.UserMismatchTitle",
        description = "Amp.ErrorScreen.UserMismatchBody",
        ok = "CommonUI.Controls.Action.OK",
    })
    local v2 = {entryPointEventCtx}

    React.useEffect(
        function()
            -- Line: 32
            -- upvalues: GetFFlagEnableAmpUserMismatchTelemetry (upval), authModalShown (upval)
            -- upvalues: entryPointEventCtx (val)
            if GetFFlagEnableAmpUserMismatchTelemetry() then
                authModalShown(entryPointEventCtx or "", nil, "userMismatch")
            end
        end,
        v2
    )

    return React.createElement(
        Dialog.Root,
        {size = DialogSize.Medium},
        {
            Title = React.createElement(
                Dialog.Title,
                {LayoutOrder = 1, text = v1.title}
            ),
            BodyText = React.createElement(
                Dialog.Text,
                {LayoutOrder = 2, Text = v1.description}
            ),
            DialogActions = React.createElement(
                Dialog.Actions,
                {
                    LayoutOrder = 3,
                    actions = {
                        {
                            text = v1.ok,
                            variant = ButtonVariant.Emphasis,
                            onActivated = React.useCallback(
                                function() -- Line: 38; upvalues: navigation (val)
                                    navigation.goBack()
                                end,
                                {navigation}
                            ),
                        },
                    },
                }
            ),
        }
    )
end