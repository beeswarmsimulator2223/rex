-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarSwitcher.AvatarSwitcher.Components.Messages.AvatarsUnsupportedMessage
-- Decompile time: 3.72 ms

local AvatarSwitcher = script:FindFirstAncestor("AvatarSwitcher")
local Parent = AvatarSwitcher.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local useSignalState = (require(Parent.SignalsReact)).useSignalState
local MessageCard = require(AvatarSwitcher.Components.Messages.MessageCard)
local ExperienceAvatarSupportType = require(AvatarSwitcher.Enums.ExperienceAvatarSupportType)
local getAvatarSwitcherStore = require(AvatarSwitcher.Stores.getAvatarSwitcherStore)
local FFlagAvatarSwitcherUiFixes = (require(Parent.AvatarExperienceFlags)).FFlagAvatarSwitcherUiFixes

return function(a1)
    -- Line: 21
    -- upvalues: useSignalState (val), getAvatarSwitcherStore (val), useLocalization (val)
    -- upvalues: FFlagAvatarSwitcherUiFixes (val), ExperienceAvatarSupportType (val), React (val), Foundation (val)
    -- upvalues: MessageCard (val)
    -- types: a1: table
    local v1 = useSignalState((useSignalState(getAvatarSwitcherStore)).getExperienceAvatarSupportType)
    local v2 = useLocalization(
        if not FFlagAvatarSwitcherUiFixes then
            {
                messageHeader = "Feature.AvatarSwitcher.Heading.Unsupported",
                messageContent = "Feature.AvatarSwitcher.Message.Unsupported",
            }
        else
            {messageHeader = "Feature.AvatarSwitcher.Heading.PresetAvatars"}
    )

    if v1 ~= ExperienceAvatarSupportType.NoSupport then
        return nil
    end

    return (React.createElement(
        Foundation.View,
        {tag = "size-full-0 auto-y", LayoutOrder = a1.LayoutOrder},
        {
            WarningMessage = React.createElement(
                MessageCard,
                {
                    icon = "Info",
                    headerText = v2.messageHeader,
                    contentText = if not FFlagAvatarSwitcherUiFixes then v2.messageContent else nil,
                    Size = UDim2.new(1, 0, 0, 0),
                    AutomaticSize = Enum.AutomaticSize.Y,
                }
            ),
        }
    ))
end