-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarWorkshop.AvatarWorkshop.Components.Modals.RespawnDialog
-- Decompile time: 5.06 ms

local Parent = script:FindFirstAncestor("AvatarWorkshop").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local Dialog = Foundation.Dialog
local ButtonVariant = Foundation.Enums.ButtonVariant
local useLocalization = require(Parent.Localization).Hooks.useLocalization

return function(a1)
    -- Line: 31
    -- upvalues: useLocalization (val), ButtonVariant (val), React (val), Dialog (val), Foundation (val)
    -- types: a1: table
    local v1
    local v2 = useLocalization({
        heading = "Feature.AvatarSwitcher.Heading.RespawnToSwitch",
        respawnLaterMessage = "Feature.AvatarSwitcher.Label.RespawnLater",
        respawnNotAllowedMessage = "Feature.AvatarSwitcher.Message.RespawnNotAllowed",
        respawn = "Feature.AvatarSwitcher.Action.Respawn",
        respawnLater = "Feature.AvatarSwitcher.Action.RespawnLater",
        ok = "Feature.AvatarSwitcher.Action.OK",
    })
    local v3 = a1.savingChoice ~= nil

    if not a1.respawnEnabled then
        v1 = {
            {
                testId = "avatar-workshop-respawn-ok-button",
                text = v2.ok,
                variant = ButtonVariant.Emphasis,
                onActivated = a1.onDefer,
                isLoading = v3,
            },
        }
    else
        v1 = {
            {
                testId = "avatar-workshop-respawn-button",
                text = v2.respawn,
                variant = ButtonVariant.Emphasis,
                onActivated = a1.onRespawn,
                isLoading = a1.savingChoice == "Respawn",
                isDisabled = v3,
            },
            {
                testId = "avatar-workshop-respawn-later-button",
                text = v2.respawnLater,
                variant = ButtonVariant.Standard,
                onActivated = a1.onDefer,
                isLoading = a1.savingChoice == "Defer",
                isDisabled = v3,
            },
        }
    end

    local createElement = React.createElement
    local Root = Dialog.Root
    local v4 = {
        disablePortal = false,
        hasBackdrop = true,
        size = Foundation.Enums.DialogSize.Small,
        onClose = if not v3 then a1.onClose else nil,
    }
    local v5 = {
        DialogTitle = React.createElement(
            Dialog.Title,
            {text = v2.heading}
        ),
    }
    local createElement_3 = React.createElement
    local Content = Dialog.Content
    local v6 = {}
    local createElement_4 = React.createElement
    local Text = Dialog.Text
    local v7 = {}
    local respawnLaterMessage = if not a1.respawnEnabled then
        v2.respawnNotAllowedMessage
    else
        v2.respawnLaterMessage
    v7.Text = respawnLaterMessage
    v6.DialogText = createElement_4(Text, v7)
    v5.DialogContent = createElement_3(
        Content,
        {LayoutOrder = 1},
        v6
    )
    v5.DialogActions = React.createElement(
        Foundation.View,
        {tag = "col size-full-0 auto-y", LayoutOrder = 2, testId = "avatar-workshop-respawn-actions"},
        {
            Buttons = React.createElement(
                Foundation.ButtonGroup,
                {
                    buttons = v1,
                    orientation = Foundation.Enums.Orientation.Vertical,
                    fillBehavior = Foundation.Enums.FillBehavior.Fill,
                }
            ),
        }
    )

    return createElement(Root, v4, v5)
end