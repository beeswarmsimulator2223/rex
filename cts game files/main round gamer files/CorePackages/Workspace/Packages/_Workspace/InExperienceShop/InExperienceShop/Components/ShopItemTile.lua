-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceShop.InExperienceShop.Components.ShopItemTile
-- Decompile time: 25.98 ms

local InExperienceShop = script:FindFirstAncestor("InExperienceShop")
local Parent = InExperienceShop.Parent
local SessionService = game:GetService("SessionService")
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local SignalsReact = require(Parent.SignalsReact)
local View = Foundation.View
local Text = Foundation.Text
local Image = Foundation.Image
local Icon = Foundation.Icon
local Enums = Foundation.Enums
local Badge = Foundation.Badge
local useTokens = Foundation.Hooks.useTokens
local IconSize = Enums.IconSize
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local ShopItemFooter = require(InExperienceShop.Components.ShopItemFooter)
local useGamePassTrialRedemption = require(InExperienceShop.Hooks.useGamePassTrialRedemption)
local getInExperienceShopStore = require(InExperienceShop.Stores.getInExperienceShopStore)
local toUnifiedCategoryId = require(InExperienceShop.Analytics.toUnifiedCategoryId)
local SHOP_ITEM_MEDIA_HEIGHT_SCALE = require(InExperienceShop.Components.computeShopRowTileWidths).SHOP_ITEM_MEDIA_HEIGHT_SCALE
local FFlagEnableCategoryLoggingInShop = require(InExperienceShop.Flags.FFlagEnableCategoryLoggingInShop)
local FFlagCategoryLoggingInShopPurchase = require(InExperienceShop.Flags.FFlagCategoryLoggingInShopPurchase)
local FFlagEnableDiscountOnInShopTile = require(InExperienceShop.Flags.FFlagEnableDiscountOnInShopTile)
local FFlagLuaAppEnableGamePassFreeTrials = require(InExperienceShop.Flags.FFlagLuaAppEnableGamePassFreeTrials)
local FFlagUseOverMediaOnAllFreeTrialBadges = require(InExperienceShop.Flags.FFlagUseOverMediaOnAllFreeTrialBadges)
local FoundationBadgeOverMediaAdaptive = Foundation.Utility.Flags.FoundationBadgeOverMediaAdaptive
local FFlagEnableFreeTrialTopBarChip = require(InExperienceShop.Flags.FFlagEnableFreeTrialTopBarChip)
local FFlagEnableGamePassTrialUnifiedLogging = require(InExperienceShop.Flags.FFlagEnableGamePassTrialUnifiedLogging)
local getIconRichText = Foundation.Utility.getIconRichText
local formatPrice = if not FFlagEnableDiscountOnInShopTile then
    nil
else
    require(InExperienceShop.Utils.formatPrice)

require(InExperienceShop.Types)

local Constants = require(InExperienceShop.Constants)
local u100 = {
    freeTrial = "Feature.InExperienceShop.Label.FreeTrial",
    trial = "Feature.InExperienceShop.Label.Trial",
    active = "Feature.InExperienceShop.Label.Active",
    keepIt = "Feature.InExperienceShop.Label.KeepIt",
}

local function TrialBadge(a1)
    -- Line: 80
    -- upvalues: useLocalization (val), u100 (val), useTokens (val), FFlagUseOverMediaOnAllFreeTrialBadges (val)
    -- upvalues: Enums (val), FoundationBadgeOverMediaAdaptive (val), React (val), Badge (val)
    -- types: a1: table
    local v1 = useLocalization(u100)
    local v2 = useTokens()

    return React.createElement(
        Badge,
        {
            testId = "ShopItemTile-TrialBadge",
            text = if a1.freeTrialStatus ~= "active" then
                if a1.freeTrialStatus ~= "redeemed" then v1.trial else v1.keepIt
            else
                v1.active,
            variant = if FFlagUseOverMediaOnAllFreeTrialBadges then
                if not FoundationBadgeOverMediaAdaptive then
                    Enums.BadgeVariant.OverMedia
                else
                    Enums.BadgeVariant.OverMediaWhite
            else
                if a1.freeTrialStatus ~= "active" then
                    if not FoundationBadgeOverMediaAdaptive then
                        Enums.BadgeVariant.OverMedia
                    else
                        Enums.BadgeVariant.OverMediaWhite
                else
                    Enums.BadgeVariant.Emphasis,
            size = Enums.BadgeSize.Small,
            Position = UDim2.fromOffset(v2.Gap.Small, v2.Gap.Small),
        }
    )
