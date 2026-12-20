-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ExperienceStoreServerDrivenUi.ExperienceStoreServerDrivenUi.Navigation.navigateToLegacyGameItemPage
-- Decompile time: 4.76 ms

local ExperienceStoreServerDrivenUi = script:FindFirstAncestor("ExperienceStoreServerDrivenUi")
local Parent = ExperienceStoreServerDrivenUi.Parent
local AppPage = require(Parent.RobloxAppEnums).AppPage
local DataHydration = require(Parent.DataHydration)
local SduiCoreSystem = require(Parent.SduiCoreSystem)
local UrlBuilder = require(Parent.UrlBuilder).UrlBuilder
local SduiActionType = SduiCoreSystem.SduiActionType
local getSduiActionHandlerRegistry = SduiCoreSystem.getSduiActionHandlerRegistry
local GameItemDetailsLegacySubscriptionCreatorMissingCounter = require(ExperienceStoreServerDrivenUi.Events.GameItemDetailsLegacySubscriptionCreatorMissingCounter)
local GameItemType = require(ExperienceStoreServerDrivenUi.Utils.GameItemType)
local logCounter = require(ExperienceStoreServerDrivenUi.Utils.logCounter)
local refreshStoreForGameItem = require(ExperienceStoreServerDrivenUi.Utils.refreshStoreForGameItem)
local FFlagSduiSubscriptionCellPostPurchaseSync = (require(Parent.SharedFlags)).FFlagSduiSubscriptionCellPostPurchaseSync

local function getCreatorInfo(a1) -- Line: 24; upvalues: DataHydration (val); types: a1: string
    local v1 = DataHydration.Game.getGameInfoStore(false).getGameInfo(a1).data(false)

    if v1 ~= nil and v1.creatorType ~= nil and v1.creatorId ~= nil then
        return DataHydration.Creator.getCreatorInfoStore(false).getCreatorInfo((("%*_%*"):format(v1.creatorType, v1.creatorId))).data(false)
    end

    return nil
end

local function openSubscriptionPurchasePage(a1, a2)
    -- Line: 36
    -- upvalues: DataHydration (val), getCreatorInfo (val), logCounter (val)
    -- upvalues: GameItemDetailsLegacySubscriptionCreatorMissingCounter (val), AppPage (val)
    -- upvalues: FFlagSduiSubscriptionCellPostPurchaseSync (val)
    local itemId = a2.itemId
    local u13 = DataHydration.Game.getGameSubscriptionStore(false).getGameSubscriptionInfo(itemId).data(false)

    if u13 == nil then
        return "Subscription isn't hydrated"
    end

    if (tonumber(u13.priceInRobux) or 0) <= 0 and (tonumber(u13.priceTier) or 0) <= 0 then
        return "Subscription price isn't hydrated"
    end

    local v1 = getCreatorInfo(a2.universeId)
    local creatorName = v1 and v1.creatorName or ""

    if creatorName == "" then
        logCounter(GameItemDetailsLegacySubscriptionCreatorMissingCounter)
    end

    local v2 = tonumber(u13.imageAssetId)
    local v3 = u13.isSubscribed == true

    a1.dependencies.getNavigation().push(
        AppPage.SubscriptionPurchase,
        {
            extraProps = {
                subscriptionPurchaseProductInfo = {
                    isForSale = true,
                    name = u13.name or "",
                    description = u13.description or "",
                    iconImageAssetId = v2 or 0,
                    subscriptionPeriod = u13.periodType or "",
                    displayPrice = u13.priceDisplay or "",
                    priceInRobux = tonumber(u13.priceInRobux),
                    priceTier = tonumber(u13.priceTier) or 0,
                    subscriptionProviderName = creatorName,
                    subscriptionProviderId = a2.universeId,
                    subscriptionTargetKey = itemId,
                },
                thumbnailString = if not v2 then "" else ("rbxthumb://type=Asset&id=%*&w=420&h=420"):format(v2),
                isSubScribed = v3,
                isSubscribed = v3,
                creatorName = v1 and v1.creatorName,
                creatorVerified = v1 and v1.isVerified,
                onPurchaseSuccess = if not FFlagSduiSubscriptionCellPostPurchaseSync then
                    nil
                else
                    function() -- Line: 78; upvalues: DataHydration (upval), itemId (val), u13 (val)
                        (DataHydration.Game.getGameSubscriptionStore(false)).updateGameSubscriptionInfo(
                            itemId,
                            {isSubscribed = true, id = u13.id}
                        )
                    end,
            },
        }
    )

    return nil
end

local function openLink(a1, a2, a3)
    -- Line: 92
    -- upvalues: getSduiActionHandlerRegistry (val), SduiActionType (val), GameItemType (val), UrlBuilder (val)
    -- upvalues: refreshStoreForGameItem (val)
    local v1 = getSduiActionHandlerRegistry().getActionHandlerConfig(SduiActionType.Link)

    if v1 ~= nil and v1.handler ~= nil then
        v1.handler(
            {
                actionType = SduiActionType.Link,
                actionParams = {
                    url = if a3.itemType ~= GameItemType.GamePass then
                        UrlBuilder.economy.info.developerProduct({universeId = a3.universeId, productId = a3.itemId})
                    else
                        UrlBuilder.game.info.pass({passId = a3.itemId}),
                    onWebviewClose = function() -- Line: 107; upvalues: refreshStoreForGameItem (upval), a3 (val)
                        refreshStoreForGameItem(a3)
                    end,
                },
            },
            a2,
            a1
        )
        return nil
    end

    return "Link action isn't registered"
end

return function(a1, a2, a3)
    -- Line: 119
    -- upvalues: GameItemType (val), openSubscriptionPurchasePage (val), openLink (val)
    if a3.itemType == GameItemType.Subscription then
        return (openSubscriptionPurchasePage(a1, a3))
    end

    return (openLink(a1, a2, a3))
end