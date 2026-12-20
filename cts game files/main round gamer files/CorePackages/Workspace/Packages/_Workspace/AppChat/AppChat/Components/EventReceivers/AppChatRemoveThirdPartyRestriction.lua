-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.EventReceivers.AppChatRemoveThirdPartyRestriction
-- Decompile time: 0.95 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local React = require(Parent.React)
local useDispatch = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local ThirdPartyChatSettingsLoaded = require(AppChat.Actions.ThirdPartyChatSettingsLoaded)

return function() -- Line: 7; upvalues: useDispatch (val), React (val), ThirdPartyChatSettingsLoaded (val)
    local u1 = useDispatch()
    local v1 = {u1}

    React.useEffect(
        function() -- Line: 9; upvalues: u1 (val), ThirdPartyChatSettingsLoaded (upval)
            if u1 then
                u1(ThirdPartyChatSettingsLoaded(Enum.ChatRestrictionStatus.NotRestricted))
            end
        end,
        v1
    )

    return nil
end