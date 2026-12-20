-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FriendsMenu.FriendsMenu.Components.FriendsMenuButton
-- Decompile time: 4.46 ms

local FriendsMenu = script:FindFirstAncestor("FriendsMenu")
local Parent = FriendsMenu.Parent
local Context = FriendsMenu.Context
local React = require(Parent.React)
local UIBlox = require(Parent.UIBlox)
local normalizeFontFace = require(Parent.Foundation).Utility.normalizeFontFace
local RoactUtils = require(Parent.RoactUtils)
local Signals = require(Parent.Signals)
local useSignalState = require(Parent.SignalsReact).useSignalState
local FFlagUseSignalsForGameInvitesStatus = require(Parent.SharedFlags).FFlagUseSignalsForGameInvitesStatus
local GetGameInvitesStatusStore = if not FFlagUseSignalsForGameInvitesStatus then
    nil
else
    require(Parent.NotificationsCommon).GetGameInvitesStatusStore
local LocalizationHelper = (require(Parent.NotificationsCommon)).LocalizationHelper
local Constants = require(FriendsMenu.Constants)
local FriendsListContext = require(Context.FriendsListContext)

require(FriendsMenu.friendsMenuModalType)

local useSelector = RoactUtils.Hooks.RoactRodux.useSelector
local Button = UIBlox.App.Button.Button
local ButtonType = UIBlox.App.Button.Enum.ButtonType
local StandardButtonSize = UIBlox.App.Button.Enum.StandardButtonSize
local useStyle = UIBlox.Core.Style.useStyle
local InviteStatus = Constants.InviteStatus
local getLocalizedStrings = LocalizationHelper.getLocalizedStrings
local u74 = {
    inviteFriend = "Feature.SettingsHub.Action.InviteFriend",
    [InviteStatus.Success] = "Feature.SettingsHub.Label.Invited",
    [InviteStatus.Moderated] = "Feature.SettingsHub.Label.Moderated",
    [InviteStatus.Pending] = "Feature.SettingsHub.Label.Sending",
}

return function(a1)
    -- Line: 49
    -- upvalues: FFlagUseSignalsForGameInvitesStatus (val), React (val), Signals (val), GetGameInvitesStatusStore (val)
    -- upvalues: useSignalState (val), useSelector (val), getLocalizedStrings (val), u74 (val), FriendsListContext (val)
    -- upvalues: useStyle (val), InviteStatus (val), Button (val), ButtonType (val), StandardButtonSize (val)
    -- upvalues: normalizeFontFace (val)
    -- types: a1: table
    local v1, v2

    if not FFlagUseSignalsForGameInvitesStatus then
        v1 = useSelector(function(a1_2) -- Line: 60; upvalues: a1 (val)
            local friend = a1.friend
            assert(friend, "friend should be non-nil. Silence type checker.")

            return a1_2.GameInvitesStatus[friend.id]
        end)
    else
        local friend = a1.friend

        if friend then
            friend = a1.friend.id
        end

        local v3 = {friend}
        v1 = useSignalState(
            (React.useMemo(
                function() -- Line: 53; upvalues: Signals (upval), GetGameInvitesStatusStore (upval), friend (val)
                    return Signals.createComputed(function(a1)
                        -- Line: 54
                        -- upvalues: GetGameInvitesStatusStore (upval), friend (upval)
                        return (GetGameInvitesStatusStore(false).getGameInvitesStatus(a1))[friend]
                    end)
                end,
                v3
            ))
        )
    end

    local v4 = getLocalizedStrings(u74)
    local v5 = React.useContext(FriendsListContext)
    local v6 = useStyle()
    local Theme = v6 and v6.Theme
    local Font = v6 and v6.Font
    local isFetchingFriends = v5.isFetchingFriends
    local v7 = Font.BaseSize * Font.CaptionHeader.RelativeSize

    if not v1 then
        v2 = not a1.isFullRowActivatable
    else
        v2 = false

        if v1 == InviteStatus.Failed then
            v2 = not a1.isFullRowActivatable
        end
    end

    if v2 then
        return React.createElement(
            Button,
            {
                isLoading = false,
                fitContent = true,
                buttonType = ButtonType.Secondary,
                isDisabled = isFetchingFriends,
                onActivated = a1.onInvite,
                standardSize = StandardButtonSize.XSmall,
                anchorPoint = a1.anchorPoint,
                position = a1.position,
                text = v4.inviteFriend,
                layoutOrder = a1.layoutOrder,
            }
        )
    end

    return React.createElement(
        "TextLabel",
        {
            BackgroundTransparency = 1,
            TextWrapped = true,
            Text = v4[v1] or v4.inviteFriend,
            TextSize = v7,
            Size = a1.size,
            AnchorPoint = a1.anchorPoint,
            Position = a1.position,
            TextColor3 = Theme.TextDefault.Color,
            FontFace = normalizeFontFace(v6.Tokens.Typography.CaptionLarge.Font),
            LayoutOrder = a1.layoutOrder,
        }
    )
end