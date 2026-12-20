-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AmpV2Wizard.AmpV2Wizard.GenericErrorModal
-- Decompile time: 1.89 ms

local Parent = script:FindFirstAncestor("AmpV2Wizard").Parent
local React = require(Parent.React)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local Foundation = require(Parent.Foundation)
local Dialog = Foundation.Dialog
local ButtonVariant = Foundation.Enums.ButtonVariant
local DialogSize = Foundation.Enums.DialogSize
local Orientation = Foundation.Enums.Orientation

return function(a1)
    -- Line: 19
    -- upvalues: useLocalization (val), React (val), Dialog (val), DialogSize (val), Orientation (val)
    -- upvalues: ButtonVariant (val)
    -- types: a1: table
    local v1 = useLocalization({
        title = "Feature.Parents.Title.SomethingWentWrong",
        close = "Common.VerifiedParentalConsent.Action.Close",
    })
    return React.createElement(
        Dialog.Root,
        {size = DialogSize.Small, onClose = a1.onClose},
        {
            Title = React.createElement(
                Dialog.Title,
                {LayoutOrder = 1, text = v1.title}
            ),
            Actions = React.createElement(
                Dialog.Actions,
                {
                    LayoutOrder = 2,
                    orientation = Orientation.Vertical,
                    actions = {
                        {
                            text = v1.close,
                            variant = ButtonVariant.Emphasis,
                            onActivated = a1.onClose,
                        },
                    },
                }
            ),
        }
    )
end