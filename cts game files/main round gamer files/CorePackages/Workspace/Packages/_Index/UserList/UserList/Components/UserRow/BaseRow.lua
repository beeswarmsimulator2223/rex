-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.UserList.UserList.Components.UserRow.BaseRow
-- Decompile time: 28.17 ms

local UserList = script:FindFirstAncestor("UserList")
local Parent = UserList.Parent
local React = require(Parent.React)
local UserTile = require(Parent.UserTile).UserTile
local Foundation = require(Parent.Foundation)

require(UserList.Common.Types)

local Enums = require(UserList.Common.Enums)
local Constants = require(UserList.Common.Constants)
local TextKeys = require(UserList.Common.TextKeys)
local getRowSizeSpec = require(script.Parent.getRowSizeSpec)
local useCtaWithAnalyticsActivated = require(UserList.Hooks.useCtaWithAnalyticsActivated)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local FFlagFriendsPageViewBtnEnabled = require(Parent.SharedFlags).FFlagFriendsPageViewBtnEnabled
local FFlagEnableBlackbirdCheck = require(Parent.SharedFlags).FFlagEnableBlackbirdCheck
local FFlagUserListCtaIntegrationEnabled = require(Parent.SharedFlags).FFlagUserListCtaIntegrationEnabled
local FFlagUserListSurfaceExtensions = require(Parent.SharedFlags).FFlagUserListSurfaceExtensions
local FFlagUserListClientRowProps = require(Parent.SharedFlags).FFlagUserListClientRowProps
local FFlagUserRowCtaAnalytics = require(Parent.SharedFlags).FFlagUserRowCtaAnalytics
local FFlagProfilePlatformSeededPymk = require(Parent.SharedFlags).FFlagProfilePlatformSeededPymk
local FFlagUserListXSmallRow = require(Parent.SharedFlags).FFlagUserListXSmallRow
local FFlagTrustedFriendStarEnabled = (require(Parent.SharedFlags)).FFlagTrustedFriendStarEnabled
local View = Foundation.View
local Button = Foundation.Button
local ButtonVariant = Foundation.Enums.ButtonVariant
local InputSize = Foundation.Enums.InputSize
local IconButton = Foundation.IconButton
local IconSize = Foundation.Enums.IconSize
local Skeleton = Foundation.Skeleton
local Radius = Foundation.Enums.Radius
local StatusIndicator = Foundation.StatusIndicator
local StatusIndicatorVariant = Foundation.Enums.StatusIndicatorVariant
local useTokens = Foundation.Hooks.useTokens
local FillBehavior = Foundation.Enums.FillBehavior
local IconName = Foundation.Enums.IconName
local u103 = {
    Accept = IconName.Check,
    Add = IconName.PersonPlus,
    Chat = IconName.SpeechBubbleAlignCenter,
    Join = IconName.PlaySmall,
    Dismiss = IconName.X,
    Pending = IconName.PersonPlus,
    View = IconName.CircleI,
    Invite = IconName.CircleI,
    Invited = IconName.CircleI,
}
local u113 = {
    SelectionBehaviorLeft = Enum.SelectionBehavior.Stop,
    SelectionBehaviorRight = Enum.SelectionBehavior.Stop,
    SelectionBehaviorUp = Enum.SelectionBehavior.Escape,
    SelectionBehaviorDown = Enum.SelectionBehavior.Escape,
}

local function getInsigniaTileProps(a1)
    -- Line: 128
    -- upvalues: FFlagTrustedFriendStarEnabled (val)
    -- types: a1: table
    if not FFlagTrustedFriendStarEnabled then
        return {}
    end

    return {
        showInsignia = a1.showInsignia,
        showTrustedLabel = if not a1.showInsignia then nil else false,
        isVerified = if not a1.showInsignia then nil else a1.isVerified,
    }
end

