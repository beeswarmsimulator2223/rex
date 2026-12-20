-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.UserTile.UserTile.Components.UserTile
-- Decompile time: 10.18 ms

local UserTile = script:FindFirstAncestor("UserTile")
local Parent = UserTile.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local TitleStack = require(UserTile.Components.TitleStack)
local Avatar = require(UserTile.Components.Avatar)
local AvatarPile = require(UserTile.Components.AvatarPile)
local View = Foundation.View
local ControlState = Foundation.Enums.ControlState
local Enums = Foundation.Enums
local LayoutMode = require(script.Parent.Parent.Enums.LayoutMode)
local FFlagUserTileShowShimmerWhenLoading = require(UserTile.Flags.FFlagUserTileShowShimmerWhenLoading)
local FFlagEnableBlackbirdCheck = require(Parent.SharedFlags).FFlagEnableBlackbirdCheck
local FFlagUserTileShowBadges = require(Parent.SharedFlags).FFlagUserTileShowBadges
local FFlagSocialCarouselInGamePlayIcon = require(Parent.SharedFlags).FFlagSocialCarouselInGamePlayIcon
local FFlagUserTileTitleStackAddExtraInfo = require(Parent.SharedFlags).FFlagUserTileTitleStackAddExtraInfo
local FFlagTrustedFriendStarEnabled = require(Parent.SharedFlags).FFlagTrustedFriendStarEnabled
local FFlagUserListXSmallRow = require(Parent.SharedFlags).FFlagUserListXSmallRow
local FFlagProfilePlatformUniformIdentityBadgeSize = (require(Parent.SharedFlags)).FFlagProfilePlatformUniformIdentityBadgeSize

