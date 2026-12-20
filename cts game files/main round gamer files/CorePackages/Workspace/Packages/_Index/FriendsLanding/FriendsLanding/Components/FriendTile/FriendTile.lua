-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FriendsLanding.FriendsLanding.Components.FriendTile.FriendTile
-- Decompile time: 7.04 ms

local FriendsLanding = script:FindFirstAncestor("FriendsLanding")
local Parent = FriendsLanding.Parent
local dependencies = require(FriendsLanding.dependencies)
local React = dependencies.React
local Roact = dependencies.Roact
local UIBlox = dependencies.UIBlox
local t = dependencies.t
local withStyle = UIBlox.Style.withStyle
local withLocalization = dependencies.withLocalization
local UserProfiles = require(Parent.UserProfiles)
local userPresenceText = require(FriendsLanding.Friends.userPresenceText)
local userPresenceIcon = require(FriendsLanding.Friends.userPresenceIcon)
local getCorrectUserPresence = require(FriendsLanding.Friends.getCorrectUserPresence)
local memoize = dependencies.memoize
local createRelevancyInfo = require(script.Parent.createRelevancyInfo)
local SocialCommon = require(Parent.SocialCommon)
local ButtonTypes = require(Parent.UserList).Enums.ButtonTypes
local ButtonVariant = require(Parent.Foundation).Enums.ButtonVariant
local FriendTileWithTrustedIndicator = require(script.Parent.FriendTileWithTrustedIndicator)
local FFlagFriendsPageUserListEnabled = require(Parent.SharedFlags).FFlagFriendsPageUserListEnabled
local FFlagFriendsPageViewBtnEnabled = require(Parent.SharedFlags).FFlagFriendsPageViewBtnEnabled
local FFlagEnableBlackbirdCheck = require(Parent.SharedFlags).FFlagEnableBlackbirdCheck
local FFlagFriendsPageUserListCtaEnabled = require(FriendsLanding.Flags.FFlagFriendsPageUserListCtaEnabled)
local v1 = Roact.PureComponent:extend("FriendTile")
v1.validateProps = t.strictInterface({
    user = t.table,
    index = t.number,
    openPlayerProfileHandle = t.callback,
    pageLoadingTimeReport = t.optional(t.callback),
    createRow = t.optional(t.callback),
    selected = t.optional(t.boolean),
    focusGuiObject = t.optional(t.callback),
    userProfile = t.optional(t.table),
    trustedConnection = t.optional(t.boolean),
    isRobloxSubscriber = t.optional(t.boolean),
    isLuobu = t.optional(t.boolean),
    buttons = t.optional(
        t.array(
            t.strictInterface({
                icon = t.optional(t.string),
                onActivated = t.optional(t.callback),
                isSecondary = t.optional(t.boolean),
                isDisabled = t.optional(t.boolean),
            })
        )
    ),
})
v1.defaultProps = {
    isLuobu = false,
    index = 1,
    trustedConnection = false,
    user = {username = ""},
    openPlayerProfileHandle = function() -- Line: 65
    end,
}

function v1.init(a1)
    -- Line: 72
    -- upvalues: memoize (val), createRelevancyInfo (val), Roact (val), FFlagFriendsPageUserListEnabled (val)
    -- upvalues: SocialCommon (val)
    a1.state = {isFirstRender = true}
    a1.makeRelevancyInfo = memoize(createRelevancyInfo)
    a1.playerTileRef = Roact.createRef()

    function a1.checkAndSetSelected() -- Line: 77; upvalues: a1 (val)
        if a1.props.selected and a1.props.focusGuiObject then
            local v1 = a1.playerTileRef:getValue()

            if v1 then
                a1.props.focusGuiObject(v1)
            end
        end
    end

    a1.getPresenceType = if not FFlagFriendsPageUserListEnabled then
        nil
    else
        function(a1) -- Line: 87; upvalues: SocialCommon (upval)
            return string.gsub(tostring(a1 or ""), "PresenceType%.", "")
                or SocialCommon.Enums.PresenceTypes.Offline
        end

    function a1.openProfilePeekViewHandle() -- Line: 93; upvalues: a1 (val)
        return a1.props.openPlayerProfileHandle(a1.props.user.id, a1.props.index, a1.props.user)
    end
end

function v1.didMount(a1) -- Line: 98
    if a1.props.pageLoadingTimeReport then
        a1.props.pageLoadingTimeReport()
    end

    a1.checkAndSetSelected()
end

