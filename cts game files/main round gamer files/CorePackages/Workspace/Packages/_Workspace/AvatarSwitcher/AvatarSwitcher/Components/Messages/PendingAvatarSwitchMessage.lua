-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarSwitcher.AvatarSwitcher.Components.Messages.PendingAvatarSwitchMessage
-- Decompile time: 3.16 ms

local AvatarSwitcher = script:FindFirstAncestor("AvatarSwitcher")
local Parent = AvatarSwitcher.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local useSignalState = (require(Parent.SignalsReact)).useSignalState
local MessageCard = require(AvatarSwitcher.Components.Messages.MessageCard)
local getAvatarSwitcherStore = require(AvatarSwitcher.Stores.getAvatarSwitcherStore)

return function(a1)
    -- Line: 18
    -- upvalues: useSignalState (val), getAvatarSwitcherStore (val), useLocalization (val), React (val)
    -- upvalues: Foundation (val), MessageCard (val)
    -- types: a1: table
    local v1 = useSignalState(getAvatarSwitcherStore)
    local v2 = useSignalState(v1.getPendingAvatarName)
    local v3 = useLocalization({
        messageContent = "Feature.AvatarSwitcher.Message.SwitchingDeferred",
        messageHeader = {"Feature.AvatarSwitcher.Heading.AvatarSwitchedConfirmation", avatarName = v2},
    })

    if v2 == nil then
        return nil
    end

    return (React.createElement(
        Foundation.View,
        {tag = "size-full-0 auto-y"},
        {
            WarningMessage = React.createElement(
                MessageCard,
                {
                    icon = "Info",
                    headerText = v3.messageHeader,
                    contentText = v3.messageContent,
                    onClose = v1.clearPendingAvatarName,
                    Size = UDim2.new(1, 0, 0, 0),
                    AutomaticSize = Enum.AutomaticSize.Y,
                    LayoutOrder = a1.LayoutOrder,
                }
            ),
        }
    ))
end