return function(a1)
    -- Line: 70
    -- upvalues: React (val), FFlagTrustedFriendStarEnabled (val), ControlState (val), View (val), LayoutMode (val)
    -- upvalues: Enums (val), FFlagSocialCarouselInGamePlayIcon (val), FFlagUserListXSmallRow (val), AvatarPile (val)
    -- upvalues: Avatar (val), FFlagUserTileShowShimmerWhenLoading (val), TitleStack (val)
    -- upvalues: FFlagUserTileShowBadges (val), FFlagProfilePlatformUniformIdentityBadgeSize (val)
    -- upvalues: FFlagEnableBlackbirdCheck (val), FFlagUserTileTitleStackAddExtraInfo (val)
    -- types: a1: table
    local v1, u5 = React.useState(false)
    local u8 = a1.onActivated ~= nil
    local v2 = FFlagTrustedFriendStarEnabled and a1.showInsignia == true
    local useCallback = React.useCallback
    local v3 = {a1.onActivated, a1.onStateChanged}
    local v4 = useCallback(
        function(a1_2) -- Line: 75; upvalues: u5 (val), u8 (val), ControlState (upval), a1 (val)
            local v1 = u8

            if v1 then
                v1 = true

                if a1_2 ~= ControlState.Hover then
                    v1 = a1_2 == ControlState.Pressed
                end
            end

            u5(v1)

            if a1.onStateChanged then
                a1.onStateChanged(a1_2)
            end
        end,
        v3
    )
    local createElement = React.createElement
    local v5 = {
        tag = {
            ["size-full"] = true,
            ["col align-x-center gap-small"] = a1.layoutMode == LayoutMode.compact,
            ["row align-y-center gap-medium"] = a1.layoutMode == LayoutMode.wide,
        },
    }
    v5.selection = {Selectable = a1.selectable}
    v5.onStateChanged = v4
    v5.onActivated = a1.onActivated
    v5.stateLayer = {affordance = Enums.StateLayerAffordance.None}
    v5.ref = if not FFlagSocialCarouselInGamePlayIcon then nil else a1.buttonRef
    local v6 = {}
    local createElement_2 = React.createElement
    local v7 = {tag = "size-full aspect-1-1", LayoutOrder = 1, Size = a1.avatarSize}
    v7.Visible = if not FFlagUserListXSmallRow then nil else if not a1.hideAvatar then nil else false
    v6.AvatarThumbnail = createElement_2(
        View,
        v7,
        {
            AvatarComponent = if not FFlagUserListXSmallRow then
                if not a1.facePileSecondUserId then
                    React.createElement(
                        Avatar,
                        {
                            layoutOrder = 1,
                            ZIndex = 2,
                            avatarThumbnailUrl = if not FFlagUserTileShowShimmerWhenLoading then nil else a1.avatarThumbnailUrl,
                            userId = a1.userId,
                            userPresenceType = a1.userPresenceType,
                            hover = v1,
                            backplateStyle = a1.backplateStyle,
                            includeProfileFrame = a1.includeProfileFrame,
                            overlayIcon = a1.overlayIcon,
                        }
                    )
                else
                    React.createElement(
                        AvatarPile,
                        {
                            layoutOrder = 1,
                            ZIndex = 2,
                            primaryUserId = a1.userId,
                            secondUserId = a1.facePileSecondUserId,
                            userPresenceType = a1.userPresenceType,
                            hover = v1,
                        }
                    )
            else
                if a1.hideAvatar then
                    nil
                else
                    if not a1.facePileSecondUserId then
                        React.createElement(
                            Avatar,
                            {
                                layoutOrder = 1,
                                ZIndex = 2,
                                avatarThumbnailUrl = if not FFlagUserTileShowShimmerWhenLoading then
                                    nil
                                else
                                    a1.avatarThumbnailUrl,
                                userId = a1.userId,
                                userPresenceType = a1.userPresenceType,
                                hover = v1,
                                backplateStyle = a1.backplateStyle,
                                includeProfileFrame = a1.includeProfileFrame,
                                overlayIcon = a1.overlayIcon,
                            }
                        )
                    else
                        React.createElement(
                            AvatarPile,
                            {
                                layoutOrder = 1,
                                ZIndex = 2,
                                primaryUserId = a1.userId,
                                secondUserId = a1.facePileSecondUserId,
                                userPresenceType = a1.userPresenceType,
                                hover = v1,
                            }
                        ),
        }
    )
    local createElement_5 = React.createElement
    v7 = {layoutOrder = 2, ZIndex = 1, title = a1.title}
    v7.isVerified = if FFlagUserTileShowBadges then
        a1.isVerified
    else
        if not v2 then nil else a1.isVerified
    v7.isPremium = if not FFlagUserTileShowBadges then nil else a1.isPremium
    v7.isRobloxAdmin = if FFlagUserTileShowBadges then
        a1.isRobloxAdmin
    else
        if not v2 then nil else a1.isRobloxAdmin
    v7.badgeSize = if FFlagProfilePlatformUniformIdentityBadgeSize then
        a1.badgeSize
    else
        if not v2 then nil else a1.badgeSize
    v7.subtitle = a1.subtitle
    v7.contextualInfo = a1.contextualInfo
    v7.contextualInfoIcon = a1.contextualInfoIcon
    v7.layoutMode = a1.layoutMode
    v7.titleStyle = a1.titleStyle
    v7.subtitleStyle = a1.subtitleStyle
    v7.contextualInfoStyle = a1.contextualInfoStyle
    v7.titleIcon = a1.titleIcon
    v7.onSubtitleClicked = a1.onSubtitleClicked
    v7.isTitleLoading = if not FFlagUserTileShowShimmerWhenLoading then nil else a1.isTitleLoading
    v7.isSubtitleLoading = if not FFlagUserTileShowShimmerWhenLoading then nil else a1.isSubtitleLoading
    v7.isContextualInfoLoading = if not FFlagUserTileShowShimmerWhenLoading then
        nil
    else
        a1.isContextualInfoLoading
    v7.customTextTruncation = a1.customTextTruncation
    v7.isTrustedConnection = a1.isTrustedConnection
    v7.trustedConnectionIndicatorEnabled = a1.trustedConnectionIndicatorEnabled
    v7.shouldShowUnfilteredChatIndicator = a1.shouldShowUnfilteredChatIndicator
    v7.isRobloxSubscriber = if not FFlagEnableBlackbirdCheck then nil else a1.isRobloxSubscriber
    v7.extraInfo = a1.extraInfo
    v7.isExtraInfoLoading = if not FFlagUserTileTitleStackAddExtraInfo then nil else a1.isExtraInfoLoading
    v7.extraInfoStyle = a1.extraInfoStyle
    v7.onExtraInfoClicked = a1.onExtraInfoClicked
    v7.showInsignia = if not FFlagTrustedFriendStarEnabled then nil else a1.showInsignia
    v7.showTrustedLabel = if not FFlagTrustedFriendStarEnabled then nil else a1.showTrustedLabel
    v7.onTitleStackActivated = if not FFlagTrustedFriendStarEnabled then nil else a1.onTitleStackActivated
    v6.TitleStack = createElement_5(TitleStack, v7)

    return createElement(View, v5, v6)
end