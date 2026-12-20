-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.ShareAudience.PlaytestersOnlyShareDialog
-- Decompile time: 3.35 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local LocalizationStrings = require(BuildExperience.LocalizationStrings)
local Dialog = Foundation.Dialog
local ButtonVariant = Foundation.Enums.ButtonVariant
local DialogSize = Foundation.Enums.DialogSize

return function(a1)
    -- Line: 25
    -- upvalues: useLocalization (val), LocalizationStrings (val), ButtonVariant (val), React (val), Dialog (val)
    -- upvalues: DialogSize (val)
    -- types: a1: table
    local v1 = useLocalization({
        cancel = LocalizationStrings.SHARE_AUDIENCE_CANCEL,
        description = LocalizationStrings.SHARE_AUDIENCE_PLAYTESTERS_ONLY_DESCRIPTION,
        share = LocalizationStrings.SHARE_AUDIENCE_SHARE,
        title = LocalizationStrings.SHARE_AUDIENCE_PLAYTESTERS_ONLY_TITLE,
    })
    return React.createElement(
        Dialog.Root,
        {
            testId = "build-playtesters-only-share-dialog",
            disablePortal = a1.disablePortal == true,
            hasBackdrop = if a1.hasBackdrop ~= nil then a1.hasBackdrop else true,
            onClose = a1.onCancel,
            size = DialogSize.Small,
        },
        {
            Title = React.createElement(
                Dialog.Title,
                {LayoutOrder = 1, text = v1.title}
            ),
            Content = React.createElement(
                Dialog.Content,
                {LayoutOrder = 2},
                {
                    Description = React.createElement(
                        Dialog.Text,
                        {Text = v1.description}
                    ),
                    Error = if a1.errorText == nil then
                        nil
                    else
                        React.createElement(
                            Dialog.Text,
                            {Text = a1.errorText}
                        ),
                }
            ),
            Actions = React.createElement(
                Dialog.Actions,
                {
                    LayoutOrder = 3,
                    actions = {
                        {
                            text = v1.share,
                            variant = ButtonVariant.Emphasis,
                            onActivated = a1.onShare,
                        },
                        {
                            text = v1.cancel,
                            variant = ButtonVariant.Standard,
                            onActivated = a1.onCancel,
                        },
                    },
                }
            ),
        }
    )
end