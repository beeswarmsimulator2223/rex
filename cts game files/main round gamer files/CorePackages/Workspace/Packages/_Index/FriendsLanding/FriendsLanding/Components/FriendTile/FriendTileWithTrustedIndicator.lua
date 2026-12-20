-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FriendsLanding.FriendsLanding.Components.FriendTile.FriendTileWithTrustedIndicator
-- Decompile time: 8.26 ms

local FriendsLanding = script:FindFirstAncestor("FriendsLanding")
local Parent = FriendsLanding.Parent
local dependencies = require(FriendsLanding.dependencies)
local React = dependencies.React
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local llama = (require(Parent.LuaSocialLibrariesDeps)).llama
local VerifiedBadges = require(Parent.VerifiedBadges)
local UIBlox = dependencies.UIBlox
local useStyle = UIBlox.Core.Style.useStyle
local PlayerTile = UIBlox.App.Tile.PlayerTile
local OpenTypeSupport = UIBlox.Utility.OpenTypeSupport
local PlayerContext = UIBlox.App.Indicator.PlayerContext
local PresenceType = dependencies.RoduxPresence.Enums.PresenceType
local Foundation = require(Parent.Foundation)
local useTokens = Foundation.Hooks.useTokens
local View = Foundation.View
local Text = Foundation.Text
local Skeleton = Foundation.Skeleton
local Enums = Foundation.Enums
local StateLayerAffordance = Enums.StateLayerAffordance
local GetFFlagLuaAppEnableOpenTypeSupport = require(Parent.SharedFlags).GetFFlagLuaAppEnableOpenTypeSupport
local FFlagEnableBlackbirdCheck = (require(Parent.SharedFlags)).FFlagEnableBlackbirdCheck
local u55 = {index = 1, trustedConnection = false, isVerified = false}

