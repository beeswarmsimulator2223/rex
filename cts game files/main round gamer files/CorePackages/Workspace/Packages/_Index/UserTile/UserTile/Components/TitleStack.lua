-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.UserTile.UserTile.Components.TitleStack
-- Decompile time: 124.81 ms

local UserTile = script:FindFirstAncestor("UserTile")
local Parent = UserTile.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local useTokens = Foundation.Hooks.useTokens
local llama = (require(Parent.LuaSocialLibrariesDeps)).llama
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local VerifiedBadge = require(Parent.VerifiedBadges.VerifiedBadge)
local Constants = require(UserTile.Constants)
local LayoutMode = require(script.Parent.Parent.Enums.LayoutMode)
local TextKeys = require(UserTile.TextKeys)
local View = Foundation.View
local Text = Foundation.Text
local Image = Foundation.Image
local Icon = Foundation.Icon
local Skeleton = Foundation.Skeleton
local Enums = Foundation.Enums
local StateLayerAffordance = Enums.StateLayerAffordance
local Radius = Enums.Radius
local IconSize = Enums.IconSize
local IdentityIndicatorSize = Enums.IdentityIndicatorSize
local FFlagProfilePlatformNewProfileHeader = require(Parent.SharedFlags).FFlagProfilePlatformNewProfileHeader
local FFlagUserTileShowShimmerWhenLoading = require(UserTile.Flags.FFlagUserTileShowShimmerWhenLoading)
local FFlagUserTileShowBadges = require(Parent.SharedFlags).FFlagUserTileShowBadges
local FFlagEnableBlackbirdCheck = require(Parent.SharedFlags).FFlagEnableBlackbirdCheck
local FFlagHidePremiumIconography = require(Parent.SharedFlags).FFlagHidePremiumIconography
local FFlagUserTileTitleStackAddExtraInfo = require(Parent.SharedFlags).FFlagUserTileTitleStackAddExtraInfo
local FFlagSocialCarouselInGameTitleMarquee = require(Parent.SharedFlags).FFlagSocialCarouselInGameTitleMarquee
local FFlagProfilePlatformUniformIdentityBadgeSize = require(Parent.SharedFlags).FFlagProfilePlatformUniformIdentityBadgeSize
local FFlagTrustedFriendStarEnabled = (require(Parent.SharedFlags)).FFlagTrustedFriendStarEnabled
local u86 = {layoutOrder = 2}

