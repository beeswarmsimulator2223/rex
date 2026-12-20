-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GameInvite.GameInvite.Components.GameInviteFriendsList.GameInviteInviteButton
-- Decompile time: 10.36 ms

local GameInvite = script:FindFirstAncestor("GameInvite")
local Parent = GameInvite.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local FriendsMenu = require(Parent.FriendsMenu)
local NotificationsCommon = require(Parent.NotificationsCommon)
local RoactUtils = require(Parent.RoactUtils)
local Signals = require(Parent.Signals)
local useSignalState = require(Parent.SignalsReact).useSignalState
local FFlagGameInviteInExpJoinCta = require(GameInvite.Flags.FFlagGameInviteInExpJoinCta)
local isGameInviteJoinForPioneerEnabled = NotificationsCommon.isGameInviteJoinForPioneerEnabled
local GameInviteConstants = require(GameInvite.GameInviteConstants)
local FFlagUseSignalsForGameInvitesStatus = require(Parent.SharedFlags).FFlagUseSignalsForGameInvitesStatus
local GetGameInvitesStatusStore = if not FFlagUseSignalsForGameInvitesStatus then
    nil
else
    NotificationsCommon.GetGameInvitesStatusStore
local getLocalizedStrings = NotificationsCommon.LocalizationHelper.getLocalizedStrings
local useSelector = RoactUtils.Hooks.RoactRodux.useSelector
local InviteStatus = FriendsMenu.InviteStatus
local Button = Foundation.Button
local Text = Foundation.Text
local View = Foundation.View
local ButtonVariant = Foundation.Enums.ButtonVariant
local InputSize = Foundation.Enums.InputSize
local FillBehavior = Foundation.Enums.FillBehavior
local u61 = {}
u61.MinSize = Vector2.new(GameInviteConstants.Layout.JoinCtaMinWidth, 0)
u61.MaxSize = Vector2.new(GameInviteConstants.Layout.JoinCtaMaxWidth, (1 / 0))
local u73 = {
    inviteFriend = "Feature.SettingsHub.Action.InviteFriend",
    [InviteStatus.Success] = "Feature.SettingsHub.Label.Invited",
    [InviteStatus.Moderated] = "Feature.SettingsHub.Label.Moderated",
    [InviteStatus.Pending] = "Feature.SettingsHub.Label.Sending",
}

return function(a1)
    -- Line: 49
    -- upvalues: React (val), FriendsMenu (val), FFlagUseSignalsForGameInvitesStatus (val), Signals (val)
    -- upvalues: GetGameInvitesStatusStore (val), useSignalState (val), useSelector (val), getLocalizedStrings (val)
    -- upvalues: u73 (val), FFlagGameInviteInExpJoinCta (val), isGameInviteJoinForPioneerEnabled (val)
    -- upvalues: InviteStatus (val), Button (val), ButtonVariant (val), InputSize (val), FillBehavior (val), Text (val)
    -- upvalues: View (val), u61 (val)
    -- types: a1: table
    local v1, v2, v3, v4
    local userId = a1.userId
    local rowNumber = a1.rowNumber
    local isFetchingFriends = React.useContext(FriendsMenu.FriendsListContext).isFetchingFriends
    local inviteSingleFriend = React.useContext(FriendsMenu.InviteFriendContext).inviteSingleFriend
    local v5 = {inviteSingleFriend, userId, rowNumber}
    local v6 = React.useCallback(
        function() -- Line: 54; upvalues: inviteSingleFriend (val), userId (val), rowNumber (val)
            inviteSingleFriend(userId, rowNumber)
        end,
        v5
    )

    if not FFlagUseSignalsForGameInvitesStatus then
        v2 = nil
    else
        v3 = {userId}
        v2 = React.useMemo(
            function() -- Line: 59; upvalues: Signals (upval), GetGameInvitesStatusStore (upval), userId (val)
                return Signals.createComputed(function(a1)
                    -- Line: 60
                    -- upvalues: GetGameInvitesStatusStore (upval), userId (upval)
                    return (GetGameInvitesStatusStore(false).getGameInvitesStatus(a1))[userId]
                end)
            end,
            v3
        )
    end

    v5 = if not FFlagUseSignalsForGameInvitesStatus then
        useSelector(function(a1) -- Line: 67; upvalues: userId (val)
            return a1.GameInvitesStatus[userId]
        end)
    else
        useSignalState(v2)
    v3 = getLocalizedStrings(u73)

    if not FFlagGameInviteInExpJoinCta and not isGameInviteJoinForPioneerEnabled then
        if v5 ~= nil and v5 ~= InviteStatus.Failed then
            local createElement = React.createElement
            v1 = {tag = "auto-xy text-caption-large content-default"}
            local inviteFriend = v3[v5] or v3.inviteFriend
            v1.Text = inviteFriend
            v1.LayoutOrder = a1.layoutOrder

            return createElement(Text, v1)
        end

        return React.createElement(
            Button,
            {
                text = v3.inviteFriend,
                variant = ButtonVariant.Standard,
                size = InputSize.Small,
                isDisabled = isFetchingFriends,
                onActivated = v6,
                LayoutOrder = a1.layoutOrder,
            }
        )
    end

    if v5 == nil then
        v4 = React.createElement(
            Button,
            {
                text = v3.inviteFriend,
                variant = ButtonVariant.Standard,
                size = InputSize.Small,
                fillBehavior = FillBehavior.Fill,
                isDisabled = isFetchingFriends,
                onActivated = v6,
            }
        )
    elseif v5 ~= InviteStatus.Failed then
        local createElement_3 = React.createElement
        v1 = {tag = "fill auto-xy text-caption-large text-wrap text-align-x-center content-default"}
        local inviteFriend_2 = v3[v5] or v3.inviteFriend
        v1.Text = inviteFriend_2
        v4 = createElement_3(Text, v1)
    else
        v4 = React.createElement(
            Button,
            {
                text = v3.inviteFriend,
                variant = ButtonVariant.Standard,
                size = InputSize.Small,
                fillBehavior = FillBehavior.Fill,
                isDisabled = isFetchingFriends,
                onActivated = v6,
            }
        )
    end

    return React.createElement(
        View,
        {
            tag = "row align-x-center align-y-center auto-xy",
            sizeConstraint = u61,
            LayoutOrder = a1.layoutOrder,
        },
        {Content = v4}
    )
end