-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceCommon.AvatarExperienceCommon.Components.CatalogRowItemCard.CatalogRowItemCardFooter
-- Decompile time: 130.07 ms

local AvatarExperienceCommon = script:FindFirstAncestor("AvatarExperienceCommon")
local Parent = AvatarExperienceCommon.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local useTokens = Foundation.Hooks.useTokens
local Text = Foundation.Text
local VerifiedBadges = require(Parent.VerifiedBadges)
local AvatarExperienceUIKit = require(Parent.AvatarExperienceUIKit)
local ItemCardPriceLine = AvatarExperienceUIKit.ItemCardComponents.ItemCardPriceLine
local ItemCardTitle = AvatarExperienceUIKit.ItemCardComponents.ItemCardTitle
local Cryo = require(Parent.Cryo)

require(AvatarExperienceCommon.Types.TimedOptionType)

local AvatarExperienceFlags = require(Parent.AvatarExperienceFlags)
local FFlagAXEnableTimedOptionsForCatalogRowCard = AvatarExperienceFlags.FFlagAXEnableTimedOptionsForCatalogRowCard
local FFlagAXDurablesForMIS = AvatarExperienceFlags.FFlagAXDurablesForMIS
local FFlagAXMISSmallUIChanges = AvatarExperienceFlags.FFlagAXMISSmallUIChanges
local FFlagAXMISWithOffers = AvatarExperienceFlags.FFlagAXMISWithOffers
local FFlagAXDurables2Option = AvatarExperienceFlags.FFlagAXDurables2Option
local FFlagAXGifting = AvatarExperienceFlags.FFlagAXGifting
local FFlagAXIaBPlusExclusiveUpsell = AvatarExperienceFlags.FFlagAXIaBPlusExclusiveUpsell
local Icon = Foundation.Icon
local IconSize = Foundation.Enums.IconSize