return function(a1)
    -- Line: 76
    -- upvalues: llama (val), u86 (val), useTokens (val), LayoutMode (val), React (val), Image (val)
    -- upvalues: FFlagSocialCarouselInGameTitleMarquee (val), FFlagUserTileTitleStackAddExtraInfo (val)
    -- upvalues: FFlagUserTileShowShimmerWhenLoading (val), Constants (val), FFlagEnableBlackbirdCheck (val)
    -- upvalues: FFlagHidePremiumIconography (val), useLocalization (val), TextKeys (val)
    -- upvalues: FFlagTrustedFriendStarEnabled (val), IconSize (val), IdentityIndicatorSize (val), View (val)
    -- upvalues: Skeleton (val), Radius (val), FFlagProfilePlatformNewProfileHeader (val), Text (val)
    -- upvalues: FFlagUserTileShowBadges (val), VerifiedBadge (val), FFlagProfilePlatformUniformIdentityBadgeSize (val)
    -- upvalues: Foundation (val), StateLayerAffordance (val), Icon (val)
    -- types: a1: table
    local CONTEXTUAL_INFO_SHIMMER_WIDTH_SCALE_COMPACT, EXTRA_INFO_SHIMMER_WIDTH_SCALE_COMPACT, Icon_2, Icon_3, Icon_4,
        SUBTITLE_SHIMMER_WIDTH_SCALE_COMPACT, Small, TITLE_SHIMMER_WIDTH_SCALE_COMPACT, badgeSize, badgeSize_2,
        badgeSize_3, badgeSize_4, contextualInfoStyle, contextualInfoStyle_2, contextualInfoStyle_3, createElement_10,
        createElement_11, createElement_13, createElement_16, createElement_17, createElement_18, createElement_19,
        createElement_22, createElement_24, createElement_25, createElement_28, createElement_4, createElement_5,
        createElement_6, createElement_7, createElement_8, createElement_9, customTextTruncation, extraInfoStyle,
        extraInfoStyle_2, isPremium, isRobloxAdmin, isVerified, join, onSubtitleClicked, onTitleStackActivated,
        subtitleStyle, subtitleStyle_2, subtitleStyle_3, subtitleStyle_4, subtitle_2, subtitle_4, title, titleStyle,
        titleStyle_2, titleStyle_3, trustedConnectionIndicatorEnabled, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11,
        v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33,
        v34, v35, v36
    local dispatch = 0

    while true do
        if dispatch < 136 then
            if dispatch < 68 then
                if dispatch < 34 then
                    if dispatch < 17 then
                        if dispatch < 8 then
                            if dispatch < 4 then
                                if dispatch < 2 then
                                    if dispatch < 1 then
                                        join = llama.Dictionary.join
                                        v8 = u86
                                        v16 = a1
                                        dispatch = if v16 then 2 else 1
                                    else
                                        v16 = {}
                                        dispatch = 2
                                    end
                                elseif dispatch < 3 then
                                    v1 = join(v8, v16)
                                    v2 = useTokens()
                                    dispatch = if v1.layoutMode ~= LayoutMode.compact then 4 else 3
                                else
                                    v8 = "align-x-center"
                                    dispatch = 5
                                end
                            elseif dispatch < 6 then
                                if dispatch < 5 then
                                    v8 = "align-x-left"
                                    dispatch = 5
                                else
                                    dispatch = if not v1.titleIcon then 7 else 6
                                end
                            else
                                v16 = if dispatch < 7 then
                                    React.createElement(
                                        Image,
                                        {
                                            tag = "size-300-300 radius-circle",
                                            LayoutOrder = 1,
                                            Image = v1.titleIcon,
                                        }
                                    )
                                else
                                    nil
                                dispatch = 8
                            end
                        elseif dispatch < 12 then
                            if dispatch < 10 then
                                if dispatch < 9 then
                                    dispatch = if typeof(v1.subtitle) ~= "string" then 10 else 9
                                else
                                    subtitle_2 = v1.subtitle
                                    dispatch = 11
                                end
                            elseif dispatch < 11 then
                                subtitle_2 = nil
                                dispatch = 11
                            else
                                dispatch = if not FFlagSocialCarouselInGameTitleMarquee then 14 else 12
                            end
                        elseif dispatch < 14 then
                            if dispatch < 13 then
                                dispatch = if typeof(v1.subtitle) ~= "table" then 14 else 13
                            else
                                subtitle_4 = v1.subtitle
                                dispatch = 15
                            end
                        elseif dispatch < 15 then
                            subtitle_4 = nil
                            dispatch = 15
                        else
                            dispatch = if dispatch < 16 then
                                if not v1.contextualInfo then 18 else 16
                            else
                                if subtitle_2 then 18 else 17
                        end
                    elseif dispatch < 25 then
                        if dispatch < 21 then
                            if dispatch < 19 then
                                if dispatch < 18 then
                                    v33 = false
                                    dispatch = 22
                                else
                                    v33 = true
                                    dispatch = if v1.layoutMode == LayoutMode.compact then 22 else 19
                                end
                            elseif dispatch < 20 then
                                dispatch = if subtitle_2 ~= nil then 21 else 20
                            else
                                v33 = false
                                dispatch = 22
                            end
                        elseif dispatch < 23 then
                            if dispatch < 22 then
                                v33 = true
                                dispatch = 22
                            else
                                titleStyle = v1.titleStyle
                                dispatch = if titleStyle then 24 else 23
                            end
                        elseif dispatch < 24 then
                            titleStyle = v2.Typography.TitleMedium
                            dispatch = 24
                        else
                            v34 = titleStyle.FontSize - v2.Padding.XSmall * 2
                            subtitleStyle = v1.subtitleStyle
                            dispatch = if subtitleStyle then 26 else 25
                        end
                    elseif dispatch < 29 then
                        if dispatch < 27 then
                            if dispatch < 26 then
                                subtitleStyle = v2.Typography.BodyMedium
                                dispatch = 26
                            else
                                v35 = subtitleStyle.FontSize - v2.Padding.XSmall * 2
                                contextualInfoStyle = v1.contextualInfoStyle
                                dispatch = if contextualInfoStyle then 28 else 27
                            end
                        elseif dispatch < 28 then
                            contextualInfoStyle = v2.Typography.BodySmall
                            dispatch = 28
                        else
                            v36 = contextualInfoStyle.FontSize - v2.Padding.XSmall * 2
                            dispatch = if not FFlagUserTileTitleStackAddExtraInfo then 32 else 29
                        end
                    elseif dispatch < 31 then
                        if dispatch < 30 then
                            extraInfoStyle = v1.extraInfoStyle
                            dispatch = if extraInfoStyle then 31 else 30
                        else
                            extraInfoStyle = v2.Typography.BodySmall
                            dispatch = 31
                        end
                    elseif dispatch < 32 then
                        v3 = extraInfoStyle.FontSize - v2.Padding.XSmall * 2
                        dispatch = 33
                    elseif dispatch < 33 then
                        v3 = 0
                        dispatch = 33
                    else
                        dispatch = if not FFlagUserTileShowShimmerWhenLoading then 38 else 34
                    end
                elseif dispatch < 51 then
                    if dispatch < 42 then
                        if dispatch < 38 then
                            if dispatch < 36 then
                                if dispatch < 35 then
                                    dispatch = if v1.layoutMode == LayoutMode.compact then 36 else 35
                                else
                                    v4 = false
                                    dispatch = 37
                                end
                            elseif dispatch < 37 then
                                v4 = true
                                dispatch = 37
                            else
                                dispatch = 39
                            end
                        elseif dispatch < 40 then
                            if dispatch < 39 then
                                v4 = nil
                                dispatch = 39
                            else
                                TITLE_SHIMMER_WIDTH_SCALE_COMPACT = nil
                                SUBTITLE_SHIMMER_WIDTH_SCALE_COMPACT = nil
                                CONTEXTUAL_INFO_SHIMMER_WIDTH_SCALE_COMPACT = nil
                                EXTRA_INFO_SHIMMER_WIDTH_SCALE_COMPACT = nil
                                dispatch = if not FFlagUserTileShowShimmerWhenLoading then 43 else 40
                            end
                        elseif dispatch < 41 then
                            dispatch = if not v4 then 42 else 41
                        else
                            TITLE_SHIMMER_WIDTH_SCALE_COMPACT = Constants.TITLE_SHIMMER_WIDTH_SCALE_COMPACT
                            SUBTITLE_SHIMMER_WIDTH_SCALE_COMPACT = Constants.SUBTITLE_SHIMMER_WIDTH_SCALE_COMPACT
                            CONTEXTUAL_INFO_SHIMMER_WIDTH_SCALE_COMPACT = Constants.CONTEXTUAL_INFO_SHIMMER_WIDTH_SCALE_COMPACT
                            EXTRA_INFO_SHIMMER_WIDTH_SCALE_COMPACT = Constants.EXTRA_INFO_SHIMMER_WIDTH_SCALE_COMPACT
                            dispatch = 43
                        end
                    elseif dispatch < 46 then
                        if dispatch < 44 then
                            if dispatch < 43 then
                                TITLE_SHIMMER_WIDTH_SCALE_COMPACT = Constants.TITLE_SHIMMER_WIDTH_SCALE_WIDE
                                SUBTITLE_SHIMMER_WIDTH_SCALE_COMPACT = Constants.SUBTITLE_SHIMMER_WIDTH_SCALE_WIDE
                                CONTEXTUAL_INFO_SHIMMER_WIDTH_SCALE_COMPACT = Constants.CONTEXTUAL_INFO_SHIMMER_WIDTH_SCALE_WIDE
                                EXTRA_INFO_SHIMMER_WIDTH_SCALE_COMPACT = Constants.EXTRA_INFO_SHIMMER_WIDTH_SCALE_WIDE
                                dispatch = 43
                            else
                                dispatch = if not FFlagUserTileShowShimmerWhenLoading then 46 else 44
                            end
                        elseif dispatch < 45 then
                            dispatch = if v1.layoutMode ~= LayoutMode.compact then 46 else 45
                        else
                            v5 = "align-x-center"
                            dispatch = 47
                        end
                    elseif dispatch < 48 then
                        if dispatch < 47 then
                            v5 = "align-x-left"
                            dispatch = 47
                        else
                            dispatch = if v1.layoutMode ~= LayoutMode.compact then 49 else 48
                        end
                    elseif dispatch < 49 then
                        v6 = "size-full-0"
                        dispatch = 50
                    elseif dispatch < 50 then
                        v6 = "grow"
                        dispatch = 50
                    else
                        customTextTruncation = v1.customTextTruncation
                        dispatch = if customTextTruncation then 52 else 51
                    end
                elseif dispatch < 59 then
                    if dispatch < 55 then
                        if dispatch < 53 then
                            if dispatch < 52 then
                                customTextTruncation = Enum.TextTruncate.AtEnd
                                dispatch = 52
                            else
                                dispatch = if not FFlagEnableBlackbirdCheck then 57 else 53
                            end
                        elseif dispatch < 54 then
                            dispatch = if v1.isRobloxSubscriber == true then 55 else 54
                        else
                            v7 = false
                            dispatch = 56
                        end
                    elseif dispatch < 57 then
                        if dispatch < 56 then
                            v7 = true
                            dispatch = 56
                        else
                            dispatch = 58
                        end
                    elseif dispatch < 58 then
                        v7 = nil
                        dispatch = 58
                    else
                        dispatch = if not FFlagHidePremiumIconography then 60 else 59
                    end
                elseif dispatch < 63 then
                    if dispatch < 61 then
                        if dispatch < 60 then
                            isPremium = false
                            dispatch = 62
                        else
                            isPremium = v1.isPremium
                            dispatch = if not isPremium then 62 else 61
                        end
                    elseif dispatch < 62 then
                        isPremium = not v7
                        dispatch = 62
                    else
                        v9 = useLocalization({
                            trustedLabel = TextKeys.trustedLabel,
                            unfilteredChatLabel = TextKeys.unfilteredChatLabel,
                        })
                        dispatch = if v1.shouldShowUnfilteredChatIndicator == true then 64 else 63
                    end
                elseif dispatch < 65 then
                    v10 = not (dispatch < 64)
                    dispatch = 65
                elseif dispatch < 66 then
                    trustedConnectionIndicatorEnabled = v1.trustedConnectionIndicatorEnabled
                    dispatch = if not trustedConnectionIndicatorEnabled then 67 else 66
                elseif dispatch < 67 then
                    trustedConnectionIndicatorEnabled = v1.isTrustedConnection
                    dispatch = 67
                else
                    dispatch = if trustedConnectionIndicatorEnabled == true then 69 else 68
                end
            elseif dispatch < 102 then
                if dispatch < 85 then
                    if dispatch < 76 then
                        if dispatch < 72 then
                            if dispatch < 70 then
                                v11 = not (dispatch < 69)
                                dispatch = 70
                            elseif dispatch < 71 then
                                v12 = FFlagTrustedFriendStarEnabled
                                dispatch = if not v12 then 74 else 71
                            else
                                dispatch = if v1.showInsignia == true then 73 else 72
                            end
                        elseif dispatch < 74 then
                            v12 = not (dispatch < 73)
                            dispatch = 74
                        elseif dispatch < 75 then
                            v13 = not FFlagTrustedFriendStarEnabled
                            dispatch = if v13 then 78 else 75
                        else
                            dispatch = if v1.showTrustedLabel ~= false then 77 else 76
                        end
                    elseif dispatch < 80 then
                        if dispatch < 78 then
                            v13 = not (dispatch < 77)
                            dispatch = 78
                        elseif dispatch < 79 then
                            v14 = v11 and v13
                            dispatch = if v12 then 80 else 79
                        else
                            Small = nil
                            dispatch = 86
                        end
                    elseif dispatch < 82 then
                        if dispatch < 81 then
                            dispatch = if v1.badgeSize ~= IconSize.XSmall then 82 else 81
                        else
                            Small = IdentityIndicatorSize.Small
                            dispatch = 86
                        end
                    elseif dispatch < 83 then
                        dispatch = if v1.badgeSize == nil then 84 else 83
                    elseif dispatch < 84 then
                        dispatch = if v1.badgeSize ~= IconSize.Small then 85 else 84
                    else
                        Small = IdentityIndicatorSize.Medium
                        dispatch = 86
                    end
                elseif dispatch < 93 then
                    if dispatch < 89 then
                        if dispatch < 87 then
                            if dispatch < 86 then
                                Small = IdentityIndicatorSize.Large
                                dispatch = 86
                            else
                                v15 = false
                                dispatch = if subtitle_2 == nil then 90 else 87
                            end
                        elseif dispatch < 88 then
                            dispatch = if subtitle_2 ~= "" then 89 else 88
                        else
                            v15 = false
                            dispatch = 90
                        end
                    elseif dispatch < 91 then
                        if dispatch < 90 then
                            v15 = true
                            dispatch = 90
                        else
                            dispatch = if not FFlagTrustedFriendStarEnabled then 92 else 91
                        end
                    else
                        onTitleStackActivated = if dispatch < 92 then v1.onTitleStackActivated else nil
                        dispatch = 93
                    end
                elseif dispatch < 97 then
                    if dispatch < 95 then
                        dispatch = if dispatch < 94 then
                            if not FFlagTrustedFriendStarEnabled then 96 else 94
                        else
                            if not onTitleStackActivated then 96 else 95
                    else
                        onSubtitleClicked = if dispatch < 96 then nil else v1.onSubtitleClicked
                        dispatch = 97
                    end
                elseif dispatch < 99 then
                    if dispatch < 98 then
                        v17 = {}
                        dispatch = if not FFlagUserTileShowShimmerWhenLoading then 100 else 98
                    else
                        dispatch = if not v1.isTitleLoading then 100 else 99
                    end
                elseif dispatch < 100 then
                    v18 = React.createElement(
                        View,
                        {LayoutOrder = 1, tag = ("size-full-0 auto-y padding-xsmall %*"):format(v5)},
                        {
                            TitleSkeleton = React.createElement(
                                Skeleton,
                                {
                                    Size = UDim2.new(TITLE_SHIMMER_WIDTH_SCALE_COMPACT, 0, 0, v34),
                                    radius = Radius.Small,
                                }
                            ),
                        }
                    )
                    dispatch = 168
                elseif dispatch < 101 then
                    createElement_4 = React.createElement
                    v19 = View
                    v20 = {
                        LayoutOrder = 1,
                        tag = ("size-full-0 row auto-y gap-xxsmall align-y-center %*"):format(v8),
                    }
                    v21 = {TitleIcon = v16}
                    dispatch = if not FFlagProfilePlatformNewProfileHeader then 156 else 101
                else
                    title = v1.title
                    dispatch = if not title then 167 else 102
                end
            elseif dispatch < 119 then
                if dispatch < 110 then
                    if dispatch < 106 then
                        if dispatch < 104 then
                            if dispatch < 103 then
                                createElement_5 = React.createElement
                                v23 = View
                                v24 = {LayoutOrder = 2}
                                v25 = {
                                    ["row align-y-center content-emphasis"] = true,
                                    ["gap-xsmall"] = not v12,
                                }
                                dispatch = if v1.layoutMode == LayoutMode.compact then 104 else 103
                            else
                                v26 = false
                                dispatch = 105
                            end
                        elseif dispatch < 105 then
                            v26 = true
                            dispatch = 105
                        else
                            v25["auto-xy text-align-x-center"] = v26
                            dispatch = if v1.layoutMode == LayoutMode.wide then 107 else 106
                        end
                    elseif dispatch < 108 then
                        v26 = not (dispatch < 107)
                        dispatch = 108
                    elseif dispatch < 109 then
                        v25["auto-y size-full-0 text-align-x-left"] = v26
                        v24.tag = v25
                        v25 = {}
                        createElement_6 = React.createElement
                        v27 = Text
                        v28 = {LayoutOrder = 1, RichText = true, testId = "--title-stack-title"}
                        v29 = {["shrink content-default auto-xy"] = true}
                        dispatch = if v1.layoutMode == LayoutMode.wide then 110 else 109
                    else
                        v30 = false
                        dispatch = 111
                    end
                elseif dispatch < 114 then
                    if dispatch < 112 then
                        if dispatch < 111 then
                            v30 = true
                            dispatch = 111
                        else
                            v29["text-align-x-left"] = v30
                            dispatch = if v1.layoutMode == LayoutMode.compact then 113 else 112
                        end
                    else
                        v30 = not (dispatch < 113)
                        dispatch = 114
                    end
                elseif dispatch < 116 then
                    if dispatch < 115 then
                        v29["text-align-x-center"] = v30
                        v28.tag = v29
                        titleStyle_2 = v1.titleStyle
                        dispatch = if titleStyle_2 then 116 else 115
                    else
                        titleStyle_2 = v2.Typography.TitleMedium
                        dispatch = 116
                    end
                elseif dispatch < 117 then
                    v28.fontStyle = titleStyle_2
                    v28.Text = v1.title
                    v28.TextTruncate = customTextTruncation
                    v25.Title = createElement_6(v27, v28)
                    dispatch = if not FFlagUserTileShowBadges then 151 else 117
                elseif dispatch < 118 then
                    dispatch = if v12 then 151 else 118
                else
                    createElement_7 = React.createElement
                    v27 = View
                    v28 = {tag = "row align-y-center auto-xy content-default gap-xxsmall"}
                    dispatch = if v1.layoutMode == LayoutMode.wide then 120 else 119
                end
            elseif dispatch < 127 then
                if dispatch < 123 then
                    if dispatch < 121 then
                        v29 = not (dispatch < 120)
                        dispatch = 121
                    elseif dispatch < 122 then
                        v28["text-align-x-left"] = v29
                        dispatch = if v1.layoutMode == LayoutMode.compact then 123 else 122
                    else
                        v29 = false
                        dispatch = 124
                    end
                elseif dispatch < 125 then
                    if dispatch < 124 then
                        v29 = true
                        dispatch = 124
                    else
                        v28["text-align-x-center"] = v29
                        v28.LayoutOrder = 2
                        v29 = {}
                        isVerified = v1.isVerified
                        dispatch = if not isVerified then 130 else 125
                    end
                elseif dispatch < 126 then
                    createElement_8 = React.createElement
                    v31 = VerifiedBadge
                    v32 = {LayoutOrder = 2}
                    dispatch = if not FFlagProfilePlatformUniformIdentityBadgeSize then 128 else 126
                else
                    badgeSize = v1.badgeSize
                    dispatch = if badgeSize then 129 else 127
                end
            elseif dispatch < 131 then
                if dispatch < 129 then
                    if dispatch < 128 then end

                    badgeSize = IconSize.Large
                    dispatch = 129
                elseif dispatch < 130 then
                    v32.size = badgeSize
                    isVerified = createElement_8(v31, v32)
                    dispatch = 130
                else
                    v29.VerifiedBadge = isVerified
                    dispatch = if not v7 then 136 else 131
                end
            elseif dispatch < 133 then
                if dispatch < 132 then
                    createElement_9 = React.createElement
                    Icon_2 = Foundation.Icon
                    v32 = {LayoutOrder = 3, name = Foundation.Enums.IconName.RobloxPlus}
                    dispatch = if not FFlagProfilePlatformUniformIdentityBadgeSize then 134 else 132
                else
                    badgeSize_2 = v1.badgeSize
                    dispatch = if badgeSize_2 then 135 else 133
                end
            elseif dispatch < 134 or dispatch < 135 then
                badgeSize_2 = Foundation.Enums.IconSize.Small
                dispatch = 135
            else
                v32.size = badgeSize_2
                v32.style = v2.Color.Content.Emphasis
                v30 = createElement_9(Icon_2, v32)
                dispatch = 137
            end
        elseif dispatch < 204 then
            if dispatch < 170 then
                if dispatch < 153 then
                    if dispatch < 144 then
                        if dispatch < 140 then
                            if dispatch < 138 then
                                if dispatch < 137 then
                                    v30 = nil
                                    dispatch = 137
                                else
                                    v29.SubscriptionBadge = v30
                                    dispatch = if not isPremium then 143 else 138
                                end
                            elseif dispatch < 139 then
                                createElement_10 = React.createElement
                                Icon_3 = Foundation.Icon
                                v32 = {
                                    LayoutOrder = 4,
                                    name = Foundation.Enums.IconName.Premium,
                                }
                                dispatch = if not FFlagProfilePlatformUniformIdentityBadgeSize then 141 else 139
                            else
                                badgeSize_3 = v1.badgeSize
                                dispatch = if badgeSize_3 then 142 else 140
                            end
                        elseif dispatch < 142 then
                            if dispatch < 141 then end

                            badgeSize_3 = Foundation.Enums.IconSize.Large
                            dispatch = 142
                        else
                            if dispatch < 143 then
                                v32.size = badgeSize_3
                                v30 = createElement_10(Icon_3, v32)
                            else
                                v30 = nil
                            end

                            dispatch = 144
                        end
                    elseif dispatch < 148 then
                        if dispatch < 146 then
                            if dispatch < 145 then
                                v29.PremiumBadge = v30
                                isRobloxAdmin = v1.isRobloxAdmin
                                dispatch = if not isRobloxAdmin then 150 else 145
                            else
                                createElement_11 = React.createElement
                                Icon_4 = Foundation.Icon
                                v32 = {
                                    LayoutOrder = 5,
                                    name = Foundation.Enums.IconName.Tilt,
                                }
                                dispatch = if not FFlagProfilePlatformUniformIdentityBadgeSize then 148 else 146
                            end
                        elseif dispatch < 147 then
                            badgeSize_4 = v1.badgeSize
                            dispatch = if badgeSize_4 then 149 else 147
                        else
                            badgeSize_4 = Foundation.Enums.IconSize.Large
                            dispatch = 149
                        end
                    elseif dispatch < 150 then
                        if dispatch < 149 then
                            badgeSize_4 = Foundation.Enums.IconSize.Large
                            dispatch = 149
                        else
                            v32.size = badgeSize_4
                            isRobloxAdmin = createElement_11(Icon_4, v32)
                            dispatch = 150
                        end
                    elseif dispatch < 151 then
                        v29.AdminBadge = isRobloxAdmin
                        v26 = createElement_7(v27, v28, v29)
                        dispatch = 152
                    elseif dispatch < 152 then
                        v26 = nil
                        dispatch = 152
                    else
                        v25.BadgesRow = v26
                        dispatch = if not v12 then 154 else 153
                    end
                elseif dispatch < 161 then
                    if dispatch < 157 then
                        if dispatch < 155 then
                            v26 = if dispatch < 154 then
                                React.createElement(
                                    Foundation.IdentityIndicator,
                                    {
                                        LayoutOrder = 2,
                                        size = Small,
                                        isTrusted = v11,
                                        isVerified = v1.isVerified,
                                        isPlus = v7,
                                        isBuilder = v1.isRobloxAdmin,
                                    }
                                )
                            else
                                nil
                            dispatch = 155
                        elseif dispatch < 156 then
                            v25.InsigniaGroup = v26
                            title = createElement_5(v23, v24, v25)
                            dispatch = 167
                        else
                            dispatch = if not v1.title then 166 else 157
                        end
                    elseif dispatch < 159 then
                        if dispatch < 158 then
                            createElement_13 = React.createElement
                            v23 = Text
                            v24 = {LayoutOrder = 2, RichText = true, testId = "--title-stack-title"}
                            v25 = {["content-emphasis"] = true}
                            dispatch = if v1.layoutMode == LayoutMode.compact then 159 else 158
                        else
                            v26 = false
                            dispatch = 160
                        end
                    elseif dispatch < 160 then
                        v26 = true
                        dispatch = 160
                    else
                        v25["auto-xy text-align-x-center"] = v26
                        dispatch = if v1.layoutMode == LayoutMode.wide then 162 else 161
                    end
                elseif dispatch < 165 then
                    if dispatch < 163 then
                        v26 = not (dispatch < 162)
                        dispatch = 163
                    elseif dispatch < 164 then
                        v25["auto-y size-full-0 text-align-x-left"] = v26
                        v24.tag = v25
                        titleStyle_3 = v1.titleStyle
                        dispatch = if titleStyle_3 then 165 else 164
                    else
                        titleStyle_3 = v2.Typography.TitleMedium
                        dispatch = 165
                    end
                elseif dispatch < 167 then
                    if dispatch < 166 then
                        v24.fontStyle = titleStyle_3
                        v24.Text = v1.title
                        v24.TextTruncate = customTextTruncation
                        title = createElement_13(v23, v24)
                        dispatch = if title then 167 else 166
                    else
                        title = nil
                        dispatch = 167
                    end
                elseif dispatch < 168 then
                    v21.TitleText = title
                    v18 = createElement_4(v19, v20, v21)
                    dispatch = 168
                elseif dispatch < 169 then
                    v17.Title = v18
                    dispatch = if not subtitle_4 then 170 else 169
                else
                    v18 = subtitle_4
                    dispatch = 226
                end
            elseif dispatch < 187 then
                if dispatch < 178 then
                    if dispatch < 174 then
                        if dispatch < 172 then
                            dispatch = if dispatch < 171 then
                                if not FFlagUserTileShowShimmerWhenLoading then 173 else 171
                            else
                                if not v1.isSubtitleLoading then 173 else 172
                        elseif dispatch < 173 then
                            v18 = React.createElement(
                                View,
                                {
                                    LayoutOrder = 2,
                                    tag = ("size-full-0 auto-y padding-xsmall %*"):format(v5),
                                },
                                {
                                    SubtitleSkeleton = React.createElement(
                                        Skeleton,
                                        {
                                            Size = UDim2.new(SUBTITLE_SHIMMER_WIDTH_SCALE_COMPACT, 0, 0, v35),
                                            radius = Radius.Small,
                                        }
                                    ),
                                }
                            )
                            dispatch = 226
                        else
                            dispatch = if v33 then 175 else 174
                        end
                    elseif dispatch < 176 then
                        if dispatch < 175 then
                            dispatch = if not v10 then 225 else 175
                        else
                            createElement_16 = React.createElement
                            v19 = View
                            v20 = {LayoutOrder = 2}
                            v21 = {["row auto-y size-full-0 align-y-center"] = true}
                            dispatch = if v1.layoutMode == LayoutMode.compact then 177 else 176
                        end
                    else
                        v22 = not (dispatch < 177)
                        dispatch = 178
                    end
                elseif dispatch < 182 then
                    if dispatch < 180 then
                        if dispatch < 179 then
                            v21["align-x-center"] = v22
                            dispatch = if v1.layoutMode == LayoutMode.wide then 180 else 179
                        else
                            v22 = false
                            dispatch = 181
                        end
                    elseif dispatch < 181 then
                        v22 = true
                        dispatch = 181
                    else
                        v21["align-x-left"] = v22
                        v20.tag = v21
                        dispatch = if not onSubtitleClicked then 183 else 182
                    end
                elseif dispatch < 184 then
                    v21 = if dispatch < 183 then
                        function() -- Line: 292; upvalues: onSubtitleClicked (val)
                            onSubtitleClicked()
                        end
                    else
                        nil
                    dispatch = 184
                elseif dispatch < 185 then
                    v20.onActivated = v21
                    dispatch = if not onSubtitleClicked then 186 else 185
                else
                    v21 = if dispatch < 186 then {affordance = StateLayerAffordance.None} else nil
                    dispatch = 187
                end
            elseif dispatch < 195 then
                if dispatch < 191 then
                    if dispatch < 189 then
                        if dispatch < 188 then
                            v20.stateLayer = v21
                            v21 = {}
                            createElement_17 = React.createElement
                            v23 = Text
                            v24 = {LayoutOrder = 1, RichText = true, testId = "--title-stack-subtitle"}
                            v25 = {["auto-xy shrink content-default"] = true}
                            dispatch = if v1.layoutMode == LayoutMode.compact then 189 else 188
                        else
                            v26 = false
                            dispatch = 190
                        end
                    elseif dispatch < 190 then
                        v26 = true
                        dispatch = 190
                    else
                        v25["text-align-x-center"] = v26
                        dispatch = if v1.layoutMode == LayoutMode.wide then 192 else 191
                    end
                elseif dispatch < 193 then
                    v26 = not (dispatch < 192)
                    dispatch = 193
                elseif dispatch < 194 then
                    v25["text-align-x-left"] = v26
                    v24.tag = v25
                    subtitleStyle_2 = v1.subtitleStyle
                    dispatch = if subtitleStyle_2 then 195 else 194
                else
                    subtitleStyle_2 = v2.Typography.BodyMedium
                    dispatch = 195
                end
            elseif dispatch < 199 then
                if dispatch < 197 then
                    if dispatch < 196 then
                        v24.fontStyle = subtitleStyle_2
                        v24.Text = subtitle_2 or ""
                        v24.TextTruncate = customTextTruncation
                        v21.SubtitleText = createElement_17(v23, v24)
                        dispatch = if not v14 then 208 else 196
                    else
                        createElement_18 = React.createElement
                        v23 = Text
                        v24 = {LayoutOrder = 2, RichText = true}
                        v25 = {["auto-xy content-default"] = true}
                        dispatch = if v1.layoutMode == LayoutMode.compact then 198 else 197
                    end
                else
                    v26 = not (dispatch < 198)
                    dispatch = 199
                end
            elseif dispatch < 201 then
                if dispatch < 200 then
                    v25["text-align-x-center"] = v26
                    dispatch = if v1.layoutMode == LayoutMode.wide then 201 else 200
                else
                    v26 = false
                    dispatch = 202
                end
            elseif dispatch < 202 then
                v26 = true
                dispatch = 202
            elseif dispatch < 203 then
                v25["text-align-x-left"] = v26
                v24.tag = v25
                subtitleStyle_3 = v1.subtitleStyle
                dispatch = if subtitleStyle_3 then 204 else 203
            else
                subtitleStyle_3 = v2.Typography.BodyMedium
                dispatch = 204
            end
        elseif dispatch < 238 then
            if dispatch < 221 then
                if dispatch < 212 then
                    if dispatch < 208 then
                        if dispatch < 206 then
                            if dispatch < 205 then
                                v24.fontStyle = subtitleStyle_3
                                dispatch = if not v15 then 206 else 205
                            else
                                v26 = " • "
                                dispatch = 207
                            end
                        elseif dispatch < 207 then
                            v26 = ""
                            dispatch = 207
                        else
                            v24.Text = v26 .. v9.trustedLabel
                            v24.TextTruncate = customTextTruncation
                            v22 = createElement_18(v23, v24)
                            dispatch = 209
                        end
                    elseif dispatch < 210 then
                        if dispatch < 209 then
                            v22 = nil
                            dispatch = 209
                        else
                            v21.TCTextLabel = v22
                            dispatch = if not v10 then 223 else 210
                        end
                    elseif dispatch < 211 then
                        createElement_19 = React.createElement
                        v23 = Text
                        v24 = {LayoutOrder = 3, RichText = true}
                        v25 = {["auto-xy content-default"] = true}
                        dispatch = if v1.layoutMode == LayoutMode.compact then 212 else 211
                    else
                        v26 = false
                        dispatch = 213
                    end
                elseif dispatch < 216 then
                    if dispatch < 214 then
                        if dispatch < 213 then
                            v26 = true
                            dispatch = 213
                        else
                            v25["text-align-x-center"] = v26
                            dispatch = if v1.layoutMode == LayoutMode.wide then 215 else 214
                        end
                    else
                        v26 = not (dispatch < 215)
                        dispatch = 216
                    end
                elseif dispatch < 218 then
                    if dispatch < 217 then
                        v25["text-align-x-left"] = v26
                        v24.tag = v25
                        subtitleStyle_4 = v1.subtitleStyle
                        dispatch = if subtitleStyle_4 then 218 else 217
                    else
                        subtitleStyle_4 = v2.Typography.BodyMedium
                        dispatch = 218
                    end
                elseif dispatch < 219 then
                    v24.fontStyle = subtitleStyle_4
                    dispatch = if v15 then 220 else 219
                elseif dispatch < 220 then
                    dispatch = if not v14 then 221 else 220
                else
                    v26 = " • "
                    dispatch = 222
                end
            elseif dispatch < 229 then
                if dispatch < 225 then
                    if dispatch < 223 then
                        if dispatch < 222 then
                            v26 = ""
                            dispatch = 222
                        else
                            v24.Text = v26 .. v9.unfilteredChatLabel
                            v24.TextTruncate = customTextTruncation
                            v22 = createElement_19(v23, v24)
                            dispatch = 224
                        end
                    elseif dispatch < 224 then
                        v22 = nil
                        dispatch = 224
                    else
                        v21.UnfilteredChatLabel = v22
                        v18 = createElement_16(v19, v20, v21)
                        dispatch = 226
                    end
                elseif dispatch < 227 then
                    if dispatch < 226 then
                        v18 = nil
                        dispatch = 226
                    else
                        v17.Subtitle = v18
                        dispatch = if not FFlagUserTileShowShimmerWhenLoading then 229 else 227
                    end
                elseif dispatch < 228 then
                    dispatch = if not v1.isContextualInfoLoading then 229 else 228
                else
                    v18 = React.createElement(
                        View,
                        {LayoutOrder = 3, tag = ("size-full-0 auto-y padding-xsmall %*"):format(v5)},
                        {
                            ContextualInfoSkeleton = React.createElement(
                                Skeleton,
                                {
                                    Size = UDim2.new(CONTEXTUAL_INFO_SHIMMER_WIDTH_SCALE_COMPACT, 0, 0, v36),
                                    radius = Radius.Small,
                                }
                            ),
                        }
                    )
                    dispatch = 251
                end
            elseif dispatch < 233 then
                if dispatch < 231 then
                    dispatch = if dispatch < 230 then
                        if not v1.contextualInfo then 250 else 230
                    else
                        if not v1.contextualInfoIcon then 240 else 231
                elseif dispatch < 232 then
                    createElement_22 = React.createElement
                    v19 = View
                    v20 = {LayoutOrder = 3}
                    v21 = {["row align-y-center gap-xsmall size-full-0 auto-y"] = true}
                    dispatch = if v1.layoutMode == LayoutMode.compact then 233 else 232
                else
                    v22 = false
                    dispatch = 234
                end
            elseif dispatch < 235 then
                if dispatch < 234 then
                    v22 = true
                    dispatch = 234
                else
                    v21["align-x-center"] = v22
                    dispatch = if v1.layoutMode == LayoutMode.wide then 236 else 235
                end
            elseif dispatch < 236 then
                v22 = false
                dispatch = 237
            elseif dispatch < 237 then
                v22 = true
                dispatch = 237
            else
                v21["align-x-left"] = v22
                v20.tag = v21
                v21 = {
                    ContextualInfoIcon = React.createElement(
                        Icon,
                        {
                            LayoutOrder = 1,
                            name = v1.contextualInfoIcon,
                            size = IconSize.XSmall,
                        }
                    ),
                }
                createElement_24 = React.createElement
                v23 = Text
                v24 = {LayoutOrder = 2, RichText = true, tag = {["shrink auto-xy"] = true}}
                contextualInfoStyle_2 = v1.contextualInfoStyle
                dispatch = if contextualInfoStyle_2 then 239 else 238
            end
        elseif dispatch < 255 then
            if dispatch < 246 then
                if dispatch < 242 then
                    if dispatch < 240 then
                        if dispatch < 239 then
                            contextualInfoStyle_2 = v2.Typography.BodySmall
                            dispatch = 239
                        else
                            v24.fontStyle = contextualInfoStyle_2
                            v24.TextTruncate = customTextTruncation
                            v24.Text = v1.contextualInfo
                            v21.ContextualInfoText = createElement_24(v23, v24)
                            v18 = createElement_22(v19, v20, v21)
                            dispatch = 249
                        end
                    elseif dispatch < 241 then
                        createElement_25 = React.createElement
                        v19 = Text
                        v20 = {LayoutOrder = 3, RichText = true}
                        v21 = {["size-full-0 auto-y"] = true}
                        dispatch = if v1.layoutMode == LayoutMode.compact then 242 else 241
                    else
                        v22 = false
                        dispatch = 243
                    end
                elseif dispatch < 244 then
                    if dispatch < 243 then
                        v22 = true
                        dispatch = 243
                    else
                        v21["text-align-x-center"] = v22
                        dispatch = if v1.layoutMode == LayoutMode.wide then 245 else 244
                    end
                else
                    v22 = not (dispatch < 245)
                    dispatch = 246
                end
            elseif dispatch < 250 then
                if dispatch < 248 then
                    if dispatch < 247 then
                        v21["text-align-x-left"] = v22
                        v20.tag = v21
                        contextualInfoStyle_3 = v1.contextualInfoStyle
                        dispatch = if contextualInfoStyle_3 then 248 else 247
                    else
                        contextualInfoStyle_3 = v2.Typography.BodySmall
                        dispatch = 248
                    end
                elseif dispatch < 249 then
                    v20.fontStyle = contextualInfoStyle_3
                    v20.TextTruncate = customTextTruncation
                    v20.Text = v1.contextualInfo
                    v18 = createElement_25(v19, v20)
                    dispatch = 249
                else
                    dispatch = if v18 then 251 else 250
                end
            elseif dispatch < 252 then
                if dispatch < 251 then
                    v18 = nil
                    dispatch = 251
                else
                    v17.ContextualInfo = v18
                    dispatch = if not FFlagUserTileTitleStackAddExtraInfo then 254 else 252
                end
            elseif dispatch < 253 then
                dispatch = if not v1.isExtraInfoLoading then 254 else 253
            elseif dispatch < 254 then
                v18 = React.createElement(
                    View,
                    {LayoutOrder = 4, tag = ("size-full-0 auto-y padding-xsmall %*"):format(v5)},
                    {
                        ExtraInfoSkeleton = React.createElement(
                            Skeleton,
                            {
                                Size = UDim2.new(EXTRA_INFO_SHIMMER_WIDTH_SCALE_COMPACT, 0, 0, v3),
                                radius = Radius.Small,
                            }
                        ),
                    }
                )
                dispatch = 269
            else
                dispatch = if not FFlagUserTileTitleStackAddExtraInfo then 268 else 255
            end
        elseif dispatch < 264 then
            if dispatch < 259 then
                if dispatch < 257 then
                    if dispatch < 256 then
                        dispatch = if not v1.extraInfo then 268 else 256
                    else
                        createElement_28 = React.createElement
                        v19 = Text
                        v20 = {LayoutOrder = 4, RichText = true}
                        v21 = {["size-full-0 auto-y"] = true}
                        dispatch = if v1.layoutMode == LayoutMode.compact then 258 else 257
                    end
                else
                    v22 = not (dispatch < 258)
                    dispatch = 259
                end
            elseif dispatch < 261 then
                if dispatch < 260 then
                    v21["text-align-x-center"] = v22
                    dispatch = if v1.layoutMode == LayoutMode.wide then 261 else 260
                else
                    v22 = false
                    dispatch = 262
                end
            elseif dispatch < 262 then
                v22 = true
                dispatch = 262
            elseif dispatch < 263 then
                v21["text-align-x-left"] = v22
                v20.tag = v21
                extraInfoStyle_2 = v1.extraInfoStyle
                dispatch = if extraInfoStyle_2 then 264 else 263
            else
                extraInfoStyle_2 = v2.Typography.BodySmall
                dispatch = 264
            end
        elseif dispatch < 268 then
            if dispatch < 266 then
                if dispatch < 265 then
                    v20.fontStyle = extraInfoStyle_2
                    v20.TextTruncate = customTextTruncation
                    v20.Text = v1.extraInfo
                    v20.onActivated = v1.onExtraInfoClicked
                    dispatch = if not v1.onExtraInfoClicked then 266 else 265
                else
                    v21 = {affordance = StateLayerAffordance.None}
                    dispatch = 267
                end
            elseif dispatch < 267 then
                v21 = nil
                dispatch = 267
            else
                v20.stateLayer = v21
                v18 = createElement_28(v19, v20)
                dispatch = 269
            end
        elseif dispatch < 270 then
            if dispatch < 269 then
                v18 = nil
                dispatch = 269
            else
                v17.ExtraInfo = v18
                dispatch = if not FFlagTrustedFriendStarEnabled then 272 else 270
            end
        elseif dispatch < 271 then
            dispatch = if not onTitleStackActivated then 272 else 271
        else
            if not (dispatch < 272) then
                return React.createElement(
                    View,
                    {tag = ("%* auto-y col"):format(v6), LayoutOrder = v1.layoutOrder},
                    v17
                )
            end

            v17.TitleStackButton = React.createElement(
                View,
                {
                    tag = "size-full-0 auto-y col",
                    LayoutOrder = 1,
                    testId = "--title-stack-button",
                    onActivated = onTitleStackActivated,
                    selection = {Selectable = true},
                    stateLayer = {affordance = StateLayerAffordance.None},
                },
                {Title = v17.Title, Subtitle = v17.Subtitle}
            )
            v17.Title = nil
            v17.Subtitle = nil
            dispatch = 272
        end
    end
end