-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceInspectAndBuy.AvatarExperienceInspectAndBuy.Components.useItemCardRowProps
-- Decompile time: 21.89 ms

local AvatarExperienceInspectAndBuy = script:FindFirstAncestor("AvatarExperienceInspectAndBuy")
local Parent = AvatarExperienceInspectAndBuy.Parent
local SessionService = game:GetService("SessionService")
local Foundation = require(Parent.Foundation)
local useTokens = Foundation.Hooks.useTokens
local Localization = require(Parent.Localization)
local AXCommon = require(Parent.AXCommon)
local ItemTypeEnum = require(Parent.AvatarExperienceModel).Enums.ItemTypeEnum
local ItemCardThumbnail = require(Parent.AvatarExperienceUIKit).ItemCardComponents.ItemCardThumbnail
local WearTimeSelectedOptionInList = (require(Parent.AvatarExperienceTimedOptions)).WearTimeSelectedOptionInList
local useLocalization = Localization.Hooks.useLocalization
local React = require(Parent.React)
local useConvertedItemData = require(AvatarExperienceInspectAndBuy.Hooks.useConvertedItemData)
local useRobloxPlusUpsell = require(AvatarExperienceInspectAndBuy.Hooks.useRobloxPlusUpsell)
local getAppFeaturePolicies = require(Parent.UniversalAppPolicy).getAppFeaturePolicies

require(AvatarExperienceInspectAndBuy.Types)

local Constants = require(AvatarExperienceInspectAndBuy.Constants)
local AssetLocalizationKeys = Constants.AssetLocalizationKeys
local BundleLocalizationKeys = Constants.BundleLocalizationKeys
local PriceStatusLocalizationKeys = Constants.PriceStatusLocalizationKeys
local AvatarExperienceAnalytics = require(Parent.AvatarExperienceAnalytics)
local addUnifiedEventLogging = AvatarExperienceAnalytics.addUnifiedEventLogging
local UnifiedEventLogEnums = AvatarExperienceAnalytics.UnifiedEventLogEnums
local UnifiedLoggingSurface = require(Parent.AvatarExperienceNavigation).Enums.UnifiedLoggingSurface

require(AvatarExperienceInspectAndBuy.Enums.ViewType)

local PriceStatus = require(AvatarExperienceInspectAndBuy.Enums.PriceStatus)
local RetrievalStatus = require(Parent.Http).Enum.RetrievalStatus
local getItemThumbnailUrl = require(AvatarExperienceInspectAndBuy.Utils.getItemThumbnailUrl)
local getCatalogCardItemType = require(AvatarExperienceInspectAndBuy.Utils.getCatalogCardItemType)
local getPriceLineContent = require(AvatarExperienceInspectAndBuy.Utils.getPriceLineContent)
local getPriceInRobux = (require(AvatarExperienceInspectAndBuy.Utils.itemDetailsUtils)).getPriceInRobux
local getPriceStatus = require(AvatarExperienceInspectAndBuy.Utils.getPriceStatus)
local Cryo = require(Parent.Cryo)
local useSignalState = (require(Parent.SignalsReact)).useSignalState
local useItemSelectionStore = (require(AvatarExperienceInspectAndBuy.Contexts.ItemSelectionStoreContext)).useItemSelectionStore
local FFlagAXMarketplaceLicensingItemCards = require(Parent.AvatarExperienceFlags).FFlagAXMarketplaceLicensingItemCards
local FFlagAXIaBPlusExclusiveUpsell = (require(Parent.AvatarExperienceFlags)).FFlagAXIaBPlusExclusiveUpsell
local CatalogItemCardStatusIconTypeEnum = AXCommon.Components.CatalogItemCard.CatalogItemCardStatusIconTypeEnum

