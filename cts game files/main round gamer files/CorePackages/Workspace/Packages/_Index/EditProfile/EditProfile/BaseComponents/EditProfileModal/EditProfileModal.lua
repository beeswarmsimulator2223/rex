-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.EditProfile.EditProfile.BaseComponents.EditProfileModal.EditProfileModal
-- Decompile time: 1.83 ms

local Parent = script:FindFirstAncestor("EditProfile").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local Dialog = Foundation.Dialog
local ButtonVariant = Foundation.Enums.ButtonVariant
local useLocalization = require(Parent.Localization).Hooks.useLocalization

return function(a1)
    -- Line: 19
    -- upvalues: useLocalization (val), React (val), Dialog (val), ButtonVariant (val)
    -- types: a1: table
    local v1 = useLocalization({title = a1.titleKey, saveButtonText = a1.saveKey})
    return React.createElement(
        Dialog.Root,
        {onClose = a1.onClose},
        {
            Title = React.createElement(
                Dialog.Title,
                {LayoutOrder = 1, text = v1.title}
            ),
            Content = React.createElement(
                Dialog.Content,
                {LayoutOrder = 2},
                a1.component
            ),
            Actions = React.createElement(
                Dialog.Actions,
                {
                    LayoutOrder = 3,
                    actions = {
                        {
                            text = v1.saveButtonText,
                            variant = ButtonVariant.Emphasis,
                            isLoading = a1.isLoading,
                            isDisabled = a1.isDisabled,
                            onActivated = a1.onSave,
                        },
                    },
                }
            ),
        }
    )
end