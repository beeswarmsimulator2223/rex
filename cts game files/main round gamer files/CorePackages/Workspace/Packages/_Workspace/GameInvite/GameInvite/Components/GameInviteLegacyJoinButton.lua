-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GameInvite.GameInvite.Components.GameInviteLegacyJoinButton
-- Decompile time: 2.74 ms

local GameInvite = script:FindFirstAncestor("GameInvite")
local Parent = GameInvite.Parent
local React = require(Parent.React)
local UIBlox = require(Parent.UIBlox)
local LocalizationHelper = (require(Parent.NotificationsCommon)).LocalizationHelper
local useGetPresenceByUserId = require(Parent.FriendsCommon).Hooks.useGetPresenceByUserId
local isInOtherServerOfThisExperience = require(GameInvite.utils.isInOtherServerOfThisExperience)
local Button = UIBlox.App.Button.Button
local ButtonType = UIBlox.App.Button.Enum.ButtonType
local StandardButtonSize = UIBlox.App.Button.Enum.StandardButtonSize
local getLocalizedStrings = LocalizationHelper.getLocalizedStrings
local u37 = {skipFetch = true}
local u38 = {join = "Feature.Profile.Action.JoinGame"}

return function(a1)
    -- Line: 31
    -- upvalues: useGetPresenceByUserId (val), u37 (val), getLocalizedStrings (val), u38 (val)
    -- upvalues: isInOtherServerOfThisExperience (val), React (val), Button (val), ButtonType (val)
    -- upvalues: StandardButtonSize (val)
    -- types: a1: table
    local v1 = useGetPresenceByUserId(a1.userId, u37)
    local v2 = getLocalizedStrings(u38)

    if not isInOtherServerOfThisExperience(v1, a1.universeId, a1.jobId) then
        return nil
    end

    return React.createElement(
        Button,
        {
            isDisabled = false,
            isLoading = false,
            fitContent = true,
            buttonType = ButtonType.Secondary,
            onActivated = function() -- Line: 42; upvalues: a1 (val)
                a1.onJoin(a1.userId)
            end,
            standardSize = StandardButtonSize.XSmall,
            text = v2.join,
            layoutOrder = a1.layoutOrder,
        }
    )
end