return function(a1, a2, a3, a4, a5)
    -- Line: 59
    -- upvalues: useTokens (val), useConvertedItemData (val), ItemTypeEnum (val), BundleLocalizationKeys (val)
    -- upvalues: AssetLocalizationKeys (val), Cryo (val), PriceStatusLocalizationKeys (val)
    -- upvalues: FFlagAXIaBPlusExclusiveUpsell (val), useLocalization (val), useRobloxPlusUpsell (val)
    -- upvalues: useItemSelectionStore (val), useSignalState (val), React (val), getPriceStatus (val), PriceStatus (val)
    -- upvalues: getPriceInRobux (val), getItemThumbnailUrl (val), getCatalogCardItemType (val)
    -- upvalues: CatalogItemCardStatusIconTypeEnum (val), RetrievalStatus (val), getAppFeaturePolicies (val)
    -- upvalues: Foundation (val), getPriceLineContent (val), addUnifiedEventLogging (val), UnifiedEventLogEnums (val)
    -- upvalues: UnifiedLoggingSurface (val), SessionService (val), ItemCardThumbnail (val)
    -- upvalues: FFlagAXMarketplaceLicensingItemCards (val), WearTimeSelectedOptionInList (val)
    -- types: a2: number, a4: function, a5: number
    local timedOptions
    local v1 = useTokens()
    local u9, v2 = useConvertedItemData(a1)
    local v3 = if not FFlagAXIaBPlusExclusiveUpsell then
        {}
    else
        {exclusiveWithPlus = "Feature.Avatar.BackgroundGeneration.Label.ExclusiveWithPlus"}
    local v4 = useLocalization((Cryo.Dictionary.join(if a1.itemType ~= ItemTypeEnum.Bundle then AssetLocalizationKeys else BundleLocalizationKeys, PriceStatusLocalizationKeys, v3)))
    local v5 = if not FFlagAXIaBPlusExclusiveUpsell then nil else useRobloxPlusUpsell(u9)
    local u42 = useItemSelectionStore()
    local u50 = useSignalState(u42.getItemData(a1.id))
    local v6 = {u9}
    local v7 = React.useMemo(
        function() -- Line: 84; upvalues: getPriceStatus (upval), u9 (val), PriceStatus (upval)
            return (getPriceStatus(u9)) == PriceStatus.Owned
        end,
        v6
    )
    local useEffect = React.useEffect
    local v8 = {u9, a1.id, u42}

    useEffect(
        function()
            -- Line: 92
            -- upvalues: u9 (val), getPriceInRobux (upval), getPriceStatus (upval), u42 (val), a1 (val)
            if u9 and u9.timedOptions then
                local v1 = table.clone(u9.timedOptions)
                table.insert(
                    v1,
                    {
                        days = 0,
                        selected = true,
                        price = getPriceInRobux(u9, getPriceStatus(u9)) or 0,
                    }
                )

                u42.setItemData(
                    a1.id,
                    {timedOptions = v1}
                )
            end
        end,
        v8
    )

    local useCallback = React.useCallback
    v8 = {a1.id, u50, u42}
    local v9 = useCallback(
        function(a1_2, a2) -- Line: 108; upvalues: u50 (val), u42 (val), a1 (val); types: a1_2: number, a2: number?
            if u50 and u50.timedOptions then
                local v1, v2
                local v3 = {}
                local timedOptions = u50.timedOptions
                local v4 = nil
                local v5 = nil
                local v6, v7 = a1_2, a2

                for i, j in timedOptions, v4, v5 do
                    v1 = {days = j.days, price = j.price}
                    v2 = false

                    if j.price == v6 then
                        v2 = true

                        if v7 ~= nil then
                            v2 = j.days == v7
                        end
                    end

                    v1.selected = v2
                    table.insert(v3, v1)
                end

                u42.setItemData(
                    a1.id,
                    {timedOptions = v3}
                )
            end
        end,
        v8
    )

    if not u50 then
        timedOptions = nil
    else
        timedOptions = u50.timedOptions

        if not timedOptions then
            timedOptions = nil
        end
    end

    local v10 = {timedOptions}
    v8 = React.useMemo(
        function() -- Line: 128; upvalues: timedOptions (val)
            if not timedOptions then
                return nil
            end

            for i, j in timedOptions do
                if j.selected then
                    return j.price
                end
            end

            return nil
        end,
        v10
    )

    if not u9 then
        return {}
    end

    local v11 = getItemThumbnailUrl(a1)
    v10 = v4[u9.itemSubType]
    local v12 = getCatalogCardItemType(u9.itemRestrictions)
    local v13 = if not u9.timedOptions or v7 then
        nil
    else
        {type = "icon", iconType = CatalogItemCardStatusIconTypeEnum.Durable}
    local v14 = if not FFlagAXIaBPlusExclusiveUpsell
        or v2 ~= RetrievalStatus.Done
            or not u9.isPlusExclusive
                or v7 or getAppFeaturePolicies().getDisableBlackbirdEntrypoints() then
        if v2 ~= RetrievalStatus.Done then nil else getPriceLineContent(u9, v1, v4)
    else
        {
            {
                type = "text",
                text = v4.exclusiveWithPlus,
                icon = Foundation.Enums.IconName.RobloxPlus,
            },
        }
    local v15 = if not v5 then
        nil
    else
        React.createElement(
            Foundation.Button,
            {
                testId = ("--economy-avatar-experience-button-item-row-get-roblox-plus-%*-%*-%*"):format(a3, a1.itemType, a1.id),
                text = v5.text,
                size = Foundation.Enums.InputSize.Small,
                variant = Foundation.Enums.ButtonVariant.Standard,
                onActivated = v5.onActivated,
            }
        )
    local v16 = if not u9.creator then
        nil
    else
        {
            name = u9.creator.creatorName or "",
            verified = u9.creator.creatorHasVerifiedBadge,
        }
    local u210 = React.useRef(nil)
    local useEffect_2 = React.useEffect
    local v17 = {a1.id}

    useEffect_2(
        function()
            -- Line: 187
            -- upvalues: addUnifiedEventLogging (upval), u210 (val), UnifiedEventLogEnums (upval)
            -- upvalues: UnifiedLoggingSurface (upval), a1 (val), SessionService (upval)
            addUnifiedEventLogging(
                u210,
                {
                    action = UnifiedEventLogEnums.MarketplaceUnifiedAction.UI_ELEMENT_CLICK,
                    surface = UnifiedLoggingSurface.IN_EXPERIENCE_INSPECT_BUY,
                    elementName = "CLICK_INSPECTBUY_ITEM_" .. a1.id,
                },
                {sessionTagName = SessionService:GetSessionTag("level2a")}
            )
        end,
        v17
    )

    v17 = {a4, a1}
    local v18 = React.useCallback(
        function() -- Line: 197; upvalues: a4 (val), a1 (val)
            a4(a1)
        end,
        v17
    )

    return {
        title = u9.name,
        presentationSlot = React.createElement(
            ItemCardThumbnail,
            {url = v11}
        ),
        itemSubType = v10,
        itemType = v12,
        creator = v16,
        itemLicensingInfo = if not FFlagAXMarketplaceLicensingItemCards then nil else u9.itemLicensingInfo,
        priceLineContent = v14,
        LayoutOrder = a2,
        Size = UDim2.fromOffset(a5, 0),
        headerSize = UDim2.fromOffset(a5, a5),
        footerAutomaticSize = Enum.AutomaticSize.XY,
        AutomaticSize = Enum.AutomaticSize.XY,
        onActivated = v18,
        ref = u210,
        itemStatus = v13,
        isOwned = v7,
        timedOptions = timedOptions,
        onTimedOptionPriceChanged = v9,
        selectedTimedOptionPrice = v8,
        wearTimeSelectedOptionInList = WearTimeSelectedOptionInList,
        actionButton = v15,
    }
end