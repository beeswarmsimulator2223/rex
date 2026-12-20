-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InspectAndBuy.Components.DetailsButtons
-- Decompile time: 12.72 ms

local CorePackages = game:GetService("CorePackages")
local GuiService = game:GetService("GuiService")
local Players = game:GetService("Players")
local Parent = script.Parent.Parent
local Roact = require(CorePackages.Packages.Roact)
local RoactRodux = require(CorePackages.Packages.RoactRodux)
local Constants = require(Parent.Constants)
local UtilityFunctions = require(Parent.UtilityFunctions)
local FavoritesButton = require(Parent.Components.FavoritesButton)
local TryOnButton = require(Parent.Components.TryOnButton)
local BuyButton = require(Parent.Components.BuyButton)
local InspectAndBuyControllerBar = require(Parent.Components.InspectAndBuyControllerBar)
local GetIsFavorite = require(Parent.Selectors.GetIsFavorite)
local RobloxTranslator = require(CorePackages.Workspace.Packages.RobloxTranslator)
local tutils = require(CorePackages.Packages.tutils)
local GetFFlagIBGateUGC4ACollectibleAssetsBundles = require(Parent.Flags.GetFFlagIBGateUGC4ACollectibleAssetsBundles)
local GetFFlagIBEnableCollectiblesSystemSupport = require(Parent.Flags.GetFFlagIBEnableCollectiblesSystemSupport)
local v1 = Roact.PureComponent:extend("DetailsButtons")

local function isAnimationAsset(a1) -- Line: 35; upvalues: Constants (val)
    return Constants.AnimationAssetTypes[a1] ~= nil
end

local function getBuyText(a1, a2, a3, a4)
    -- Line: 39
    -- upvalues: GetFFlagIBEnableCollectiblesSystemSupport (val), RobloxTranslator (val), Constants (val), Players (val)
    local price = nil
    local isLimited = a1.isLimited
        or GetFFlagIBEnableCollectiblesSystemSupport() and a1.isLimitedUnique

    if a4 then
        return (RobloxTranslator:FormatByKeyForLocale(
            "InGame.InspectMenu.Action.FromResale",
            a2,
            {PRICE = tostring(a4)}
        ))
    end

    if a3 and a1.isForSale then
        return (RobloxTranslator:FormatByKeyForLocale("InGame.InspectMenu.Action.LimitReached", a2))
    end

    if a1.price ~= nil
        and a1.productType == Constants.ProductType.CollectibleItem
        and a1.isForSale then
        return a1.price
    end

    if a1.owned then
        return (RobloxTranslator:FormatByKeyForLocale("InGame.InspectMenu.Label.Owned", a2))
    end

    if isLimited then
        return (RobloxTranslator:FormatByKeyForLocale("InGame.InspectMenu.Label.Limited", a2))
    end

    if not a1.isForSale and not isLimited then
        return (RobloxTranslator:FormatByKeyForLocale("InGame.InspectMenu.Label.Offsale", a2))
    end

    if a1.isForSale then
        if a1.premiumPricing ~= nil then
            if Players.LocalPlayer.MembershipType == Enum.MembershipType.Premium then
                return a1.premiumPricing.premiumPriceInRobux
            end

            if a1.price == nil then
                return (RobloxTranslator:FormatByKeyForLocale("InGame.InspectMenu.Label.PremiumOnly", a2))
            end

            return a1.price
        end

        price = a1.price
    end

    return price
end

function v1.init(a1) -- Line: 83; upvalues: Roact (val)
    a1.tryOnButtonRef = Roact.createRef()
    a1.buyButtonRef = Roact.createRef()
    a1.favoriteButtonRef = Roact.createRef()
end

function v1.didUpdate(a1, a2) -- Line: 89; upvalues: GuiService (val)
    local detailsInformation = a1.props.detailsInformation
    local gamepadEnabled = a1.props.gamepadEnabled

    if detailsInformation.viewingDetails then
        local visible = a1.props.visible

        if gamepadEnabled and visible then
            GuiService.SelectedCoreObject = a1.favoriteButtonRef.current
        end
    elseif a1.props.assetInfo.bundlesAssetIsIn == nil
        and detailsInformation.viewingDetails
        and gamepadEnabled then
        GuiService.SelectedCoreObject = nil
    end

    local overlay = a1.props.overlay
    local overlay_2 = a2.overlay

    if gamepadEnabled
        and overlay
        and overlay.overlay == nil
        and overlay_2
        and overlay_2.overlay ~= nil then
        GuiService.SelectedCoreObject = a1.tryOnButtonRef.current
    end
end

