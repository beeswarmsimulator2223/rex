-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCreation.MomentsCreation.Components.Dialogs.ExitConfirmationDialog
-- Decompile time: 1.89 ms

local MomentsCreation = script:FindFirstAncestor("MomentsCreation")
local Parent = MomentsCreation.Parent
local Foundation = require(Parent.Foundation)
local Localization = require(Parent.Localization)
local React = require(Parent.React)
local FFlagMomentsCreateAvatarPosts = require(Parent.SharedFlags).FFlagMomentsCreateAvatarPosts
local Dialog = Foundation.Dialog
local useLocalization = Localization.Hooks.useLocalization
local useCreationFlowStrings = require(MomentsCreation.Hooks.useCreationFlowStrings)
local creationFlowStrings = require(MomentsCreation.creationFlowStrings)

return function(a1)
    -- Line: 24
    -- upvalues: useCreationFlowStrings (val), FFlagMomentsCreateAvatarPosts (val), useLocalization (val)
    -- upvalues: creationFlowStrings (val), React (val), Dialog (val), Foundation (val)
    -- types: a1: table
    local v1
    local v2 = useCreationFlowStrings()

    if not FFlagMomentsCreateAvatarPosts then
        v1 = nil
    else
        local v3 = {}
        local bodyLocalizationKey = a1.bodyLocalizationKey
            or creationFlowStrings.LeaveMomentCreationBody
        v3.body = bodyLocalizationKey
        v1 = useLocalization(v3)
    end

    local createElement = React.createElement
    local Root = Dialog.Root
    local v4 = {
        disablePortal = false,
        hasBackdrop = true,
        size = Foundation.Enums.DialogSize.Medium,
    }
    local v5 = {
        DialogTitle = React.createElement(
            Dialog.Title,
            {LayoutOrder = 1, text = v2.LeaveMomentCreationTitle}
        ),
    }
    local createElement_3 = React.createElement
    local Content = Dialog.Content
    local v6 = {}
    local createElement_4 = React.createElement
    local Text = Dialog.Text
    local v7 = {}
    local body = if not FFlagMomentsCreateAvatarPosts then v2.LeaveMomentCreationBody else v1.body
    v7.Text = body
    v6.DialogText = createElement_4(Text, v7)
    v5.DialogContent = createElement_3(
        Content,
        {LayoutOrder = 2},
        v6
    )
    v5.DialogActions = React.createElement(
        Dialog.Actions,
        {
            LayoutOrder = 3,
            actions = {
                {
                    text = v2.GeneralCtaLeave,
                    variant = Foundation.Enums.ButtonVariant.Emphasis,
                    onActivated = a1.onConfirm,
                },
                {
                    text = v2.GeneralCtaCancel,
                    variant = Foundation.Enums.ButtonVariant.Standard,
                    onActivated = a1.onCancel,
                },
            },
        }
    )

    return createElement(Root, v4, v5)
end