end

local function FreeTrialLabel(a1)
    -- Line: 103
    -- upvalues: useLocalization (val), u100 (val), useTokens (val), React (val), Text (val)
    -- types: a1: table
    return React.createElement(
        Text,
        {
            tag = "auto-xy",
            fontStyle = (useTokens()).Typography.BodyMedium,
            Text = (useLocalization(u100)).freeTrial,
            LayoutOrder = a1.LayoutOrder,
        }
    )
end

return React.memo(function(a1)
    -- Line: 115
    -- upvalues: SignalsReact (val), getInExperienceShopStore (val), React (val)
    -- upvalues: FFlagLuaAppEnableGamePassFreeTrials (val), FFlagEnableGamePassTrialUnifiedLogging (val), Parent (val)
    -- upvalues: InExperienceShop (val), toUnifiedCategoryId (val), FFlagEnableCategoryLoggingInShop (val)
    -- upvalues: SessionService (val), FFlagCategoryLoggingInShopPurchase (val), useGamePassTrialRedemption (val)
    -- upvalues: FFlagEnableFreeTrialTopBarChip (val), FFlagEnableDiscountOnInShopTile (val), formatPrice (val)
    -- upvalues: View (val), SHOP_ITEM_MEDIA_HEIGHT_SCALE (val), Image (val), TrialBadge (val), Text (val)
    -- upvalues: FreeTrialLabel (val), Icon (val), Constants (val), IconSize (val), getIconRichText (val), Enums (val)
    -- upvalues: ShopItemFooter (val)
    -- types: a1: table
    local v1, v2
    local u4 = SignalsReact.useSignalState(getInExperienceShopStore)
    local u8 = React.useRef(nil)
    local v3 = SignalsReact.useSignalState(function(a1_2) -- Line: 122; upvalues: u4 (val), a1 (val)
        return (u4.getOwnership(a1_2))[a1.itemId]
    end)
    local useEffect = React.useEffect
    local v4 = {a1.itemId, a1.itemType, u4.fetchGamePassOwnership}

    useEffect(
        function() -- Line: 126; upvalues: a1 (val), u4 (val)
            if a1.itemType == "GamePass" then
                u4.fetchGamePassOwnership(a1.itemId)
            end
        end,
        v4
    )

    local v5 = SignalsReact.useSignalState(function(a1_2)
        -- Line: 132
        -- upvalues: u4 (val), FFlagLuaAppEnableGamePassFreeTrials (upval), a1 (val)
        local available = (u4.getTrialAvailabilities(a1_2)).available

        if FFlagLuaAppEnableGamePassFreeTrials and a1.itemType == "GamePass" then
            return available[a1.itemId] == true
        end

        return false
    end)
    local v6 = FFlagLuaAppEnableGamePassFreeTrials and v5 and not v3
    v4 = if not FFlagLuaAppEnableGamePassFreeTrials then
        false
    else
        SignalsReact.useSignalState(function(a1_2) -- Line: 145; upvalues: u4 (val), a1 (val)
            local active = (u4.getTrialAvailabilities(a1_2)).active

            if a1.itemType ~= "GamePass" then
                return false
            end

            return active[a1.itemId] == true
        end)
    local v7 = if not FFlagLuaAppEnableGamePassFreeTrials then
        false
    else
        SignalsReact.useSignalState(function(a1_2) -- Line: 155; upvalues: u4 (val), a1 (val)
            local redeemed = u4.getTrialAvailabilities(a1_2).redeemed

            if a1.itemType == "GamePass" and redeemed ~= nil then
                return redeemed[a1.itemId] ~= nil
            end

            return false
        end)
    local v8 = if not v6 then
        if not v4 then
            if not v7 then nil else "redeemed"
        else
            if v3 then if not v7 then nil else "redeemed" else "active"
    else
        "available"
    local u67 = if not FFlagEnableGamePassTrialUnifiedLogging then
        nil
    else
        if a1.itemType == "GamePass" then
            if v8 ~= "available" then
                if v8 ~= "active" then if v8 ~= "redeemed" then "unavailable" else "Redeemed" else "Active"
            else
                "available"
        else
            nil
    local u81 = if not FFlagEnableGamePassTrialUnifiedLogging then
        "settled"
    else
        SignalsReact.useSignalState(function(a1_2) -- Line: 176; upvalues: u4 (val), a1 (val)
            local v1 = u4.getTrialAvailabilityPhase(a1_2)

            if a1.itemType == "GamePass" then
                return v1
            end

            return "settled"
        end)

    if u67 ~= nil then
        v1 = {shopPageType = a1.shopPageType}
        v1.universeId = if a1.universeId == nil then nil else tonumber(a1.universeId)
        v1.trialStatus = u67
    else
        v1 = nil
    end

    local useEffect_2 = React.useEffect
    local v9 = {
        a1.itemId,
        a1.itemType,
        a1.universeId,
        a1.categoryId,
        a1.gridPositionRow,
        a1.gridPositionColumn,
        if not FFlagEnableCategoryLoggingInShop then nil else a1.categoryType,
        if not FFlagEnableCategoryLoggingInShop then nil else a1.stableCategoryId,
        if not FFlagEnableCategoryLoggingInShop then nil else a1.categoryGroup,
        if not FFlagEnableCategoryLoggingInShop then nil else a1.categoryName,
        if not FFlagEnableGamePassTrialUnifiedLogging then nil else u81,
        if not FFlagEnableGamePassTrialUnifiedLogging then nil else u67,
        if not FFlagEnableGamePassTrialUnifiedLogging then nil else a1.price,
    }

    useEffect_2(
        function()
            -- Line: 192
            -- upvalues: FFlagEnableGamePassTrialUnifiedLogging (upval), a1 (val), u81 (val), Parent (upval)
            -- upvalues: InExperienceShop (upval), toUnifiedCategoryId (upval), FFlagEnableCategoryLoggingInShop (upval)
            -- upvalues: u67 (val), u8 (val), SessionService (upval)
            if FFlagEnableGamePassTrialUnifiedLogging and a1.itemType == "GamePass" and u81 ~= "settled" then
                return
            end

            task.defer(function()
                -- Line: 202
                -- upvalues: Parent (upval), InExperienceShop (upval), a1 (upval), toUnifiedCategoryId (upval)
                -- upvalues: FFlagEnableCategoryLoggingInShop (upval), FFlagEnableGamePassTrialUnifiedLogging (upval)
                -- upvalues: u67 (upval), u8 (upval), SessionService (upval)
                local AvatarExperienceAnalytics = require(Parent.AvatarExperienceAnalytics)
                local addUnifiedEventLogging = AvatarExperienceAnalytics.addUnifiedEventLogging
                local v1 = require(InExperienceShop.Utils.mapShopItemTypeToUnifiedItemType)(a1.itemType)

                if v1 == nil then
                    return
                end

                local FFlagAXUnifiedEventStrictPayloads = AvatarExperienceAnalytics.Flags.FFlagAXUnifiedEventStrictPayloads
                local v2 = {}
                local GameId = if a1.universeId == nil then
                    game.GameId
                else
                    tonumber(a1.universeId)
                v2.universeId = GameId
                v2.itemId = a1.itemId
                v2.itemType = v1
                local categoryId = if not FFlagAXUnifiedEventStrictPayloads then
                    a1.categoryId
                else
                    toUnifiedCategoryId(a1.categoryId)
                v2.categoryId = categoryId
                v2.gridPositionRow = a1.gridPositionRow
                v2.gridPositionColumn = a1.gridPositionColumn
                v2.categoryType = if not FFlagEnableCategoryLoggingInShop then nil else a1.categoryType
                v2.stableCategoryId = if not FFlagEnableCategoryLoggingInShop then
                    nil
                else
                    a1.stableCategoryId
                v2.categoryGroup = if not FFlagEnableCategoryLoggingInShop then nil else a1.categoryGroup
                v2.categoryName = if not FFlagEnableCategoryLoggingInShop then nil else a1.categoryName

                if FFlagEnableGamePassTrialUnifiedLogging and a1.itemType == "GamePass" then
                    v2.trialStatus = u67
                    local v3 = if u67 ~= "available" then
                        if u67 ~= "Redeemed" then
                            if u67 ~= "Active" then
                                nil
                            else
                                if a1.price == nil then "active_badge" else "active_badge,price"
                        else
                            if a1.price == nil then "trialed_badge" else "trialed_badge,price"
                    else
                        "try_button,trial_badge,free_trial_text"

                    if v3 ~= nil then
                        v2.elementMetadata = (game:GetService("HttpService")):JSONEncode({elementsShown = v3})
                    elseif u8.current ~= nil then
                        local UnifiedEventLogConstants = AvatarExperienceAnalytics.UnifiedEventLogConstants
                        u8.current:SetAttribute(UnifiedEventLogConstants.ATTRIBUTE_PREFIX .. "elementMetadata", nil)
                    end
                end

                addUnifiedEventLogging(
                    u8,
                    v2,
                    {sessionTagName = SessionService:GetSessionTag("level2a")}
                )
            end)
        end,
        v9
    )

    local onItemActivated = a1.onItemActivated
    local itemType = a1.itemType
    local useCallback = React.useCallback
    local v10 = {a1.itemId, itemType, onItemActivated}
    v9 = useCallback(
        function() -- Line: 282; upvalues: onItemActivated (val), a1 (val), itemType (val)
            if onItemActivated then
                onItemActivated(a1.itemId, itemType)
            end
        end,
        v10
    )
    local v11 = nil

    if FFlagCategoryLoggingInShopPurchase then
        v10 = {
            categoryGroup = a1.categoryGroup,
            categoryPosition = a1.categoryId,
            gridPositionRow = a1.gridPositionRow,
            gridPositionColumn = a1.gridPositionColumn,
            categoryName = a1.categoryName,
            stableCategoryId = a1.stableCategoryId,
        }

        if v10.categoryGroup ~= nil
            or v10.categoryPosition ~= nil
            or v10.gridPositionRow ~= nil
            or v10.gridPositionColumn ~= nil
            or v10.categoryName ~= nil
            or v10.stableCategoryId ~= nil then
            v11 = v10
        end
    end

    v10 = useGamePassTrialRedemption(
        a1.itemId,
        {
            shopPageType = a1.shopPageType,
            categoryLocation = v11,
            universeId = if v1 == nil then nil else v1.universeId,
            trialStatus = if v1 == nil then nil else v1.trialStatus,
        },
        if not FFlagEnableFreeTrialTopBarChip then nil else a1.thumbnail
    )
    local v12 = FFlagEnableDiscountOnInShopTile

    if v12 then
        v12 = false

        if a1.userBasePriceInRobux ~= nil then
            v12 = false

            if a1.price ~= nil then
                v12 = a1.price < a1.userBasePriceInRobux
            end
        end
    end

    local v13 = if not v12 then
        nil
    else
        if not formatPrice then nil else formatPrice(a1.userBasePriceInRobux)
    local v14 = if not v12 then nil else if not formatPrice then nil else formatPrice(a1.price)

    if FFlagEnableGamePassTrialUnifiedLogging and a1.itemType == "GamePass" and u81 ~= "settled" then
        return React.createElement(
            View,
            {
                tag = "col fill size-full-0 auto-y radius-medium clip bg-shift-200",
                testId = "ShopItemTile-TrialLoading",
                LayoutOrder = a1.LayoutOrder,
            },
            {
                Media = React.createElement(
                    View,
                    {
                        tag = "radius-medium bg-shift-200",
                        LayoutOrder = 1,
                        Size = UDim2.fromScale(1, SHOP_ITEM_MEDIA_HEIGHT_SCALE),
                        SizeConstraint = Enum.SizeConstraint.RelativeXX,
                    }
                ),
                TileContent = React.createElement(
                    View,
                    {tag = "col gap-medium size-full-0 auto-y padding-medium", LayoutOrder = 2},
                    {
                        Title = React.createElement(
                            View,
                            {
                                tag = "radius-small bg-shift-200",
                                LayoutOrder = 1,
                                Size = UDim2.new(1, 0, 0, 16),
                            }
                        ),
                        Price = React.createElement(
                            View,
                            {
                                tag = "radius-small bg-shift-200",
                                LayoutOrder = 2,
                                Size = UDim2.new(0.4, 0, 0, 12),
                            }
                        ),
                        Button = React.createElement(
                            View,
                            {
                                tag = "radius-small bg-shift-200",
                                LayoutOrder = 3,
                                Size = UDim2.new(1, 0, 0, 28),
                            }
                        ),
                    }
                ),
            }
        )
    end

    local createElement_7 = React.createElement
    local v15 = {
        tag = "col fill size-full-0 auto-y radius-medium clip bg-shift-200",
        LayoutOrder = a1.LayoutOrder,
    }
    v15.onActivated = if not onItemActivated then nil else v9
    v15.ref = u8
    local v16 = {
        Media = React.createElement(
            Image,
            {
                tag = "radius-medium bg-shift-200",
                testId = "ShopItemTile-Thumbnail",
                LayoutOrder = 1,
                Size = UDim2.fromScale(1, SHOP_ITEM_MEDIA_HEIGHT_SCALE),
                SizeConstraint = Enum.SizeConstraint.RelativeXX,
                Image = a1.thumbnail,
                ScaleType = Enum.ScaleType.Fit,
            },
            {
                TrialBadge = if v8 == nil then nil else React.createElement(
                    TrialBadge,
                    {freeTrialStatus = v8}
                ),
            }
        ),
    }
    local createElement_10 = React.createElement
    local v17 = {}
    local createElement_11 = React.createElement
    local v18 = {
        Title = React.createElement(
            Text,
            {
                tag = "size-full-0 auto-y text-title-medium text-align-x-left text-truncate-end content-emphasis",
                LayoutOrder = 1,
                Text = a1.name,
            }
        ),
    }
    v18.FreeTrialLabel = if not v6 then nil else React.createElement(
        FreeTrialLabel,
        {LayoutOrder = 2}
    )

    if not a1.price or v6 then
        v2 = nil
    elseif not FFlagEnableDiscountOnInShopTile then
        v2 = React.createElement(
            View,
            {tag = "row align-y-center gap-xsmall auto-xy", LayoutOrder = 2},
            {
                RobuxIcon = React.createElement(
                    Icon,
                    {LayoutOrder = 1, name = Constants.ROBUX_ICON, size = IconSize.Small}
                ),
                PriceLabel = React.createElement(
                    Text,
                    {
                        tag = "auto-xy text-body-medium text-truncate-end content-default",
                        LayoutOrder = 2,
                        Text = tostring(a1.price),
                    }
                ),
            }
        )
    else
        local createElement_13 = React.createElement
        local v19 = {
            SalePrice = React.createElement(
                View,
                {tag = "row align-y-center gap-xsmall auto-xy", LayoutOrder = 1},
                {
                    SaleRobuxIcon = React.createElement(
                        Icon,
                        {
                            LayoutOrder = 1,
                            name = Constants.ROBUX_ICON,
                            size = IconSize.Small,
                        }
                    ),
                    SalePriceLabel = React.createElement(
                        Text,
                        {
                            tag = "auto-xy text-body-medium text-truncate-end content-emphasis",
                            LayoutOrder = 2,
                            Text = v14 or tostring(a1.price),
                        }
                    ),
                }
            ),
        }
        v19.OriginalPrice = if not v12 or not v13 then
            nil
        else
            React.createElement(
                Text,
                {
                    tag = "auto-xy text-body-small text-truncate-end content-default",
                    RichText = true,
                    LayoutOrder = 2,
                    Text = "<s>" .. (getIconRichText(Enums.IconName.Robux)) .. " " .. v13 .. "</s>",
                }
            )
        v2 = createElement_13(
            View,
            {tag = "row align-y-center gap-xsmall auto-xy", LayoutOrder = 2},
            v19
        )
    end

    v18.Metadata = v2
    v17.ContentHeader = createElement_11(
        View,
        {tag = "col size-full-0 auto-y", LayoutOrder = 1},
        v18
    )
    v17.Footer = React.createElement(
        ShopItemFooter,
        {
            LayoutOrder = 2,
            itemId = a1.itemId,
            itemType = a1.itemType,
            isOwned = v3,
            showTry = v5,
            isActionLoading = v10.isActionLoading,
            isActionDisabled = v10.isActionDisabled,
            onTryActivated = v10.onTryActivated,
            price = a1.price,
            shopPageType = a1.shopPageType,
            purchaseCategoryLocation = v11,
        }
    )
    v16.TileContent = createElement_10(
        View,
        {tag = "col gap-medium size-full-0 auto-y padding-medium", LayoutOrder = 2},
        v17
    )

    return createElement_7(View, v15, v16)
end)