function v1:calculateBuyStatusForLimitedItem(a2, a3, a4)
    -- Line: 113
    -- upvalues: UtilityFunctions (val), tutils (val), Players (val), getBuyText (val), Constants (val)
    local isForSale, v1
    local v2 = UtilityFunctions.isLimited2Point0_Or_LimitedCollectible(a2)
    local v3 = UtilityFunctions.isLimited1Point0(a2)
        or UtilityFunctions.isLimited1Point0_LimitedUnique(a2)
    local v4 = nil
    local collectibleLowestResalePrice_2 = nil
    local collectibleLowestAvailableResaleItemInstanceId = nil
    local collectibleLowestAvailableResaleProductId_2 = nil
    local collectibleItemId = nil

    if not v2 then
        isForSale = a2.isForSale and not a2.owned and not v3
    else
        local v5
        isForSale = a2.isForSale
        local resellableInstances = self.props.resellableInstances
        v1 = resellableInstances
            and resellableInstances[a2.collectibleItemId]
                and tutils.fieldCount(resellableInstances[a2.collectibleItemId])
        local v6 = v1

        if v6 then
            v6 = false

            if a2.collectibleQuantityLimitPerUser ~= nil then
                v6 = false

                if 0 < a2.collectibleQuantityLimitPerUser then
                    v6 = a2.collectibleQuantityLimitPerUser <= v1
                end
            end
        end

        v4 = v6
        local collectibleLowestAvailableResaleProductId = a2.collectibleLowestAvailableResaleProductId
            and a2.collectibleLowestAvailableResaleProductId ~= ""

        if not (0 < a2.remaining) then
            v5 = collectibleLowestAvailableResaleProductId and a2.collectibleLowestResalePrice
        else
            v5 = collectibleLowestAvailableResaleProductId
                and a2.collectibleLowestResalePrice < (a2.price or 0)
        end

        if not collectibleLowestAvailableResaleProductId then
            if v4 then
                isForSale = false
            end
        elseif not isForSale or v4 or v5 then
            collectibleLowestResalePrice_2 = a2.collectibleLowestResalePrice
            collectibleLowestAvailableResaleItemInstanceId = a2.collectibleLowestAvailableResaleItemInstanceId
            collectibleLowestAvailableResaleProductId_2 = a2.collectibleLowestAvailableResaleProductId
            collectibleItemId = a2.collectibleItemId
            isForSale = true
        end
    end

    if isForSale and a2.price == nil and a2.premiumPricing ~= nil then
        isForSale = Players.LocalPlayer.MembershipType == Enum.MembershipType.Premium
    end

    local v7 = getBuyText(a2, a3, v4, collectibleLowestResalePrice_2)

    if a2.price == nil or a2.owned then
        v1 = true

        if collectibleLowestResalePrice_2 == nil then
            v1 = false

            if a2.price ~= nil then
                v1 = false

                if a2.productType == Constants.ProductType.CollectibleItem then
                    v1 = isForSale
                end
            end
        end
    else
        v1 = isForSale

        if not v1 then
            v1 = true

            if collectibleLowestResalePrice_2 == nil then
                v1 = false

                if a2.price ~= nil then
                    v1 = false

                    if a2.productType == Constants.ProductType.CollectibleItem then
                        v1 = isForSale
                    end
                end
            end
        end
    end

    return {
        buyText = v7,
        showRobuxIcon = v1,
        forSale = isForSale,
        collectibleQuantityLimitReached = v4,
        collectibleLowestResalePrice = collectibleLowestResalePrice_2,
        collectibleLowestAvailableResaleItemInstanceId = collectibleLowestAvailableResaleItemInstanceId,
        collectibleLowestAvailableResaleProductId = collectibleLowestAvailableResaleProductId_2,
        collectibleItemId = collectibleItemId,
    }
end

