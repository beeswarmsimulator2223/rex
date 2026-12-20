-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.EventReceivers.AppChatThirdPartySettingsEventReceiver
-- Decompile time: 2.31 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local React = require(Parent.React)
local Responsive = require(Parent.Responsive)
local useDispatch = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local useProperty = require(Parent.GuiObjectUtils).useProperty
local ThirdPartyChatSettingsLoaded = require(AppChat.Actions.ThirdPartyChatSettingsLoaded)
local ThirdPartyUserService = game:GetService("ThirdPartyUserService")

return function()
    -- Line: 10
    -- upvalues: useDispatch (val), useProperty (val), ThirdPartyUserService (val), Responsive (val), React (val)
    -- upvalues: ThirdPartyChatSettingsLoaded (val)
    local u1 = useDispatch()
    local u5 = useProperty(ThirdPartyUserService, "FriendCommunicationRestrictionStatus")
    local u8 = Responsive.usePreferredInput()
    local v1 = {u1, u5, u8}

    React.useEffect(
        function()
            -- Line: 14
            -- upvalues: u1 (val), u5 (val), u8 (val), Responsive (upval), ThirdPartyChatSettingsLoaded (upval)
            if u1 and u5 then
                local NotRestricted = u5

                if u8 ~= Responsive.Input.Directional
                    and u5 == Enum.ChatRestrictionStatus.Unknown then
                    NotRestricted = Enum.ChatRestrictionStatus.NotRestricted
                end

                u1(ThirdPartyChatSettingsLoaded(NotRestricted))
            end
        end,
        v1
    )

    return nil
end