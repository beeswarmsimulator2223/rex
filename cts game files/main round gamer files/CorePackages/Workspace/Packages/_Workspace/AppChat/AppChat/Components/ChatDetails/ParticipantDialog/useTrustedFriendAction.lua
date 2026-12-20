-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatDetails.ParticipantDialog.useTrustedFriendAction
-- Decompile time: 7.67 ms

local Parent = script:FindFirstAncestor("AppChat").Parent
local React = require(Parent.React)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local getTrustedFriendAction = require(script.Parent.getTrustedFriendAction)

return function(a1)
    -- Line: 23
    -- upvalues: React (val), useLocalization (val), getTrustedFriendAction (val)
    -- types: a1: string
    local v1, u5 = React.useState(nil)
    local v2, u10 = React.useState(0)
    local v3 = useLocalization({
        addTrustedFriendText = "Feature.Friends.TrustedFriend.Label.AddTrustedFriend",
        acceptTrustedFriendText = "Feature.Friends.TrustedFriend.AcceptTrustedRequest",
        removeTrustedFriendText = "Feature.Friends.TrustedFriend.Action.RemoveTrustedFriend",
        removeTrustedFriendToastText = "Feature.Friends.TrustedFriend.Toast.TrustedFriendRemoved",
    })
    local v4 = React.useCallback(
        function() -- Line: 35; upvalues: u10 (val)
            u10(function(a1) -- Line: 36
                return a1 + 1
            end)
        end,
        {}
    )
    local v5 = {a1, v2}

    React.useEffect(
        function() -- Line: 41; upvalues: a1 (val), u5 (val), getTrustedFriendAction (upval)
            if a1 == "" then
                u5(nil)
                return
            end

            local u4 = true
            u5(nil)

            ;((getTrustedFriendAction(a1)):andThen(function(a1) -- Line: 54; upvalues: u4 (ref), u5 (upval)
                if u4 then
                    u5(a1)
                end
            end)):catch(function() -- Line: 59; upvalues: u4 (ref), u5 (upval)
                if u4 then
                    u5(nil)
                end
            end)

            return function() -- Line: 65; upvalues: u4 (ref)
                u4 = false
            end
        end,
        v5
    )

    local actionType = if v1 == nil then nil else v1.actionType

    return {
        action = v1,
        actionText = if actionType ~= "RemoveTrustedConnection" then
            if actionType ~= "AddIncomingTrustedConnection" then
                if actionType ~= "AddTrustedConnection" then nil else v3.addTrustedFriendText
            else
                v3.acceptTrustedFriendText
        else
            v3.removeTrustedFriendText,
        toastText = v3.removeTrustedFriendToastText,
        refetch = v4,
    }
end