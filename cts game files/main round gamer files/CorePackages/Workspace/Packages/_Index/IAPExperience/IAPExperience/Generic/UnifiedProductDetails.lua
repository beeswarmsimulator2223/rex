-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.IAPExperience.IAPExperience.Generic.UnifiedProductDetails
-- Decompile time: 26.45 ms

local Parent = script.Parent.Parent
local Parent_2 = Parent.Parent
local formatNumber = require(Parent.Utility.formatNumber)
local React = require(Parent_2.React)
local Foundation = require(Parent_2.Foundation)
local useTokens = Foundation.Hooks.useTokens
local Text = Foundation.Text
local Image = Foundation.Image
local View = Foundation.View
local Skeleton = Foundation.Skeleton
local Radius = Foundation.Enums.Radius
local VirtualItemBadgeType = require(Parent.Enums.VirtualItemBadgeType)
local ModelViewport = require(Parent.Generic.ModelViewport)
local YellowBadge = require(Parent.Generic.YellowBadge)
local LocalizationService = game:GetService("LocalizationService")
local useLocalization = require(Parent_2.Localization).Hooks.useLocalization
local useRobuxText = require(Parent.Generic.Hooks.useRobuxText)
local FFlagUnifiedPurchaseFlowMarketplaceUIImprovements = require(Parent.Parent.SharedFlags).FFlagUnifiedPurchaseFlowMarketplaceUIImprovements
local FFlagUnifiedPurchaseAddSkeleton = require(Parent.Parent.SharedFlags).FFlagUnifiedPurchaseAddSkeleton
local FFlagEnableUnifiedPurchaseFlowForDevSubs = require(Parent.Parent.SharedFlags).FFlagEnableUnifiedPurchaseFlowForDevSubs
local GetFFlagDiscountInfoForSubscriptionPurchaseModalLua = require(Parent.Parent.SharedFlags).GetFFlagDiscountInfoForSubscriptionPurchaseModalLua
local FFlagLuaAppsEnablePromptVIPServerPurchase = require(Parent.Parent.SharedFlags).FFlagLuaAppsEnablePromptVIPServerPurchase
local FFlagLuaAppAddTestIdsForArrow = require(Parent.Parent.SharedFlags).FFlagLuaAppAddTestIdsForArrow
local u80 = if not FFlagLuaAppAddTestIdsForArrow then nil else "--iap-product-details-name"
local u83 = if not FFlagLuaAppAddTestIdsForArrow then nil else "--iap-product-details-price"
local u86 = if not FFlagLuaAppAddTestIdsForArrow then nil else "--iap-product-details-icon"
local default = require(Parent_2.LoggingProtocol).default
local VirtualItemBadgeShownCounter = (require(Parent.Generic.Events.VirtualItemBadgeCounter)).VirtualItemBadgeShownCounter

local function withMaxLength(a1) -- Line: 56; types: a1: string
    if #a1 > 50 then
        return (a1:sub(1, 50)) .. "..."
    end

    return a1
end

require(Parent.ProductPurchase.PricingTypes)