function v1.render(a1)
    -- Line: 188
    -- upvalues: UtilityFunctions (val), Constants (val), GetFFlagIBGateUGC4ACollectibleAssetsBundles (val), Roact (val)
    -- upvalues: InspectAndBuyControllerBar (val), FavoritesButton (val), TryOnButton (val), BuyButton (val)
    local v1
    local locale = a1.props.locale
    local assetInfo = a1.props.assetInfo
    local showRobuxIcon = false
    local v2 = false
    local buyText = nil
    local forSale = nil
    local v3 = nil
    local Bundle = nil
    local assetId = nil
    local v4 = nil
    local collectibleItemId = nil
    local collectibleLowestResalePrice = nil
    local collectibleLowestAvailableResaleProductId = nil
    local collectibleLowestAvailableResaleItemInstanceId = nil

    if assetInfo then
        v4 = assetInfo.parentBundleId ~= nil and not assetInfo.isForSale

        if true then
            Bundle = Constants.ItemType.Asset
            assetId = assetInfo.assetId
        else
            v3 = UtilityFunctions.getBundleId(assetInfo)
            Bundle = Constants.ItemType.Bundle
            assetId = v3
        end

        v1 = a1:calculateBuyStatusForLimitedItem(assetInfo, locale, forSale)
        buyText = v1.buyText
        showRobuxIcon = v1.showRobuxIcon
        forSale = v1.forSale
        local collectibleQuantityLimitReached = v1.collectibleQuantityLimitReached
        collectibleLowestResalePrice = v1.collectibleLowestResalePrice
        collectibleLowestAvailableResaleProductId = v1.collectibleLowestAvailableResaleProductId
        collectibleLowestAvailableResaleItemInstanceId = v1.collectibleLowestAvailableResaleItemInstanceId
        collectibleItemId = v1.collectibleItemId
        v2 = not (Constants.AnimationAssetTypes[assetInfo.assetTypeId] ~= nil)

        if Constants.AssetTypeIdStringToHumanoidDescriptionProp[assetInfo.assetTypeId] == nil
            and Constants.AssetTypeIdToAccessoryTypeEnum[assetInfo.assetTypeId] == nil then
            v2 = false
        end
    end

    local v5 = nil

    if GetFFlagIBGateUGC4ACollectibleAssetsBundles() then
        v5 = UtilityFunctions.isUnlimitedCollectibleAsset(Bundle, assetInfo)
            or UtilityFunctions.isLimitedBundle(Bundle, assetInfo)
                or UtilityFunctions.isUnlimitedCollectibleBundle(Bundle, assetInfo)
    end

    if assetInfo then
        local v6
        collectibleItemId = assetInfo.collectibleItemId
        v1 = a1.props.assetBundles[assetInfo.assetId]
        v5 = v6 and #v1 > 1
    end

    local viewingDetails = a1.props.detailsInformation.viewingDetails
        and a1.props.gamepadEnabled
    local createElement = Roact.createElement
    local v7 = {
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 0, 51),
        Position = UDim2.new(0, 0, 1, -51),
    }
    local v8 = {
        UIListLayout = Roact.createElement(
            "UIListLayout",
            {
                Padding = UDim.new(0, 10),
                FillDirection = Enum.FillDirection.Horizontal,
                SortOrder = Enum.SortOrder.LayoutOrder,
            }
        ),
    }
    v8.ControllerBar = viewingDetails
        and Roact.createElement(
            InspectAndBuyControllerBar,
            {
                showFavorite = true,
                showTryOn = v2,
                tryingOn = a1.props.tryingOn,
                isFavorited = a1.props.isFavorited,
            }
        )
    v8.FavoriteButton = Roact.createElement(
        FavoritesButton,
        {favoriteButtonRef = a1.favoriteButtonRef}
    )
    v8.TryOnButton = Roact.createElement(
        TryOnButton,
        {
            showTryOn = v2,
            assetInfo = assetInfo,
            partOfBundleAndOffsale = v4,
            bundleId = v3,
            tryOnButtonRef = a1.tryOnButtonRef,
            localPlayerModel = a1.props.localPlayerModel,
        }
    )
    v8.TryOnFiller = Roact.createElement(
        "ImageLabel",
        {
            BackgroundTransparency = 1,
            LayoutOrder = 2,
            Image = "",
            AnchorPoint = Vector2.new(0.5, 0),
            Size = UDim2.new(0.5, -32, 0, 44),
            Visible = not v2,
            ScaleType = Enum.ScaleType.Slice,
            SliceCenter = Rect.new(5, 5, 120, 20),
        }
    )
    v8.BuyButton = if not GetFFlagIBGateUGC4ACollectibleAssetsBundles() or not v5 then
        Roact.createElement(
            BuyButton,
            {
                itemType = Bundle,
                itemId = assetId,
                showRobuxIcon = showRobuxIcon,
                forSale = forSale,
                buyText = buyText,
                buyButtonRef = a1.buyButtonRef,
                collectibleItemId = collectibleItemId,
                collectibleLowestAvailableResaleProductId = collectibleLowestAvailableResaleProductId,
                collectibleLowestAvailableResaleItemInstanceId = collectibleLowestAvailableResaleItemInstanceId,
                collectibleLowestResalePrice = collectibleLowestResalePrice,
            }
        )
    else
        nil

    return createElement("Frame", v7, v8)
end

return RoactRodux.UNSTABLE_connect2(function(a1, a2) -- Line: 315; upvalues: GetIsFavorite (val)
    local assetId = a1.detailsInformation.assetId
    local v1 = GetIsFavorite(a1)
    local v2 = {visible = a1.visible}
    local v3 = a1.assets[assetId] or {}
    v2.assetInfo = v3
    v2.assetBundles = a1.assetBundles
    v2.detailsInformation = a1.detailsInformation
    v2.bundleInfo = a1.bundles
    v2.locale = a1.locale
    v2.gamepadEnabled = a1.gamepadEnabled
    v2.isFavorited = v1
    v2.tryingOn = a1.tryingOnInfo.tryingOn
    v2.resellableInstances = a1.collectibleResellableInstances
    v2.overlay = a1.overlay

    return v2
end)(v1)