return function(a1)
    -- Line: 88
    -- upvalues: llama (val), u55 (val), useStyle (val), useTokens (val), useLocalization (val), React (val), View (val)
    -- upvalues: StateLayerAffordance (val), PlayerTile (val), GetFFlagLuaAppEnableOpenTypeSupport (val)
    -- upvalues: OpenTypeSupport (val), Skeleton (val), Text (val), VerifiedBadges (val)
    -- upvalues: FFlagEnableBlackbirdCheck (val), Foundation (val), Enums (val), PlayerContext (val)
    -- types: a1: table
    local v1 = llama.Dictionary.join(
        u55,
        a1 or {}
    )
    local v2 = useStyle()
    local v3 = useTokens()
    local v4 = useLocalization({trustedText = "Feature.Friends.TrustedConnection.Label.Trusted"})
    local icon = nil
    local iconColor = nil
    local iconTransparency = nil
    local TextDefault = v2.Theme.TextDefault

    if v1.relevancyInfo then
        iconColor = v1.relevancyInfo.iconColor
        icon = v1.relevancyInfo.icon
        iconTransparency = v1.relevancyInfo.iconTransparency
    end

    local createElement = React.createElement
    local v5 = {tag = "col auto-xy size-0-0 gap-small", onActivated = v1.openPlayerProfile}
    v5.stateLayer = {affordance = StateLayerAffordance.None}
    local v6 = {
        PlayerTile = React.createElement(
            View,
            {tag = "size-full-full aspect-1-1 bg-surface-100 clip", LayoutOrder = 1},
            {
                React.createElement(
                    PlayerTile,
                    {
                        title = "",
                        subtitle = "",
                        Selectable = false,
                        tileSize = UDim2.fromScale(1, 1),
                        thumbnail = v1.user.thumbnail,
                        onActivated = v1.openPlayerProfile,
                        forwardedRef = v1.playerTileRef,
                        buttons = v1.buttons,
                        openTypeFeatures = if not GetFFlagLuaAppEnableOpenTypeSupport() then
                            nil
                        else
                            OpenTypeSupport:getUserNameStylisticAlternative(),
                    }
                ),
            }
        ),
    }
    local createElement_4 = React.createElement
    local v7 = {}
    local createElement_5 = React.createElement
    local v8 = {
        LoadingSkeleton = if v1.title then
            nil
        else
            React.createElement(
                Skeleton,
                {Size = UDim2.new(1, 0, 0, v3.Typography.TitleLarge.FontSize)}
            ),
    }
    local title = v1.title

    if title then
        local createElement_7 = React.createElement
        local v9 = {
            TitleText = React.createElement(
                Text,
                {
                    tag = "text-truncate-end text-align-x-left auto-xy shrink content-default",
                    LayoutOrder = 1,
                    RichText = true,
                    fontStyle = v3.Typography.TitleLarge,
                    Text = v1.title,
                }
            ),
        }
        local isVerified = v1.isVerified
            and React.createElement(
                Text,
                {
                    tag = "auto-xy content-default",
                    LayoutOrder = 2,
                    RichText = true,
                    fontStyle = v3.Typography.TitleLarge,
                    Text = VerifiedBadges.emoji.verified,
                }
            )
        v9.VerifiedBadge = isVerified
        v9.SubscriptionBadge = if not FFlagEnableBlackbirdCheck or v1.isRobloxSubscriber ~= true then
            nil
        else
            React.createElement(
                Foundation.Icon,
                {
                    LayoutOrder = 3,
                    name = Enums.IconName.RobloxPlus,
                    size = Enums.IconSize.Small,
                    style = v3.Color.Content.Emphasis,
                }
            )
        title = createElement_7(
            View,
            {tag = "row auto-y size-full-0 align-y-center ", LayoutOrder = 1},
            v9
        )
    end

    v8.Title = title
    v7.Title = createElement_5(
        View,
        {tag = "auto-y size-full-0"},
        v8
    )
    local createElement_11 = React.createElement
    v8 = {
        LoadingSkeleton = if not v1.subtitle then
            React.createElement(
                Skeleton,
                {
                    Size = UDim2.new(0.4, 0, 0, v3.Typography.BodySmall.FontSize),
                }
            )
        else
            if v1.subtitle ~= "@" then
                nil
            else
                React.createElement(
                    Skeleton,
                    {
                        Size = UDim2.new(0.4, 0, 0, v3.Typography.BodySmall.FontSize),
                    }
                ),
    }
    local subtitle = v1.subtitle

    if subtitle then
        subtitle = false

        if v1.subtitle ~= "@" then
            subtitle = React.createElement(
                Text,
                {
                    tag = "text-truncate-end auto-xy text-align-x-left shrink content-default",
                    LayoutOrder = 1,
                    RichText = true,
                    fontStyle = v3.Typography.BodySmall,
                    Text = v1.subtitle,
                }
            )
        end
    end

    v8.SubtitleText = subtitle
    local isTrustedConnection = v1.isTrustedConnection

    if isTrustedConnection then
        isTrustedConnection = v1.subtitle

        if isTrustedConnection then
            isTrustedConnection = false

            if v1.subtitle ~= "@" then
                isTrustedConnection = React.createElement(
                    Text,
                    {
                        tag = "content-default auto-xy text-align-x-left",
                        LayoutOrder = 2,
                        fontStyle = v3.Typography.BodySmall,
                        Text = " • " .. v4.trustedText,
                    }
                )
            end
        end
    end

    v8.TCTextLabel = isTrustedConnection
    v7.Subtitle = createElement_11(
        View,
        {tag = "row auto-y size-full-0", LayoutOrder = 2},
        v8
    )
    local createElement_15 = React.createElement
    v8 = {}
    local relevancyInfo = v1.relevancyInfo
        and v1.relevancyInfo.text
            and React.createElement(
                PlayerContext,
                {
                    layoutOrder = 2,
                    Selectable = false,
                    fontStyle = v2.Font.CaptionBody,
                    icon = icon,
                    iconColor = iconColor,
                    iconSize = UDim2.fromOffset(12, 12),
                    iconTransparency = iconTransparency,
                    text = if not v1.relevancyInfo then nil else v1.relevancyInfo.text,
                    textColorStyle = TextDefault,
                    onActivated = v1.openPlayerProfile,
                }
            )
    v8.ContextualPresence = relevancyInfo
    v7.RelevancyContainer = createElement_15(
        View,
        {tag = "size-full-0 row auto-y gap-xsmall align-x-left align-y-center", LayoutOrder = 3},
        v8
    )
    v6.TextColumn = createElement_4(
        View,
        {tag = "col size-full-0 auto-y gap-xxsmall", LayoutOrder = 2},
        v7
    )

    return createElement(View, v5, v6)
end