return React.memo(function(a1)
    -- Line: 142
    -- upvalues: useTokens (val), FFlagUserRowCtaAnalytics (val), useCtaWithAnalyticsActivated (val)
    -- upvalues: FFlagUserListSurfaceExtensions (val), Constants (val), FFlagUserListXSmallRow (val)
    -- upvalues: FFlagUserListClientRowProps (val), Enums (val), React (val), getRowSizeSpec (val), u103 (val)
    -- upvalues: useLocalization (val), TextKeys (val), FFlagFriendsPageViewBtnEnabled (val)
    -- upvalues: FFlagUserListCtaIntegrationEnabled (val), getInsigniaTileProps (val), View (val), UserTile (val)
    -- upvalues: Foundation (val), FFlagEnableBlackbirdCheck (val), FFlagProfilePlatformSeededPymk (val), u113 (val)
    -- upvalues: StatusIndicator (val), StatusIndicatorVariant (val), IconButton (val), IconSize (val)
    -- upvalues: ButtonVariant (val), Button (val), InputSize (val), FillBehavior (val), Skeleton (val), Radius (val)
    -- types: a1: table
    local v1, v2, v3
    local u2 = useTokens()
    local v4 = nil
    local v5 = nil

    if FFlagUserRowCtaAnalytics then
        v4 = useCtaWithAnalyticsActivated(a1.primaryCta, a1.analytics, a1.analyticsTargetId or a1.userId, a1.analyticsIndex, a1.isSelfProfileCta, a1.onCtaActivated)
        v5 = useCtaWithAnalyticsActivated(a1.secondaryCta, a1.analytics, a1.analyticsTargetId or a1.userId, a1.analyticsIndex, false, a1.onCtaActivated)
    end

    local v6 = FFlagUserListSurfaceExtensions and a1.disableRowActivation == true
    local v7 = false
    local v8 = false
    local USER_ROW_HEIGHT = Constants.USER_ROW_HEIGHT

    if not FFlagUserListXSmallRow and FFlagUserListClientRowProps then
        v3 = false

        if a1.layoutMode == Enums.RowLayoutMode.Wide then
            v3 = a1.rowSize == Enums.RowSize.Small
        end

        v7 = v3
        v3 = true

        if a1.isContextualInfoLoading ~= true then
            v3 = false

            if a1.contextualInfo ~= nil then
                v3 = a1.contextualInfo.text ~= nil
            end
        end

        v8 = v7 and v3

        if v7 then
            USER_ROW_HEIGHT = if not v3 then u2.Size.Size_1000 else u2.Size.Size_1400
        end
    end

    local v9 = nil

    if FFlagUserListXSmallRow then
        local u95 = true

        if a1.isContextualInfoLoading ~= true then
            u95 = false

            if a1.contextualInfo ~= nil then
                u95 = a1.contextualInfo.text ~= nil
            end
        end

        local useMemo = React.useMemo
        local v10 = {u2, a1.layoutMode, a1.rowSize, u95}
        v9 = if not (useMemo(
            function()
                -- Line: 183
                -- upvalues: getRowSizeSpec (upval), u2 (val), a1 (val), FFlagUserListClientRowProps (upval), u95 (val)
                return getRowSizeSpec(u2, a1.layoutMode, if not FFlagUserListClientRowProps then nil else a1.rowSize, u95)
            end,
            v10
        )).iconOnlyPrimaryCta
            or not a1.primaryCta then
            nil
        else
            a1.primaryCta.icon or u103[a1.primaryCta.type]
    end

    local v11 = {
        Accept = TextKeys.Accept,
        Add = TextKeys.Add,
        Chat = TextKeys.Chat,
        Join = TextKeys.Join,
        Pending = TextKeys.Pending,
    }
    v11[Enums.ButtonTypes.Invite] = TextKeys.Invite
    v11[Enums.ButtonTypes.Invited] = TextKeys.Invited
    local View_2 = Enums.ButtonTypes.View
    v11[View_2] = if FFlagFriendsPageViewBtnEnabled then
        TextKeys.View
    else
        if not FFlagUserListCtaIntegrationEnabled then nil else TextKeys.View
    local v12 = useLocalization(v11)
    v11 = getInsigniaTileProps(a1)
    local createElement = React.createElement
    local v13 = {LayoutOrder = a1.layoutOrder}
    local v14 = {["size-full-0 auto-y align-y-center"] = true}

    if FFlagUserListXSmallRow then
        v1 = (nil).rowPadding == "Standard"
    elseif not FFlagUserListClientRowProps then
        v1 = a1.layoutMode == Enums.RowLayoutMode.Wide
    else
        v1 = false

        if a1.layoutMode == Enums.RowLayoutMode.Wide then
            v1 = not v8
        end
    end

    v14["row gap-medium padding-top-medium padding-bottom-medium padding-right-xsmall flex-x-between"] = v1
    v14["row flex-x-between gap-medium padding-bottom-xsmall padding-right-xsmall padding-top-medium"] = if not FFlagUserListXSmallRow then
        if not FFlagUserListClientRowProps then nil else v8
    else
        v3.rowPadding == "TrimmedBottom"
    v14["col gap-small padding-medium bg-surface-100 radius-medium"] = a1.layoutMode
        == Enums.RowLayoutMode.Compact
    v13.tag = v14
    v14 = {}
    local createElement_2 = React.createElement
    local v15 = {
        LayoutOrder = 1,
        tag = {
            fill = a1.layoutMode == Enums.RowLayoutMode.Wide,
            ["size-full-0 auto-y"] = a1.layoutMode == Enums.RowLayoutMode.Compact,
        },
    }
    v15.Size = if not FFlagUserListXSmallRow then
        if not FFlagUserListClientRowProps then
            if a1.layoutMode ~= Enums.RowLayoutMode.Wide then
                nil
            else
                UDim2.new(0, 0, 0, Constants.USER_ROW_HEIGHT)
        else
            if a1.layoutMode ~= Enums.RowLayoutMode.Wide then
                nil
            else
                UDim2.new(0, 0, 0, USER_ROW_HEIGHT)
    else
        if not v3.tileHeight then nil else UDim2.fromOffset(0, v3.tileHeight)
    local v16 = {}
    local createElement_3 = React.createElement
    local v17 = {userId = a1.userId or "", avatarThumbnailUrl = a1.avatarThumbnailUrl}
    local userPresenceType = a1.userPresenceType or Foundation.Enums.UserPresence.None
    v17.userPresenceType = userPresenceType
    v17.title = a1.title
    v17.subtitle = a1.subtitle
    v17.layoutMode = a1.layoutMode
    v17.onActivated = if not v6 then a1.onActivated else nil
    v17.selectable = if not v6 then
        if a1.selectable == nil then true else a1.selectable
    else
        false
    v17.isTitleLoading = a1.isTitleLoading
    v17.isSubtitleLoading = a1.isSubtitleLoading
    local contextualInfo = a1.contextualInfo and a1.contextualInfo.text
    v17.contextualInfo = contextualInfo
    v17.isContextualInfoLoading = a1.isContextualInfoLoading
    v17.avatarSize = if not FFlagUserListXSmallRow then
        if not FFlagUserListClientRowProps then
            if a1.layoutMode ~= Enums.RowLayoutMode.Compact then
                nil
            else
                UDim2.new(0, u2.Size.Size_1400, 0, u2.Size.Size_1400)
        else
            if a1.layoutMode ~= Enums.RowLayoutMode.Compact then
                if not v7 then
                    nil
                else
                    UDim2.new(0, u2.Size.Size_1000, 0, u2.Size.Size_1000)
            else
                UDim2.new(0, u2.Size.Size_1400, 0, u2.Size.Size_1400)
    else
        v3.avatarSize
    v17.subtitleStyle = if not FFlagUserListXSmallRow then
        if not FFlagUserListClientRowProps then
            nil
        else
            if not v7 then nil else u2.Typography.BodySmall
    else
        if not v3.useSmallSubtitle then nil else u2.Typography.BodySmall
    v17.trustedConnectionIndicatorEnabled = a1.trustedConnectionIndicatorEnabled
    v17.isRobloxSubscriber = if not FFlagEnableBlackbirdCheck then nil else a1.isRobloxSubscriber
    v17.showInsignia = v11.showInsignia
    v17.showTrustedLabel = v11.showTrustedLabel
    v17.isVerified = v11.isVerified
    v17.customTextTruncation = if not FFlagProfilePlatformSeededPymk then nil else a1.textTruncation
    v17.hideAvatar = if not FFlagUserListXSmallRow then nil else v3.hideAvatar
    v16.UserTile = createElement_3(UserTile, v17)
    v14.UserTileContainer = createElement_2(View, v15, v16)
    local createElement_4 = React.createElement
    v15 = {
        LayoutOrder = 2,
        tag = {
            ["gap-xsmall"] = true,
            ["row align-y-center auto-xy"] = a1.layoutMode == Enums.RowLayoutMode.Wide,
            ["col size-full-0 auto-y align-x-center"] = a1.layoutMode == Enums.RowLayoutMode.Compact,
        },
    }
    v15.selectionGroup = if not v6 then
        nil
    else
        if a1.layoutMode ~= Enums.RowLayoutMode.Wide then nil else u113
    v16 = {
        StatusIndicatorContainer = if not a1.shouldShowNewIndicator then
            nil
        else
            React.createElement(
                View,
                {LayoutOrder = 1, tag = "auto-xy padding-right-small"},
                {
                    StatusIndicator = React.createElement(
                        StatusIndicator,
                        {variant = StatusIndicatorVariant.Emphasis}
                    ),
                }
            ),
    }

    if not a1.primaryCta or not a1.primaryCta.onActivated then
        v2 = if not FFlagUserListCtaIntegrationEnabled
            or not a1.ctaLoading or a1.layoutMode ~= Enums.RowLayoutMode.Wide then
            nil
        else
            React.createElement(
                Skeleton,
                {
                    LayoutOrder = 2,
                    Size = UDim2.fromOffset(if not FFlagUserListXSmallRow then a1.ctaLoading.minWidth or 0 else if not v3.iconOnlyPrimaryCta then a1.ctaLoading.minWidth or 0 else u2.Size.Size_800, u2.Size.Size_800),
                    radius = Radius.Medium,
                }
            )
    else
        local SoftEmphasis_2, SoftEmphasis_3, createElement_10, createElement_8, createElement_9, v18, v19

        if not FFlagUserListXSmallRow then
            if a1.layoutMode ~= Enums.RowLayoutMode.Wide then
                createElement_10 = React.createElement
                v17 = {
                    LayoutOrder = 2,
                    text = v12[a1.primaryCta.type],
                    size = InputSize.Small,
                }
                SoftEmphasis_3 = if FFlagFriendsPageViewBtnEnabled then
                    a1.primaryCta.variant or ButtonVariant.SoftEmphasis
                else
                    FFlagUserListCtaIntegrationEnabled and a1.primaryCta.variant
                        or ButtonVariant.SoftEmphasis
                v17.variant = SoftEmphasis_3
                v17.onActivated = if not FFlagUserRowCtaAnalytics then
                    a1.primaryCta.onActivated
                else
                    v4
                v17.isDisabled = a1.primaryCta.isDisabled
                v17.isLoading = a1.primaryCta.isLoading
                v17.width = if a1.layoutMode ~= Enums.RowLayoutMode.Compact then
                    nil
                else
                    UDim.new(1, 0)
                v2 = createElement_10(Button, v17)
            else
                createElement_8 = React.createElement
                v17 = {
                    LayoutOrder = 2,
                    tag = "auto-xy",
                    sizeConstraint = {
                        MinSize = if not a1.primaryCta.minWidth then
                            nil
                        else
                            Vector2.new(a1.primaryCta.minWidth, 0),
                        MaxSize = if not a1.primaryCta.maxWidth then
                            nil
                        else
                            Vector2.new(a1.primaryCta.maxWidth, (1 / 0)),
                    },
                }
                v18 = {}
                createElement_9 = React.createElement
                v19 = {text = v12[a1.primaryCta.type], size = InputSize.Small}
                SoftEmphasis_2 = if FFlagFriendsPageViewBtnEnabled then
                    a1.primaryCta.variant or ButtonVariant.SoftEmphasis
                else
                    FFlagUserListCtaIntegrationEnabled and a1.primaryCta.variant
                        or ButtonVariant.SoftEmphasis
                v19.variant = SoftEmphasis_2
                v19.onActivated = if not FFlagUserRowCtaAnalytics then
                    a1.primaryCta.onActivated
                else
                    v4
                v19.isDisabled = a1.primaryCta.isDisabled
                v19.isLoading = a1.primaryCta.isLoading
                v19.fillBehavior = FillBehavior.Fill
                v18.Button = createElement_9(Button, v19)
                v2 = createElement_8(View, v17, v18)
            end
        elseif v9 then
            local createElement_7 = React.createElement
            v17 = {LayoutOrder = 2, icon = v9, size = IconSize.Small}
            local SoftEmphasis = if FFlagFriendsPageViewBtnEnabled then
                a1.primaryCta.variant or ButtonVariant.SoftEmphasis
            else
                FFlagUserListCtaIntegrationEnabled and a1.primaryCta.variant
                    or ButtonVariant.SoftEmphasis
            v17.variant = SoftEmphasis
            v17.onActivated = if not FFlagUserRowCtaAnalytics then a1.primaryCta.onActivated else v4
            v17.isDisabled = a1.primaryCta.isDisabled
            v17.isLoading = a1.primaryCta.isLoading
            v2 = createElement_7(IconButton, v17)
        elseif a1.layoutMode ~= Enums.RowLayoutMode.Wide then
            createElement_10 = React.createElement
            v17 = {
                LayoutOrder = 2,
                text = v12[a1.primaryCta.type],
                size = InputSize.Small,
            }
            SoftEmphasis_3 = if FFlagFriendsPageViewBtnEnabled then
                a1.primaryCta.variant or ButtonVariant.SoftEmphasis
            else
                FFlagUserListCtaIntegrationEnabled and a1.primaryCta.variant
                    or ButtonVariant.SoftEmphasis
            v17.variant = SoftEmphasis_3
            v17.onActivated = if not FFlagUserRowCtaAnalytics then a1.primaryCta.onActivated else v4
            v17.isDisabled = a1.primaryCta.isDisabled
            v17.isLoading = a1.primaryCta.isLoading
            v17.width = if a1.layoutMode ~= Enums.RowLayoutMode.Compact then
                nil
            else
                UDim.new(1, 0)
            v2 = createElement_10(Button, v17)
        else
            createElement_8 = React.createElement
            v17 = {
                LayoutOrder = 2,
                tag = "auto-xy",
                sizeConstraint = {
                    MinSize = if not a1.primaryCta.minWidth then
                        nil
                    else
                        Vector2.new(a1.primaryCta.minWidth, 0),
                    MaxSize = if not a1.primaryCta.maxWidth then
                        nil
                    else
                        Vector2.new(a1.primaryCta.maxWidth, (1 / 0)),
                },
            }
            v18 = {}
            createElement_9 = React.createElement
            v19 = {text = v12[a1.primaryCta.type], size = InputSize.Small}
            SoftEmphasis_2 = if FFlagFriendsPageViewBtnEnabled then
                a1.primaryCta.variant or ButtonVariant.SoftEmphasis
            else
                FFlagUserListCtaIntegrationEnabled and a1.primaryCta.variant
                    or ButtonVariant.SoftEmphasis
            v19.variant = SoftEmphasis_2
            v19.onActivated = if not FFlagUserRowCtaAnalytics then a1.primaryCta.onActivated else v4
            v19.isDisabled = a1.primaryCta.isDisabled
            v19.isLoading = a1.primaryCta.isLoading
            v19.fillBehavior = FillBehavior.Fill
            v18.Button = createElement_9(Button, v19)
            v2 = createElement_8(View, v17, v18)
        end
    end

    v16.PrimaryActionCta = v2
    v16.SecondaryActionCta = if a1.layoutMode ~= Enums.RowLayoutMode.Wide
        or not a1.secondaryCta
            or not a1.secondaryCta.icon or not a1.secondaryCta.onActivated then
        nil
    else
        React.createElement(
            IconButton,
            {
                LayoutOrder = 3,
                icon = a1.secondaryCta.icon,
                size = IconSize.Small,
                variant = ButtonVariant.Utility,
                onActivated = if not FFlagUserRowCtaAnalytics then a1.secondaryCta.onActivated else v5,
                isDisabled = a1.secondaryCta.isDisabled,
                isLoading = a1.secondaryCta.isLoading,
            }
        )
    v16.TrailingContentWrapper = if a1.layoutMode ~= Enums.RowLayoutMode.Wide
        or not a1.trailingContent then
        nil
    else
        React.createElement(
            View,
            {tag = "auto-xy", LayoutOrder = 4},
            {Content = a1.trailingContent}
        )
    v14.TrailingSection = createElement_4(View, v15, v16)

    return createElement(View, v13, v14)
end)