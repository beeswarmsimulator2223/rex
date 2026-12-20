-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.UserRelationshipModals.UserRelationshipModals.Components.PromptFriendRequestModal
-- Decompile time: 6.78 ms

local Parent = script:FindFirstAncestor("UserRelationshipModals").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local Dialog = Foundation.Dialog
local DialogSize = Foundation.Enums.DialogSize
local ButtonVariant = Foundation.Enums.ButtonVariant
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local UserTile_2 = require(Parent.UserTile)
local UserTile = UserTile_2.UserTile
local LayoutMode = UserTile_2.LayoutMode
local u32 = game:DefineFastInt("PromptFriendRequestModalInputDelayMs", 1000)

return function(a1)
    -- Line: 27
    -- upvalues: useLocalization (val), React (val), Dialog (val), DialogSize (val), Foundation (val), UserTile (val)
    -- upvalues: LayoutMode (val), ButtonVariant (val), u32 (val)
    -- types: a1: table
    local v1 = useLocalization({
        titleText = "InGame.FriendPlayerPrompt.Title.SendFriendRequest.FriendsRename",
        sendText = "InGame.FriendPlayerPrompt.Action.Send",
    })
    local createElement = React.createElement
    local Root = Dialog.Root
    local v2 = {size = DialogSize.Medium, onClose = a1.onClose}
    local v3 = {
        DialogTitle = React.createElement(
            Dialog.Title,
            {text = v1.titleText}
        ),
        Avatar = React.createElement(
            Foundation.View,
            {tag = "row align-x-center size-full-3000", LayoutOrder = 2},
            {
                UserTile = React.createElement(
                    UserTile,
                    {
                        userId = a1.userId,
                        title = a1.displayName,
                        subtitle = "@" .. a1.username,
                        layoutMode = LayoutMode.compact,
                    }
                ),
            }
        ),
        Buffer = React.createElement(
            Foundation.View,
            {tag = "size-full-500", LayoutOrder = 3}
        ),
    }
    local createElement_5 = React.createElement
    local Actions = Dialog.Actions
    local v4 = {LayoutOrder = 4}
    local v5 = {}
    local v6 = {
        text = v1.sendText,
        variant = ButtonVariant.Emphasis,
        onActivated = a1.onSendClicked,
    }
    local inputDelay = if a1.inputDelay ~= nil then a1.inputDelay else u32 / 1000
    v6.inputDelay = inputDelay
    v5[1] = v6
    v4.actions = v5
    v3.DialogActions = createElement_5(Actions, v4)

    return createElement(Root, v2, v3)
end