return function(a1)
    -- Line: 81
    -- upvalues: useTokens (val), FFlagAXDurablesForMIS (val), FFlagAXEnableTimedOptionsForCatalogRowCard (val)
    -- upvalues: React (val), Cryo (val), FFlagAXMISWithOffers (val), IconSize (val), Foundation (val)
    -- upvalues: ItemCardPriceLine (val), FFlagAXMISSmallUIChanges (val), FFlagAXIaBPlusExclusiveUpsell (val)
    -- upvalues: FFlagAXGifting (val), FFlagAXDurables2Option (val), ItemCardTitle (val), Text (val), Icon (val)
    -- upvalues: VerifiedBadges (val)
    -- types: a1: table
    local Anchor, Badge, Badge_2, Content, Root, View, View_2, View_3, View_4, View_6, View_7, View_8, View_9,
        actionButton, createElement, createElement_10, createElement_15, createElement_16, createElement_18,
        createElement_2, createElement_22, createElement_25, createElement_28, createElement_29, createElement_30,
        createElement_31, createElement_32, createElement_33, createElement_34, createElement_35, createElement_36,
        createElement_37, createElement_5, creatorName_2, creatorName_4, join, offersLocalized, offersLocalized_2,
        offersLocalized_3, onRemove, priceLineContent, selectedTimedOptionIndexInReducer, selectedTimedOptionPrice,
        setSelectedTimedOptionPrice, timedOptions, timedOptions_2, u2, useMemo, v1, v2, v3, v4, v5, v6, v7, v8, v9,
        v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, wearTimeSelectedOptionInList
    local dispatch = 0

    while true do
        if dispatch < 82 then
            if dispatch < 41 then
                if dispatch < 20 then
                    if dispatch < 10 then
                        if dispatch < 5 then
                            if dispatch < 2 then
                                if dispatch < 1 then
                                    u2 = useTokens()
                                    selectedTimedOptionPrice = nil
                                    setSelectedTimedOptionPrice = nil
                                    dispatch = if FFlagAXDurablesForMIS then 2 else 1
                                else
                                    dispatch = if not FFlagAXEnableTimedOptionsForCatalogRowCard then 3 else 2
                                end
                            elseif dispatch < 3 then
                                selectedTimedOptionPrice = a1.selectedTimedOptionPrice
                                setSelectedTimedOptionPrice = a1.setSelectedTimedOptionPrice
                                dispatch = 3
                            elseif dispatch < 4 then
                                useMemo = React.useMemo

                                function v22()
                                    -- Line: 92
                                    -- upvalues: a1 (val), Cryo (upval), FFlagAXDurablesForMIS (upval)
                                    -- upvalues: FFlagAXEnableTimedOptionsForCatalogRowCard (upval)
                                    -- upvalues: selectedTimedOptionPrice (ref), FFlagAXMISWithOffers (upval), u2 (val)
                                    -- upvalues: IconSize (upval), React (upval), Foundation (upval)
                                    -- upvalues: ItemCardPriceLine (upval), FFlagAXMISSmallUIChanges (upval)
                                    local View, View_2, createElement, createElement_3, originalPrice,
                                        priceLineContent, timedOptions, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11
                                    local dispatch = 0

                                    while true do
                                        if not (dispatch < 2) then
                                            if not (dispatch < 35) then
                                                return v1
                                            end

                                            priceLineContent = a1.priceLineContent
                                            v7 = nil
                                            v8 = nil
                                            local dispatchExit = nil

                                            for i6, i7 in priceLineContent, v7, v8 do
                                                local dispatch2 = 3

                                                while true do
                                                    if dispatch2 < 20 then
                                                        if dispatch2 < 9 then
                                                            if not (dispatch2 < 6) then
                                                                dispatch2 = if dispatch2 < 7 then
                                                                    if i7.type ~= "price" then 20 else 7
                                                                else
                                                                    if dispatch2 < 8 then
                                                                        if not i7.isOriginalPrice then
                                                                            19
                                                                        else
                                                                            8
                                                                    else
                                                                        if not a1.timedOptions then 19 else 9
                                                            elseif dispatch2 < 4 then
                                                                v9 = Cryo.Dictionary.omit(
                                                                    i7,
                                                                    {"strikethrough"}
                                                                )
                                                                dispatch2 = if FFlagAXDurablesForMIS then 5 else 4
                                                            else
                                                                dispatch2 = if dispatch2 < 5 then
                                                                    if not FFlagAXEnableTimedOptionsForCatalogRowCard then
                                                                        20
                                                                    else
                                                                        5
                                                                else
                                                                    if not selectedTimedOptionPrice then 20 else 6
                                                            end
                                                        elseif dispatch2 < 16 then
                                                            if dispatch2 < 14 then
                                                                originalPrice = selectedTimedOptionPrice
                                                                timedOptions = a1.timedOptions
                                                                v11 = nil
                                                                v2 = nil
                                                                local dispatchExit2 = nil

                                                                for i8, i9 in timedOptions, v11, v2 do
                                                                    local dispatch3 = 10

                                                                    while true do
                                                                        if not (dispatch3 < 11) then
                                                                            if not (dispatch3 < 12) then
                                                                                originalPrice = i9.discountInformation.originalPrice
                                                                                dispatchExit2 = 14
                                                                                break
                                                                            end

                                                                            if not i9.discountInformation then
                                                                                break
                                                                            else
                                                                                dispatch3 = 12
                                                                            end
                                                                        elseif i9.price ~= selectedTimedOptionPrice then
                                                                            break
                                                                        else
                                                                            dispatch3 = 11
                                                                        end
                                                                    end

                                                                    if dispatchExit2 then
                                                                        break
                                                                    end
                                                                end

                                                                if not dispatchExit2 then end

                                                                dispatch2 = 14
                                                            elseif dispatch2 < 15 then
                                                                v9 = Cryo.Dictionary.join(
                                                                    v9,
                                                                    {price = originalPrice}
                                                                )
                                                                dispatch2 = if originalPrice
                                                                    ~= selectedTimedOptionPrice then
                                                                    20
                                                                else
                                                                    15
                                                            elseif not FFlagAXMISWithOffers then
                                                                break
                                                            else
                                                                dispatch2 = 16
                                                            end
                                                        elseif dispatch2 < 18 then
                                                            if dispatch2 < 17 then
                                                                dispatch2 = if not FFlagAXMISWithOffers then
                                                                    20
                                                                else
                                                                    17
                                                            elseif not i7.shouldShowOriginalPrice then
                                                                break
                                                            else
                                                                dispatch2 = 18
                                                            end
                                                        else
                                                            if not (dispatch2 < 19) then
                                                                v9 = Cryo.Dictionary.join(
                                                                    v9,
                                                                    {price = selectedTimedOptionPrice}
                                                                )
                                                            end

                                                            dispatch2 = 20
                                                        end
                                                    elseif dispatch2 < 27 then
                                                        if dispatch2 < 23 then
                                                            if dispatch2 < 21 then
                                                                dispatch2 = if not FFlagAXMISWithOffers then
                                                                    23
                                                                else
                                                                    21
                                                            elseif dispatch2 < 22 then
                                                                dispatch2 = if not i7.priceInRobuxDiscountedByOffers then
                                                                    23
                                                                else
                                                                    22
                                                            else
                                                                v9 = Cryo.Dictionary.join(
                                                                    v9,
                                                                    {price = i7.priceInRobuxDiscountedByOffers}
                                                                )
                                                                dispatch2 = 23
                                                            end
                                                        elseif dispatch2 < 25 then
                                                            dispatch2 = if dispatch2 < 24 then
                                                                if FFlagAXDurablesForMIS then 25 else 24
                                                            else
                                                                if not FFlagAXEnableTimedOptionsForCatalogRowCard then
                                                                    27
                                                                else
                                                                    25
                                                        elseif dispatch2 < 26 then
                                                            dispatch2 = if not i7.strikethrough then
                                                                27
                                                            else
                                                                26
                                                        else
                                                            v9 = Cryo.Dictionary.join(
                                                                v9,
                                                                {colorStyle = u2.Color.Content.Muted, iconSize = IconSize.XSmall, fontStyle = u2.Typography.BodySmall}
                                                            )
                                                            dispatch2 = 27
                                                        end
                                                    elseif dispatch2 < 30 then
                                                        if dispatch2 < 28 then
                                                            v10 = ("PriceLine%*"):format(i6)
                                                            createElement = React.createElement
                                                            View = Foundation.View
                                                            v2 = {tag = "auto-xy", LayoutOrder = i6}
                                                            v3 = {ItemCardPriceLine = React.createElement(
                                                                ItemCardPriceLine,
                                                                {content = v9}
                                                            )}
                                                            dispatch2 = if not i7.strikethrough then
                                                                32
                                                            else
                                                                28
                                                        elseif dispatch2 < 29 then
                                                            createElement_3 = React.createElement
                                                            View_2 = Foundation.View
                                                            v5 = {tag = "bg-system-neutral anchor-center-center position-center-center size-full-50"}
                                                            dispatch2 = if not FFlagAXMISSmallUIChanges then
                                                                30
                                                            else
                                                                29
                                                        else
                                                            v6 = UDim2.new(1, 0, 0, 1)
                                                            dispatch2 = 31
                                                        end
                                                    elseif not (dispatch2 < 32) then
                                                        if not (dispatch2 < 33) then
                                                            v3.Strikethrough = v4
                                                            v1[v10] = (createElement(View, v2, v3))
                                                            break
                                                        end

                                                        v4 = nil
                                                        dispatch2 = 33
                                                    elseif dispatch2 < 31 then
                                                        v6 = nil
                                                        dispatch2 = 31
                                                    else
                                                        v5.Size = v6
                                                        v4 = createElement_3(View_2, v5)
                                                        dispatch2 = 33
                                                    end
                                                end

                                                if dispatchExit then
                                                    break
                                                end
                                            end

                                            if not dispatchExit then end

                                            dispatch = 35
                                        elseif dispatch < 1 then
                                            v1 = {}
                                            dispatch = if not a1.priceLineContent then 35 else 1
                                        else
                                            dispatch = if not (#a1.priceLineContent > 0) then 35 else 2
                                        end
                                    end
                                end

                                v23 = {}
                                priceLineContent = a1.priceLineContent
                                dispatch = if FFlagAXDurablesForMIS then 5 else 4
                            else
                                dispatch = if not FFlagAXEnableTimedOptionsForCatalogRowCard then 6 else 5
                            end
                        elseif dispatch < 7 then
                            v24 = if dispatch < 6 then selectedTimedOptionPrice else nil
                            dispatch = 7
                        elseif dispatch < 8 then
                            dispatch = if FFlagAXDurablesForMIS then 9 else 8
                        elseif dispatch < 9 then
                            dispatch = if not FFlagAXEnableTimedOptionsForCatalogRowCard then 10 else 9
                        else
                            timedOptions = a1.timedOptions
                            dispatch = 11
                        end
                    elseif dispatch < 15 then
                        if dispatch < 12 then
                            if dispatch < 11 then
                                timedOptions = nil
                                dispatch = 11
                            else
                                dispatch = if FFlagAXDurablesForMIS then 13 else 12
                            end
                        elseif dispatch < 13 then
                            dispatch = if not FFlagAXEnableTimedOptionsForCatalogRowCard then 14 else 13
                        else
                            v1 = if dispatch < 14 then u2 else nil
                            dispatch = 15
                        end
                    elseif dispatch < 17 then
                        if dispatch < 16 then
                            v23[1] = priceLineContent
                            v23[2] = v24
                            v23[3] = timedOptions
                            v23[4] = v1
                            v21 = useMemo(v22, v23)
                            v22 = nil
                            dispatch = if FFlagAXDurablesForMIS then 17 else 16
                        else
                            dispatch = if not FFlagAXEnableTimedOptionsForCatalogRowCard then 21 else 17
                        end
                    elseif dispatch < 18 then
                        dispatch = if not a1.priceLineContent then 19 else 18
                    elseif dispatch < 19 then
                        timedOptions_2 = true
                        dispatch = if #a1.priceLineContent > 0 then 20 else 19
                    else
                        timedOptions_2 = a1.timedOptions
                        dispatch = 20
                    end
                elseif dispatch < 30 then
                    if dispatch < 25 then
                        if dispatch < 22 then
                            if dispatch < 21 then
                                v22 = timedOptions_2
                                dispatch = 21
                            else
                                dispatch = if not FFlagAXIaBPlusExclusiveUpsell then 23 else 22
                            end
                        elseif dispatch < 23 then
                            actionButton = a1.actionButton
                            dispatch = 24
                        elseif dispatch < 24 then
                            actionButton = nil
                            dispatch = 24
                        else
                            createElement = React.createElement
                            View = Foundation.View
                            v25 = {
                                tag = "fill self-stretch",
                                Size = a1.Size,
                                AutomaticSize = a1.AutomaticSize,
                                LayoutOrder = a1.LayoutOrder,
                            }
                            v1 = {}
                            dispatch = if not FFlagAXGifting then 27 else 25
                        end
                    elseif dispatch < 27 then
                        if dispatch < 26 then
                            onRemove = a1.onRemove
                            dispatch = if onRemove then 29 else 26
                        else
                            onRemove = a1.giftButton
                            dispatch = 29
                        end
                    elseif dispatch < 28 then
                        onRemove = FFlagAXDurables2Option
                        dispatch = if not onRemove then 29 else 28
                    elseif dispatch < 29 then
                        onRemove = a1.onRemove
                        dispatch = 29
                    else
                        dispatch = if onRemove then 31 else 30
                    end
                elseif dispatch < 35 then
                    if dispatch < 32 then
                        if dispatch < 31 then
                            dispatch = if not actionButton then 85 else 31
                        else
                            createElement_15 = React.createElement
                            View_2 = Foundation.View
                            v4 = {}
                            dispatch = if not actionButton then 33 else 32
                        end
                    elseif dispatch < 33 then
                        v5 = "row size-full-0 auto-y gap-small"
                        dispatch = 34
                    elseif dispatch < 34 then
                        v5 = "row size-full-0 auto-y"
                        dispatch = 34
                    else
                        v4.tag = v5
                        v5 = {}
                        createElement_16 = React.createElement
                        View_3 = Foundation.View
                        v8 = {tag = "col align-x-left fill gap-xsmall size-full-0 auto-y", LayoutOrder = 1}
                        v9 = {
                            ItemCardFooterTitle = React.createElement(
                                ItemCardTitle,
                                {LayoutOrder = 1, title = a1.title or ""}
                            ),
                        }
                        dispatch = if a1.itemSubType then 36 else 35
                    end
                elseif dispatch < 38 then
                    if dispatch < 36 then
                        dispatch = if not a1.creatorName then 54 else 36
                    elseif dispatch < 37 then
                        createElement_18 = React.createElement
                        View_4 = Foundation.View
                        v12 = {tag = "row align-x-left gap-xxsmall size-full-0 auto-y", LayoutOrder = 2}
                        v13 = {}
                        dispatch = if not a1.itemSubType then 38 else 37
                    else
                        v14 = React.createElement(
                            Text,
                            {
                                LayoutOrder = 1,
                                textStyle = u2.Color.Content.Default,
                                fontStyle = u2.Typography.BodyMedium,
                                Text = a1.itemSubType,
                                TextXAlignment = Enum.TextXAlignment.Left,
                                AutomaticSize = Enum.AutomaticSize.XY,
                                TextTruncate = Enum.TextTruncate.SplitWord,
                            }
                        )
                        dispatch = 39
                    end
                elseif dispatch < 39 then
                    v14 = nil
                    dispatch = 39
                elseif dispatch < 40 then
                    v13.ItemSubType = v14
                    dispatch = if not a1.itemSubType then 42 else 40
                else
                    dispatch = if FFlagAXMISSmallUIChanges then 42 else 41
                end
            elseif dispatch < 61 then
                if dispatch < 51 then
                    if dispatch < 46 then
                        if dispatch < 43 then
                            v14 = if dispatch < 42 then
                                React.createElement(
                                    Icon,
                                    {
                                        name = "icons/controls/keys/period",
                                        LayoutOrder = 2,
                                        size = IconSize.Small,
                                    }
                                )
                            else
                                nil
                            dispatch = 43
                        elseif dispatch < 44 then
                            v13.Spacer = v14
                            dispatch = if not a1.creatorName then 46 else 44
                        elseif dispatch < 45 then
                            dispatch = if not FFlagAXMISSmallUIChanges then 46 else 45
                        else
                            v14 = React.createElement(
                                Icon,
                                {
                                    name = "icons/controls/keys/period",
                                    LayoutOrder = 2,
                                    size = IconSize.Small,
                                }
                            )
                            dispatch = 47
                        end
                    elseif dispatch < 48 then
                        if dispatch < 47 then
                            v14 = nil
                            dispatch = 47
                        else
                            v13.Divider = v14
                            dispatch = if not a1.creatorName then 52 else 48
                        end
                    elseif dispatch < 49 then
                        createElement_22 = React.createElement
                        v15 = Text
                        v16 = {
                            tag = "fill self-stretch",
                            LayoutOrder = 3,
                            textStyle = u2.Color.Content.Default,
                            fontStyle = u2.Typography.BodyMedium,
                        }
                        dispatch = if not a1.creatorHasVerifiedBadge then 50 else 49
                    else
                        creatorName_4 = if dispatch < 50 then
                            ("%*%*"):format(a1.creatorName, VerifiedBadges.emoji.verified)
                        else
                            a1.creatorName
                        dispatch = 51
                    end
                elseif dispatch < 56 then
                    if dispatch < 53 then
                        if dispatch < 52 then
                            v16.Text = creatorName_4
                            v16.TextXAlignment = Enum.TextXAlignment.Left
                            v16.AutomaticSize = Enum.AutomaticSize.XY
                            v16.TextTruncate = Enum.TextTruncate.SplitWord
                            v14 = createElement_22(v15, v16)
                        else
                            v14 = nil
                        end

                        dispatch = 53
                    elseif dispatch < 54 then
                        v13.CreatorName = v14
                        v10 = createElement_18(View_4, v12, v13)
                        dispatch = 55
                    elseif dispatch < 55 then
                        v10 = nil
                        dispatch = 55
                    else
                        v9.ItemCardFooterInfo = v10
                        dispatch = if not a1.bundlePartsText then 58 else 56
                    end
                elseif dispatch < 58 then
                    if dispatch < 57 then
                        dispatch = if a1.timedOptions then 58 else 57
                    else
                        v10 = React.createElement(
                            Foundation.View,
                            {
                                tag = "auto-xy padding-xsmall radius-small bg-surface-100",
                                LayoutOrder = 3,
                            },
                            {
                                Text = React.createElement(
                                    Text,
                                    {
                                        textStyle = u2.Color.Content.Default,
                                        fontStyle = u2.Typography.BodySmall,
                                        Text = a1.bundlePartsText,
                                        TextXAlignment = Enum.TextXAlignment.Left,
                                        AutomaticSize = Enum.AutomaticSize.XY,
                                        TextTruncate = Enum.TextTruncate.SplitWord,
                                    }
                                ),
                            }
                        )
                        dispatch = 59
                    end
                elseif dispatch < 59 then
                    v10 = nil
                    dispatch = 59
                elseif dispatch < 60 then
                    v9.BundleParts = v10
                    v5.Left = createElement_16(View_3, v8, v9)
                    dispatch = if not actionButton then 61 else 60
                else
                    v6 = React.createElement(
                        Foundation.View,
                        {tag = "auto-xy", LayoutOrder = 3, testId = "catalogRowItemCardActionButton"},
                        actionButton
                    )
                    dispatch = 62
                end
            elseif dispatch < 71 then
                if dispatch < 66 then
                    if dispatch < 63 then
                        if dispatch < 62 then
                            v6 = nil
                            dispatch = 62
                        else
                            v5.ActionButton = v6
                            dispatch = if a1.onRemove then 65 else 63
                        end
                    elseif dispatch < 64 then
                        dispatch = if not FFlagAXGifting then 83 else 64
                    elseif dispatch < 65 then
                        dispatch = if not a1.giftButton then 83 else 65
                    else
                        createElement_25 = React.createElement
                        View_6 = Foundation.View
                        v8 = {LayoutOrder = 2}
                        dispatch = if not FFlagAXGifting then 70 else 66
                    end
                elseif dispatch < 68 then
                    if dispatch < 67 then
                        v9 = {["auto-xy"] = true}
                        dispatch = if a1.giftButton ~= nil then 68 else 67
                    else
                        v10 = false
                        dispatch = 69
                    end
                elseif dispatch < 69 then
                    v10 = true
                    dispatch = 69
                else
                    if dispatch < 70 then
                        v9["row gap-small"] = v10
                    else
                        v9 = "auto-xy"
                    end

                    dispatch = 71
                end
            elseif dispatch < 76 then
                if dispatch < 73 then
                    if dispatch < 72 then
                        v8.tag = v9
                        dispatch = if not FFlagAXGifting then 79 else 72
                    else
                        v9 = {}
                        dispatch = if a1.giftButton == nil then 74 else 73
                    end
                elseif dispatch < 74 then
                    v10 = React.createElement(
                        Foundation.View,
                        {tag = "auto-xy", LayoutOrder = 1, testId = "catalogRowItemCardGiftButton"},
                        a1.giftButton
                    )
                    dispatch = 75
                elseif dispatch < 75 then
                    v10 = nil
                    dispatch = 75
                else
                    v9.GiftButton = v10
                    dispatch = if not a1.onRemove then 77 else 76
                end
            elseif dispatch < 79 then
                if dispatch < 77 then
                    v10 = React.createElement(
                        Foundation.IconButton,
                        {
                            icon = "x",
                            isCircular = true,
                            testId = "catalogRowItemCardRemoveButton",
                            LayoutOrder = 2,
                            variant = Foundation.Enums.ButtonVariant.Standard,
                            onActivated = a1.onRemove,
                        }
                    )
                    dispatch = 78
                elseif dispatch < 78 then
                    v10 = nil
                    dispatch = 78
                else
                    v9.RemoveButton = v10
                    dispatch = 82
                end
            elseif dispatch < 80 then
                dispatch = if not a1.onRemove then 81 else 80
            else
                v9 = if dispatch < 81 then
                    React.createElement(
                        Foundation.IconButton,
                        {
                            icon = "x",
                            isCircular = true,
                            testId = "catalogRowItemCardRemoveButton",
                            variant = Foundation.Enums.ButtonVariant.Standard,
                            onActivated = a1.onRemove,
                        }
                    )
                else
                    nil
                dispatch = 82
            end
        elseif dispatch < 123 then
            if dispatch < 102 then
                if dispatch < 92 then
                    if dispatch < 87 then
                        if dispatch < 84 then
                            v6 = if dispatch < 83 then createElement_25(View_6, v8, v9) else nil
                            dispatch = 84
                        elseif dispatch < 85 then
                            v5.Right = v6
                            v2 = createElement_15(View_2, v4, v5)
                            dispatch = 110
                        elseif dispatch < 86 then
                            createElement_2 = React.createElement
                            v3 = "Frame"
                            v4 = {
                                BackgroundTransparency = 1,
                                BorderSizePixel = 0,
                                AutomaticSize = Enum.AutomaticSize.XY,
                            }
                            v5 = {
                                TopLayout = React.createElement(
                                    "UIListLayout",
                                    {
                                        SortOrder = Enum.SortOrder.LayoutOrder,
                                        FillDirection = Enum.FillDirection.Vertical,
                                        HorizontalAlignment = Enum.HorizontalAlignment.Left,
                                        Padding = UDim.new(0, u2.Gap.XSmall),
                                    }
                                ),
                            }
                            v5.ItemCardFooterTitle = React.createElement(
                                ItemCardTitle,
                                {LayoutOrder = 1, title = a1.title or ""}
                            )
                            dispatch = if a1.itemSubType then 87 else 86
                        else
                            dispatch = if not a1.creatorName then 105 else 87
                        end
                    elseif dispatch < 89 then
                        if dispatch < 88 then
                            createElement_5 = React.createElement
                            v7 = "Frame"
                            v8 = {
                                BackgroundTransparency = 1,
                                BorderSizePixel = 0,
                                LayoutOrder = 2,
                                Size = UDim2.fromScale(1, 0),
                                AutomaticSize = Enum.AutomaticSize.Y,
                            }
                            v9 = {
                                ItemCardFooterInfoLayout = React.createElement(
                                    "UIListLayout",
                                    {
                                        SortOrder = Enum.SortOrder.LayoutOrder,
                                        FillDirection = Enum.FillDirection.Horizontal,
                                        HorizontalAlignment = Enum.HorizontalAlignment.Left,
                                        Padding = UDim.new(0, u2.Gap.XXSmall),
                                    }
                                ),
                            }
                            dispatch = if not a1.itemSubType then 89 else 88
                        else
                            v10 = React.createElement(
                                Text,
                                {
                                    LayoutOrder = 1,
                                    textStyle = u2.Color.Content.Default,
                                    fontStyle = u2.Typography.BodyMedium,
                                    Text = a1.itemSubType,
                                    TextXAlignment = Enum.TextXAlignment.Left,
                                    AutomaticSize = Enum.AutomaticSize.XY,
                                    TextTruncate = Enum.TextTruncate.SplitWord,
                                }
                            )
                            dispatch = 90
                        end
                    elseif dispatch < 90 then
                        v10 = nil
                        dispatch = 90
                    elseif dispatch < 91 then
                        v9.ItemSubType = v10
                        dispatch = if not a1.itemSubType then 93 else 91
                    else
                        dispatch = if FFlagAXMISSmallUIChanges then 93 else 92
                    end
                elseif dispatch < 97 then
                    if dispatch < 94 then
                        v10 = if dispatch < 93 then
                            React.createElement(
                                Icon,
                                {
                                    name = "icons/controls/keys/period",
                                    LayoutOrder = 2,
                                    size = IconSize.Small,
                                }
                            )
                        else
                            nil
                        dispatch = 94
                    elseif dispatch < 95 then
                        v9.Spacer = v10
                        dispatch = if not a1.creatorName then 97 else 95
                    elseif dispatch < 96 then
                        dispatch = if not FFlagAXMISSmallUIChanges then 97 else 96
                    else
                        v10 = React.createElement(
                            Icon,
                            {
                                name = "icons/controls/keys/period",
                                LayoutOrder = 2,
                                size = IconSize.Small,
                            }
                        )
                        dispatch = 98
                    end
                elseif dispatch < 99 then
                    if dispatch < 98 then
                        v10 = nil
                        dispatch = 98
                    else
                        v9.Divider = v10
                        dispatch = if not a1.creatorName then 103 else 99
                    end
                elseif dispatch < 100 then
                    createElement_10 = React.createElement
                    v11 = Text
                    v12 = {
                        tag = "fill self-stretch",
                        LayoutOrder = 3,
                        textStyle = u2.Color.Content.Default,
                        fontStyle = u2.Typography.BodyMedium,
                    }
                    dispatch = if not a1.creatorHasVerifiedBadge then 101 else 100
                else
                    creatorName_2 = if dispatch < 101 then
                        ("%*%*"):format(a1.creatorName, VerifiedBadges.emoji.verified)
                    else
                        a1.creatorName
                    dispatch = 102
                end
            elseif dispatch < 112 then
                if dispatch < 107 then
                    if dispatch < 104 then
                        if dispatch < 103 then
                            v12.Text = creatorName_2
                            v12.TextXAlignment = Enum.TextXAlignment.Left
                            v12.AutomaticSize = Enum.AutomaticSize.XY
                            v12.TextTruncate = Enum.TextTruncate.SplitWord
                            v10 = createElement_10(v11, v12)
                        else
                            v10 = nil
                        end

                        dispatch = 104
                    elseif dispatch < 105 then
                        v9.CreatorName = v10
                        v6 = createElement_5(v7, v8, v9)
                        dispatch = 106
                    elseif dispatch < 106 then
                        v6 = nil
                        dispatch = 106
                    else
                        v5.ItemCardFooterInfo = v6
                        dispatch = if not a1.bundlePartsText then 108 else 107
                    end
                elseif dispatch < 109 then
                    v6 = if dispatch < 108 then
                        React.createElement(
                            "Frame",
                            {
                                LayoutOrder = 3,
                                BackgroundColor3 = u2.Color.Surface.Surface_100.Color3,
                                BackgroundTransparency = u2.Color.Surface.Surface_100.Transparency,
                                AutomaticSize = Enum.AutomaticSize.XY,
                            },
                            {
                                UICorner = React.createElement(
                                    "UICorner",
                                    {CornerRadius = UDim.new(0, u2.Radius.Small)}
                                ),
                                UIPadding = React.createElement(
                                    "UIPadding",
                                    {
                                        PaddingTop = UDim.new(0, u2.Padding.XSmall),
                                        PaddingLeft = UDim.new(0, u2.Padding.XSmall),
                                        PaddingRight = UDim.new(0, u2.Padding.XSmall),
                                        PaddingBottom = UDim.new(0, u2.Padding.XSmall),
                                    }
                                ),
                                Text = React.createElement(
                                    Text,
                                    {
                                        textStyle = u2.Color.Content.Default,
                                        fontStyle = u2.Typography.BodySmall,
                                        Text = a1.bundlePartsText,
                                        TextXAlignment = Enum.TextXAlignment.Left,
                                        AutomaticSize = Enum.AutomaticSize.XY,
                                        TextTruncate = Enum.TextTruncate.SplitWord,
                                    }
                                ),
                            }
                        )
                    else
                        nil
                    dispatch = 109
                elseif dispatch < 110 then
                    v5.BundleParts = v6
                    v2 = createElement_2(v3, v4, v5)
                    dispatch = 110
                elseif dispatch < 111 then
                    v1.TopSection = v2
                    dispatch = if FFlagAXDurablesForMIS then 115 else 111
                else
                    dispatch = if FFlagAXEnableTimedOptionsForCatalogRowCard then 115 else 112
                end
            elseif dispatch < 117 then
                if dispatch < 114 then
                    dispatch = if dispatch < 113 then
                        if not a1.priceLineContent then 115 else 113
                    else
                        if not (#a1.priceLineContent > 0) then 115 else 114
                elseif dispatch < 115 then
                    v2 = React.createElement(
                        Foundation.View,
                        {tag = "auto-xy row gap-xsmall position-bottom-left anchor-bottom-left"},
                        v21
                    )
                    dispatch = 116
                elseif dispatch < 116 then
                    v2 = nil
                    dispatch = 116
                else
                    v1.BottomPrice = v2
                    dispatch = if FFlagAXDurablesForMIS then 118 else 117
                end
            elseif dispatch < 120 then
                if dispatch < 118 then
                    dispatch = if not FFlagAXEnableTimedOptionsForCatalogRowCard then 162 else 118
                elseif dispatch < 119 then
                    dispatch = if not v22 then 162 else 119
                else
                    createElement_28 = React.createElement
                    View_7 = Foundation.View
                    v4 = {}
                    dispatch = if not FFlagAXDurables2Option then 122 else 120
                end
            elseif dispatch < 121 then
                dispatch = if not a1.hideTimedOptionSelections then 122 else 121
            else
                v5 = if dispatch < 122 then
                    "auto-x row gap-xsmall align-y-center position-bottom-left anchor-bottom-left"
                else
                    "auto-xy row gap-xsmall align-y-center position-bottom-left anchor-bottom-left"
                dispatch = 123
            end
        elseif dispatch < 143 then
            if dispatch < 133 then
                if dispatch < 128 then
                    if not (dispatch < 125) then
                        dispatch = if dispatch < 126 then
                            if not a1.timedOptions then 130 else 126
                        else
                            if dispatch < 127 then
                                if not a1.isOwned then 128 else 127
                            else
                                if not a1.expirationTime then 130 else 128
                    elseif dispatch < 124 then
                        v4.tag = v5
                        v4.Size = UDim2.fromOffset(0, u2.Size.Size_800)
                        join = Cryo.Dictionary.join
                        dispatch = if not FFlagAXDurables2Option then 130 else 124
                    else
                        dispatch = if not a1.hideTimedOptionSelections then 130 else 125
                    end
                elseif dispatch < 130 then
                    if dispatch < 129 then
                        dispatch = if a1.itemStatusInCheckout ~= nil then 130 else 129
                    else
                        v6 = {}
                        dispatch = 131
                    end
                elseif dispatch < 131 then
                    v6 = v21
                    dispatch = 131
                elseif dispatch < 132 then
                    v7 = {}
                    dispatch = if not FFlagAXDurables2Option then 133 else 132
                else
                    dispatch = if a1.hideTimedOptionSelections then 143 else 133
                end
            elseif dispatch < 138 then
                if dispatch < 135 then
                    dispatch = if dispatch < 134 then
                        if not a1.timedOptions then 143 else 134
                    else
                        if not a1.isOwned then 136 else 135
                elseif dispatch < 136 then
                    dispatch = if not a1.expirationTime then 143 else 136
                elseif dispatch < 137 then
                    createElement_29 = React.createElement
                    View_8 = Foundation.View
                    v10 = {tag = "auto-xy padding-left-small", LayoutOrder = 100}
                    v11 = {}
                    dispatch = if not a1.wearTimeSelectedOptionInList then 141 else 137
                else
                    createElement_30 = React.createElement
                    wearTimeSelectedOptionInList = a1.wearTimeSelectedOptionInList
                    v14 = {options = a1.timedOptions}
                    dispatch = if not FFlagAXDurablesForMIS then 139 else 138
                end
            elseif dispatch < 140 then
                selectedTimedOptionIndexInReducer = if dispatch < 139 then
                    a1.selectedTimedOptionIndexInReducer
                else
                    nil
                dispatch = 140
            elseif dispatch < 141 then
                v14.selectedTimedOptionIndexInReducer = selectedTimedOptionIndexInReducer

                function v14.onOptionActivated(a1_2)
                    -- Line: 456
                    -- upvalues: a1 (val), setSelectedTimedOptionPrice (ref)
                    local v1 = a1.timedOptions[a1_2]

                    if v1 then
                        if setSelectedTimedOptionPrice then
                            setSelectedTimedOptionPrice(v1.price)
                        end

                        if a1.onTimedOptionPriceChanged then
                            a1.onTimedOptionPriceChanged(v1.price, if v1.days ~= 0 then v1.days else nil)
                        end
                    end
                end

                v12 = createElement_30(wearTimeSelectedOptionInList, v14)
                dispatch = 142
            elseif dispatch < 142 then
                v12 = nil
                dispatch = 142
            else
                v11.WearTimeSelectedOptionInList = v12
                v8 = createElement_29(View_8, v10, v11)
                dispatch = 144
            end
        elseif dispatch < 153 then
            if dispatch < 148 then
                if dispatch < 145 then
                    if dispatch < 144 then
                        v8 = nil
                        dispatch = 144
                    else
                        v7.WearTimeOptions = v8
                        dispatch = if not FFlagAXDurables2Option then 151 else 145
                    end
                elseif dispatch < 146 then
                    dispatch = if not a1.offerApplied then 151 else 146
                elseif dispatch < 147 then
                    createElement_31 = React.createElement
                    Root = Foundation.Popover.Root
                    v10 = {isOpen = a1.showOfferPillTooltip or false}
                    v11 = {}
                    createElement_32 = React.createElement
                    Anchor = Foundation.Popover.Anchor
                    v14 = {LayoutOrder = 101}
                    v15 = {}
                    createElement_33 = React.createElement
                    Badge = Foundation.Badge
                    v17 = {
                        icon = {
                            name = Foundation.Enums.IconName.TagSparkle,
                            position = Foundation.Enums.IconPosition.Left,
                        },
                    }
                    offersLocalized = a1.offersLocalized
                    dispatch = if not offersLocalized then 148 else 147
                else
                    offersLocalized = a1.offersLocalized.OfferApplied
                    dispatch = 148
                end
            elseif dispatch < 150 then
                if dispatch < 149 then
                    v17.text = offersLocalized
                    v17.variant = Foundation.Enums.BadgeVariant.Neutral
                    v17.shape = Foundation.Enums.BadgeShape.Pill
                    v17.size = Foundation.Enums.BadgeSize.XSmall
                    v15.Badge = createElement_33(Badge, v17)
                    v11.Anchor = createElement_32(Anchor, v14, v15)
                    createElement_34 = React.createElement
                    Content = Foundation.Popover.Content
                    v14 = {
                        align = Foundation.Enums.PopoverAlign.Center,
                        side = Foundation.Enums.PopoverSide.Top,
                        radius = Foundation.Enums.Radius.Medium,
                        backgroundStyle = u2.Color.System.Contrast,
                    }
                    v15 = {}
                    createElement_35 = React.createElement
                    View_9 = Foundation.View
                    v17 = {tag = "col gap-xsmall auto-xy padding-x-medium padding-y-small"}
                    v18 = {}
                    createElement_36 = React.createElement
                    v19 = Text
                    v20 = {tag = "auto-xy text-title-medium text-truncate-end content-inverse-emphasis"}
                    offersLocalized_2 = a1.offersLocalized
                    dispatch = if not offersLocalized_2 then 150 else 149
                else
                    offersLocalized_2 = a1.offersLocalized.OfferAppliedTooltip
                    dispatch = 150
                end
            elseif dispatch < 151 then
                v20.Text = offersLocalized_2
                v18.TooltipText = createElement_36(v19, v20)
                v15.TooltipContent = createElement_35(View_9, v17, v18)
                v11.Content = createElement_34(Content, v14, v15)
                v8 = createElement_31(Root, v10, v11)
                dispatch = 152
            elseif dispatch < 152 then
                v8 = nil
                dispatch = 152
            else
                v7.Badge = v8
                dispatch = if FFlagAXDurables2Option then 160 else 153
            end
        elseif dispatch < 158 then
            if dispatch < 155 then
                dispatch = if dispatch < 154 then
                    if not a1.offerApplied then 160 else 154
                else
                    if not a1.timedOptions then 157 else 155
            elseif dispatch < 156 then
                dispatch = if not a1.isOwned then 160 else 156
            elseif dispatch < 157 then
                dispatch = if a1.expirationTime then 160 else 157
            else
                createElement_37 = React.createElement
                Badge_2 = Foundation.Badge
                v10 = {
                    LayoutOrder = 101,
                    icon = {
                        name = Foundation.Enums.IconName.TagSparkle,
                        position = Foundation.Enums.IconPosition.Left,
                    },
                }
                offersLocalized_3 = a1.offersLocalized
                dispatch = if not offersLocalized_3 then 159 else 158
            end
        elseif dispatch < 161 then
            if dispatch < 159 then
                offersLocalized_3 = a1.offersLocalized.OfferApplied
                dispatch = 159
            else
                if dispatch < 160 then
                    v10.text = offersLocalized_3
                    v10.variant = Foundation.Enums.BadgeVariant.Neutral
                    v10.shape = Foundation.Enums.BadgeShape.Pill
                    v10.size = Foundation.Enums.BadgeSize.XSmall
                    v8 = createElement_37(Badge_2, v10)
                else
                    v8 = nil
                end

                dispatch = 161
            end
        else
            if dispatch < 162 then
                v7.OfferAppliedBadge = v8
                v2 = createElement_28(View_7, v4, join(v6, v7))
            else
                if not (dispatch < 163) then
                    v1.BottomContent = v2
                    return (createElement(View, v25, v1))
                end

                v2 = nil
            end

            dispatch = 163
        end
    end
end