return function(a1)
    -- Line: 85
    -- upvalues: GetFFlagDiscountInfoForSubscriptionPurchaseModalLua (val), useLocalization (val), useTokens (val)
    -- upvalues: FFlagUnifiedPurchaseFlowMarketplaceUIImprovements (val), useRobuxText (val)
    -- upvalues: FFlagLuaAppsEnablePromptVIPServerPurchase (val), React (val), ModelViewport (val)
    -- upvalues: FFlagUnifiedPurchaseAddSkeleton (val), Skeleton (val), Radius (val), Image (val), u86 (val)
    -- upvalues: VirtualItemBadgeType (val), YellowBadge (val), default (val), VirtualItemBadgeShownCounter (val)
    -- upvalues: View (val), Text (val), u80 (val), u83 (val), formatNumber (val), LocalizationService (val)
    -- upvalues: FFlagEnableUnifiedPurchaseFlowForDevSubs (val)
    -- types: a1: table
    local Transparency, basePriceInRobux, createElement_10, createElement_12, createElement_13, createElement_14,
        createElement_15, createElement_3, createElement_5, createElement_6, createElement_8, createElement_9,
        includePriceSuffixOnOriginal, itemDisplayPrice, itemIcon, itemName, itemPrice, priceInRobux, priceSuffix,
        u167, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22,
        v23, v24, v25, v26, v27, v28
    local dispatch = 0

    while true do
        if dispatch < 51 then
            if dispatch < 25 then
                if dispatch < 12 then
                    if dispatch < 6 then
                        if dispatch < 3 then
                            if dispatch < 1 then
                                v1 = GetFFlagDiscountInfoForSubscriptionPurchaseModalLua()
                                itemPrice = a1.itemPrice
                                dispatch = if not itemPrice then 2 else 1
                            else
                                priceInRobux = if dispatch < 2 then
                                    itemPrice.priceInRobux
                                else
                                    a1.itemRobuxCost
                                dispatch = 3
                            end
                        elseif dispatch < 4 then
                            v24 = useLocalization({Popular = "IAPExperience.RobuxUpsell.Text.PopularItem"})
                            priceSuffix = a1.priceSuffix
                            v25 = useTokens()
                            dispatch = if not a1.isPortrait then 5 else 4
                        else
                            v26 = if dispatch < 5 then 128 else 72
                            dispatch = 6
                        end
                    elseif dispatch < 9 then
                        if dispatch < 7 then
                            v27 = nil
                            dispatch = if not FFlagUnifiedPurchaseFlowMarketplaceUIImprovements then 8 else 7
                        elseif dispatch < 8 then
                            v27 = useRobuxText(priceInRobux)
                            dispatch = 8
                        else
                            v28 = useRobuxText
                            dispatch = if not itemPrice then 10 else 9
                        end
                    elseif dispatch < 10 then
                        basePriceInRobux = itemPrice.basePriceInRobux
                        dispatch = 11
                    elseif dispatch < 11 then
                        basePriceInRobux = a1.itemRobuxCost
                        dispatch = 11
                    else
                        v28 = v28(basePriceInRobux)
                        v2 = itemPrice
                        dispatch = if not v2 then 15 else 12
                    end
                elseif dispatch < 18 then
                    if dispatch < 15 then
                        if dispatch < 13 then
                            dispatch = if itemPrice.priceInRobux < itemPrice.basePriceInRobux then
                                14
                            else
                                13
                        else
                            v2 = not (dispatch < 14)
                            dispatch = 15
                        end
                    elseif dispatch < 16 then
                        dispatch = if not FFlagLuaAppsEnablePromptVIPServerPurchase then 18 else 16
                    elseif dispatch < 17 then
                        dispatch = if a1.includePriceSuffixOnOriginal == nil then 18 else 17
                    else
                        includePriceSuffixOnOriginal = a1.includePriceSuffixOnOriginal
                        dispatch = 19
                    end
                elseif dispatch < 21 then
                    if dispatch < 19 then
                        includePriceSuffixOnOriginal = v1
                        dispatch = 19
                    elseif dispatch < 20 then
                        dispatch = if not a1.isCompact then 21 else 20
                    else
                        v26 = v26 * 0.7
                        dispatch = 21
                    end
                elseif not (dispatch < 23) then
                    dispatch = if dispatch < 24 then
                        if not FFlagUnifiedPurchaseAddSkeleton then 27 else 24
                    else
                        if a1.itemIcon ~= nil then 27 else 25
                elseif dispatch < 22 then
                    dispatch = if a1.model == nil then 23 else 22
                else
                    v3 = React.createElement(
                        ModelViewport,
                        {
                            model = a1.model,
                            Position = UDim2.fromOffset(5, 5),
                            Size = UDim2.fromOffset(v26, v26),
                        }
                    )
                    dispatch = 34
                end
            elseif dispatch < 38 then
                if dispatch < 31 then
                    if dispatch < 28 then
                        if dispatch < 26 then
                            dispatch = if not a1.isLoading then 27 else 26
                        elseif dispatch < 27 then
                            v3 = React.createElement(
                                Skeleton,
                                {
                                    LayoutOrder = 1,
                                    Size = UDim2.fromOffset(v26, v26),
                                    radius = Radius.Circle,
                                }
                            )
                            dispatch = 34
                        else
                            createElement_3 = React.createElement
                            v4 = Image
                            v5 = {
                                BackgroundTransparency = 1,
                                Position = UDim2.new(0, 5, 0, 5),
                                Size = UDim2.new(0, v26, 0, v26),
                                ScaleType = Enum.ScaleType.Stretch,
                            }
                            dispatch = if not a1.itemIcon then 29 else 28
                        end
                    elseif dispatch < 29 then
                        itemIcon = a1.itemIcon
                        dispatch = 30
                    elseif dispatch < 30 then
                        itemIcon = "icons/status/imageunavailable"
                        dispatch = 30
                    else
                        v5.Image = itemIcon
                        v5.testId = u86
                        v6 = {}
                        dispatch = if not a1.itemIcon then 32 else 31
                    end
                elseif dispatch < 34 then
                    if dispatch < 32 then
                        Transparency = nil
                        dispatch = 33
                    elseif dispatch < 33 then
                        Transparency = v25.Color.Content.Default.Transparency
                        dispatch = 33
                    else
                        v6.Transparency = Transparency
                        v5.imageStyle = v6
                        v3 = createElement_3(v4, v5)
                        dispatch = 34
                    end
                elseif dispatch < 36 then
                    dispatch = if dispatch < 35 then
                        if not a1.badgeType then 37 else 35
                    else
                        if a1.badgeType ~= VirtualItemBadgeType.Popular then 37 else 36
                else
                    u167 = if dispatch < 37 then
                        React.createElement(
                            YellowBadge,
                            {LayoutOrder = 3, Icon = "icons/menu/fire_fill", Text = v24.Popular}
                        )
                    else
                        nil
                    dispatch = 38
                end
            elseif dispatch < 44 then
                if dispatch < 41 then
                    if dispatch < 39 then
                        React.useEffect(
                            function()
                                -- Line: 149
                                -- upvalues: u167 (val), default (upval), VirtualItemBadgeShownCounter (upval), a1 (val)
                                if not u167 then
                                    return
                                end

                                default:logRobloxTelemetryCounter(
                                    VirtualItemBadgeShownCounter,
                                    1,
                                    {badgeType = a1.badgeType}
                                )
                            end,
                            {}
                        )

                        dispatch = if not a1.isCompact then 40 else 39
                    else
                        v5 = if dispatch < 40 then
                            "auto-xy text-align-x-left text-wrap text-title-small content-emphasis"
                        else
                            "auto-xy text-align-x-left text-wrap text-title-medium content-emphasis"
                        dispatch = 41
                    end
                elseif dispatch < 42 then
                    dispatch = if not a1.isCompact then 43 else 42
                else
                    v6 = if dispatch < 43 then
                        "auto-xy text-align-x-left text-wrap text-title-small content-emphasis"
                    else
                        "auto-xy text-align-x-left text-wrap text-title-medium content-emphasis"
                    dispatch = 44
                end
            elseif dispatch < 47 then
                if dispatch < 45 then
                    createElement_5 = React.createElement
                    v7 = View
                    v8 = {
                        tag = "auto-y row gap-small align-y-center align-x-left",
                        LayoutOrder = a1.layoutOrder,
                        Size = UDim2.new(1, 0, 0, 0),
                    }
                    v9 = {ItemIcon = v3}
                    createElement_6 = React.createElement
                    v10 = View
                    v11 = {
                        LayoutOrder = 2,
                        tag = "col auto-y gap-small",
                        Size = UDim2.new(1, -v26 - 6, 0, 0),
                    }
                    v12 = {}
                    dispatch = if not FFlagUnifiedPurchaseAddSkeleton then 48 else 45
                else
                    dispatch = if dispatch < 46 then
                        if not a1.isLoading then 48 else 46
                    else
                        if a1.itemName ~= nil then 48 else 47
                end
            elseif dispatch < 49 then
                if dispatch < 48 then
                    v13 = React.createElement(
                        Skeleton,
                        {
                            LayoutOrder = 1,
                            tag = "position-bottom-center",
                            Size = UDim2.fromScale(1, 0.3),
                            radius = Radius.Circle,
                        }
                    )
                    dispatch = 52
                else
                    createElement_8 = React.createElement
                    v14 = Text
                    v15 = {LayoutOrder = 1, Size = UDim2.new(1, 0, 0, 0)}
                    itemName = a1.itemName
                    dispatch = if not (#itemName > 50) then 50 else 49
                end
            else
                v16 = if dispatch < 50 then (itemName:sub(1, 50)) .. "..." else itemName
                dispatch = 51
            end
        elseif dispatch < 76 then
            if dispatch < 63 then
                if dispatch < 57 then
                    if dispatch < 54 then
                        if dispatch < 52 then
                            v15.Text = v16
                            v15.tag = v5
                            v15.testId = u80
                            v13 = createElement_8(v14, v15)
                            dispatch = 52
                        elseif dispatch < 53 then
                            v12.ItemName = v13
                            v12.ItemSubtitle = a1.subtitleView
                            dispatch = if not FFlagUnifiedPurchaseAddSkeleton then 59 else 53
                        else
                            dispatch = if not a1.isLoading then 59 else 54
                        end
                    elseif dispatch < 55 then
                        dispatch = if priceInRobux ~= nil then 59 else 55
                    elseif dispatch < 56 then
                        createElement_9 = React.createElement
                        v14 = Skeleton
                        v15 = {}
                        dispatch = if not a1.subtitleView then 57 else 56
                    else
                        v16 = 3
                        dispatch = 58
                    end
                elseif dispatch < 60 then
                    if dispatch < 58 then
                        v16 = 2
                        dispatch = 58
                    elseif dispatch < 59 then
                        v15.LayoutOrder = v16
                        v15.Size = UDim2.fromScale(0.4, 0.3)
                        v15.radius = Radius.Circle
                        v13 = createElement_9(v14, v15)
                        dispatch = 101
                    else
                        createElement_10 = React.createElement
                        v14 = View
                        v15 = {}
                        dispatch = if not a1.subtitleView then 61 else 60
                    end
                elseif dispatch < 61 then
                    v16 = 3
                    dispatch = 62
                elseif dispatch < 62 then
                    v16 = 2
                    dispatch = 62
                else
                    v15.LayoutOrder = v16
                    dispatch = if not a1.isPortrait then 64 else 63
                end
            elseif dispatch < 69 then
                if dispatch < 66 then
                    if dispatch < 64 then
                        v16 = "auto-xy col gap-small align-y-center"
                        dispatch = 68
                    else
                        dispatch = if dispatch < 65 then
                            if not v1 then 67 else 65
                        else
                            if not v2 then 67 else 66
                    end
                elseif dispatch < 67 then
                    v16 = "row align-y-center gap-small auto-xy clip"
                    dispatch = 68
                elseif dispatch < 68 then
                    v16 = "auto-xy row gap-small align-y-center"
                    dispatch = 68
                else
                    v15.tag = v16
                    v16 = {}
                    dispatch = if not FFlagLuaAppsEnablePromptVIPServerPurchase then 71 else 69
                end
            elseif dispatch < 72 then
                if dispatch < 70 then
                    dispatch = if not a1.priceText then 71 else 70
                elseif dispatch < 71 then
                    v17 = React.createElement(
                        Text,
                        {
                            LayoutOrder = 1,
                            RichText = true,
                            Text = a1.priceText,
                            tag = v6,
                            testId = u83,
                        }
                    )
                    dispatch = 91
                else
                    dispatch = if not priceInRobux then 83 else 72
                end
            elseif dispatch < 74 then
                if dispatch < 73 then
                    dispatch = if not FFlagUnifiedPurchaseFlowMarketplaceUIImprovements then 78 else 73
                else
                    createElement_12 = React.createElement
                    v18 = Text
                    v19 = {LayoutOrder = 1, RichText = true}
                    v20 = v27
                    dispatch = if not priceSuffix then 76 else 74
                end
            elseif dispatch < 75 then
                dispatch = if priceSuffix == "" then 76 else 75
            else
                v21 = "" .. priceSuffix
                dispatch = 77
            end
        elseif dispatch < 89 then
            if dispatch < 82 then
                if dispatch < 79 then
                    if dispatch < 77 then
                        v21 = ""
                        dispatch = 77
                    elseif dispatch < 78 then
                        v19.Text = v20 .. v21
                        v19.tag = v6
                        v19.testId = u83
                        v17 = createElement_12(v18, v19)
                        dispatch = 91
                    else
                        createElement_13 = React.createElement
                        v18 = Text
                        v19 = {
                            LayoutOrder = 1,
                            tag = "auto-xy text-align-x-left text-wrap text-title-medium content-emphasis",
                        }
                        v20 = utf8.char(57346)
                        v21 = " "
                        v22 = formatNumber(LocalizationService.RobloxLocaleId, priceInRobux)
                        dispatch = if not priceSuffix then 81 else 79
                    end
                elseif dispatch < 80 then
                    dispatch = if priceSuffix == "" then 81 else 80
                else
                    v23 = if dispatch < 81 then "" .. priceSuffix else ""
                    dispatch = 82
                end
            elseif dispatch < 85 then
                if dispatch < 83 then
                    v19.Text = v20 .. v21 .. v22 .. v23
                    v19.testId = u83
                    v17 = createElement_13(v18, v19)
                    dispatch = 91
                else
                    dispatch = if dispatch < 84 then
                        if not FFlagEnableUnifiedPurchaseFlowForDevSubs then 90 else 84
                    else
                        if not a1.itemDisplayPrice then 90 else 85
                end
            elseif dispatch < 87 then
                if dispatch < 86 then
                    createElement_14 = React.createElement
                    v18 = Text
                    v19 = {LayoutOrder = 1}
                    itemDisplayPrice = a1.itemDisplayPrice
                    dispatch = if not priceSuffix then 88 else 86
                else
                    dispatch = if priceSuffix == "" then 88 else 87
                end
            else
                v21 = if dispatch < 88 then "" .. priceSuffix else ""
                dispatch = 89
            end
        elseif dispatch < 95 then
            if dispatch < 92 then
                if dispatch < 90 then
                    v19.Text = itemDisplayPrice .. v21
                    v19.tag = v6
                    v19.testId = u83
                    v17 = createElement_14(v18, v19)
                    dispatch = 91
                elseif dispatch < 91 then
                    v17 = nil
                    dispatch = 91
                else
                    v16.ItemCost = v17
                    dispatch = if not v2 then 99 else 92
                end
            elseif dispatch < 93 then
                dispatch = if not v28 then 99 else 93
            elseif dispatch < 94 then
                createElement_15 = React.createElement
                v18 = Text
                v19 = {
                    LayoutOrder = 2,
                    tag = "auto-xy text-align-x-left text-wrap text-body-small content-default",
                    RichText = true,
                }
                v20 = "<s>"
                v21 = v28
                dispatch = if not includePriceSuffixOnOriginal then 97 else 94
            else
                dispatch = if not priceSuffix then 97 else 95
            end
        elseif dispatch < 98 then
            if dispatch < 96 then
                dispatch = if priceSuffix == "" then 97 else 96
            else
                v22 = if dispatch < 97 then priceSuffix else ""
                dispatch = 98
            end
        elseif not (dispatch < 100) then
            if not (dispatch < 101) then
                v12.ItemDetails = v13
                v9.ItemDetailsFrame = createElement_6(v10, v11, v12)

                return createElement_5(v7, v8, v9)
            end

            v16.OriginalPrice = v17
            v16.ItemBadge = u167
            v13 = createElement_10(v14, v15, v16)
            dispatch = 101
        else
            if dispatch < 99 then
                v19.Text = v20 .. v21 .. v22 .. "</s>"
                v17 = createElement_15(v18, v19)
            else
                v17 = nil
            end

            dispatch = 100
        end
    end
end