function v1.render(a1)
    -- Line: 106
    -- upvalues: getCorrectUserPresence (val), userPresenceText (val), userPresenceIcon (val), withStyle (val)
    -- upvalues: withLocalization (val), FFlagFriendsPageUserListEnabled (val), FFlagFriendsPageUserListCtaEnabled (val)
    -- upvalues: FFlagFriendsPageViewBtnEnabled (val), ButtonTypes (val), ButtonVariant (val), UserProfiles (val)
    -- upvalues: React (val), FriendTileWithTrustedIndicator (val), FFlagEnableBlackbirdCheck (val)
    local user = a1.props.user
    local u5 = getCorrectUserPresence(user)
    local u7 = userPresenceText[u5]
    local u9 = userPresenceIcon[u5]

    if not a1.playerTileRef:getValue() then
        a1:setState({isFirstRender = false})
    end

    return withStyle(function(a1_2)
        -- Line: 121
        -- upvalues: withLocalization (upval), u7 (val), FFlagFriendsPageUserListEnabled (upval), a1 (val), user (val)
        -- upvalues: u9 (val), u5 (val), FFlagFriendsPageUserListCtaEnabled (upval)
        -- upvalues: FFlagFriendsPageViewBtnEnabled (upval), ButtonTypes (upval), ButtonVariant (upval)
        -- upvalues: UserProfiles (upval), React (upval), FriendTileWithTrustedIndicator (upval)
        -- upvalues: FFlagEnableBlackbirdCheck (upval)
        return withLocalization({
            accountDeletedText = "Feature.Friends.Action.AccountDeleted",
            trustedText = "Feature.Friends.TrustedConnection.Label.Trusted",
            presenceText = u7,
        })(function(a1_3)
            -- Line: 126
            -- upvalues: FFlagFriendsPageUserListEnabled (upval), a1 (upval), user (upval), u9 (upval), a1_2 (val)
            -- upvalues: u5 (upval), FFlagFriendsPageUserListCtaEnabled (upval), FFlagFriendsPageViewBtnEnabled (upval)
            -- upvalues: ButtonTypes (upval), ButtonVariant (upval), UserProfiles (upval), React (upval)
            -- upvalues: FriendTileWithTrustedIndicator (upval), FFlagEnableBlackbirdCheck (upval)
            local v1 = a1_3.presenceText or nil
            local accountDeletedText = a1_3.accountDeletedText

            if not FFlagFriendsPageUserListEnabled then
                local combinedName = nil
                local v2 = nil

                if a1.props.userProfile then
                    combinedName = a1.props.userProfile.names.combinedName
                    v2 = UserProfiles.Formatters.formatUsername(a1.props.userProfile.names.username)
                    user.isDeleted = a1.props.userProfile.isDeleted
                end

                return React.createElement(
                    FriendTileWithTrustedIndicator,
                    {
                        user = user,
                        userPresence = u5,
                        title = if not combinedName then user.displayName else combinedName,
                        subtitle = if not v2 then "@" .. user.username else v2,
                        relevancyInfo = if combinedName then
                            a1.makeRelevancyInfo(user, v1, u9, nil, a1_2.Theme, a1.props.index, a1.props.isLuobu, a1_2.Font, accountDeletedText, true)
                        else
                            nil,
                        index = a1.props.index,
                        openPlayerProfile = a1.openProfilePeekViewHandle,
                        playerTileRef = a1.playerTileRef,
                        buttons = a1.props.buttons,
                        isTrustedConnection = a1.props.trustedConnection,
                        isVerified = a1.props.userProfile and a1.props.userProfile.isVerified,
                        isRobloxSubscriber = if not FFlagEnableBlackbirdCheck then nil else a1.props.isRobloxSubscriber,
                    }
                )
            end

            local v3 = a1.makeRelevancyInfo(user, v1, u9, nil, a1_2.Theme, a1.props.index, a1.props.isLuobu, a1_2.Font, accountDeletedText, true)

            return a1.props.createRow({
                onRowActivated = a1.openProfilePeekViewHandle,
                contextualInfo = v3 and {text = v3.text, icon = v3.icon},
                presence = a1.getPresenceType(u5),
                primaryCta = if FFlagFriendsPageUserListCtaEnabled or not FFlagFriendsPageViewBtnEnabled then
                    nil
                else
                    {
                        minWidth = 64,
                        maxWidth = 90,
                        type = ButtonTypes.View,
                        onActivated = a1.openProfilePeekViewHandle,
                        variant = ButtonVariant.Standard,
                    },
            })
        end)
    end)
end

return v1