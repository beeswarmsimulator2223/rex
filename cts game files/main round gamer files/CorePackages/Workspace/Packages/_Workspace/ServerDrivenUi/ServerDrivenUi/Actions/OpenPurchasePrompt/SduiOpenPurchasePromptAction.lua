-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ServerDrivenUi.ServerDrivenUi.Actions.OpenPurchasePrompt.SduiOpenPurchasePromptAction
-- Decompile time: 49.00 ms

local Parent = script:FindFirstAncestor("OpenPurchasePrompt"):FindFirstAncestor("ServerDrivenUi").Parent
local SduiCoreSystem = require(Parent.SduiCoreSystem)
local SduiErrorType = SduiCoreSystem.SduiErrors.SduiErrorType
local SduiActionType = SduiCoreSystem.SduiActionType
local SetCentralOverlay = require(Parent.CentralOverlay).Actions.SetCentralOverlay
local CloseCentralOverlay = require(Parent.CentralOverlay).Thunks.CloseCentralOverlay
local CentralOverlayType = require(Parent.RobloxAppEnums).CentralOverlayType
local DataHydration = require(Parent.DataHydration)
local Promise = require(Parent.Promise)
local TimeToInteractiveTracker = require(Parent.TimeToInteractiveTracker).TimeToInteractiveTracker
local PurchasePromptLite = require(Parent.PurchasePromptLite)
local ProductPurchaseSurface = PurchasePromptLite.Enums.ProductPurchaseSurface
local ProductKind = PurchasePromptLite.Enums.ProductKind
local sduiReportGamePlayIntent = require(Parent.SduiSharedContent).sduiReportGamePlayIntent
local SharedFlags = require(Parent.SharedFlags)
local FFlagEnableSearchGameItemOwnershipUpdate = SharedFlags.FFlagEnableSearchGameItemOwnershipUpdate
local FFlagAppIaHomeCampaignSubTab = SharedFlags.FFlagAppIaHomeCampaignSubTab
local FFlagEnableCampaignGameItemPurchaseLocation = SharedFlags.FFlagEnableCampaignGameItemPurchaseLocation
local FFlagEnableEdpPreviewPurchaseSurface = SharedFlags.FFlagEnableEdpPreviewPurchaseSurface
local FFlagEnableExperienceStorePurchaseSurface = SharedFlags.FFlagEnableExperienceStorePurchaseSurface
local FFlagEnableGameItemDetailsSdui = SharedFlags.FFlagEnableGameItemDetailsSdui
local ExperienceService = game:GetService("ExperienceService")
local Players = game:GetService("Players")
local HttpService = game:GetService("HttpService")
local u80 = game:DefineFastFlag("EnableJoinAfterBuyFromEDP", false)

local function mapPriceDiscountDetails(a1) -- Line: 46; types: a1: table?
    if a1 ~= nil and #a1 ~= 0 then
        local v1 = {}

        for i, j in a1 do
            table.insert(
                v1,
                {
                    Type = j.type,
                    AmountInRobux = j.amountInRobux,
                    Percent = j.percent,
                }
            )
        end

        return v1
    end

    return nil
end

local function buildFetchProductInfo(a1, a2)
    -- Line: 61
    -- upvalues: Promise (val), mapPriceDiscountDetails (val)
    -- types: a1: table?, a2: string?
    if a1 == nil then
        return nil
    end

    return function() -- Line: 65; upvalues: Promise (upval), a1 (val), a2 (val), mapPriceDiscountDetails (upval)
        local resolve = Promise.resolve
        local v1 = {
            ProductId = a1.productId,
            TargetId = a1.targetId,
            Name = a1.productName,
            Description = a1.description,
            PriceInRobux = a1.priceInRobux,
            IsForSale = if a1.isForSale == nil then true else a1.isForSale,
        }
        local productType = a1.productType or a2
        v1.ProductType = productType
        v1.ImageUrl = a1.imageUrl
        v1.DisplayPrice = a1.displayPrice
        v1.IconImageAssetId = a1.iconImageAssetId
        v1.BasePriceInRobux = a1.basePriceInRobux
        v1.PriceDiscountDetails = mapPriceDiscountDetails(a1.priceDiscountDetails)

        return resolve(v1)
    end
end

local function isExperienceStoreSurface(a1) -- Line: 85; upvalues: ProductPurchaseSurface (val); types: a1: string?
    local v1 = true

    if a1 ~= ProductPurchaseSurface.EDP then
        v1 = a1 == ProductPurchaseSurface.ExperienceStore
    end

    return v1
end

local function buildOnPurchaseSuccess(a1, a2, a3, a4)
    -- Line: 89
    -- upvalues: ProductKind (val), ProductPurchaseSurface (val), FFlagEnableSearchGameItemOwnershipUpdate (val)
    -- upvalues: FFlagAppIaHomeCampaignSubTab (val), FFlagEnableEdpPreviewPurchaseSurface (val)
    -- upvalues: FFlagEnableGameItemDetailsSdui (val), DataHydration (val), Players (val)
    -- types: a1: string?, a2: string?, a3: string?, a4: string?
    local v1

    if not a3 then
        return nil
    end

    if a2 ~= ProductKind.Gamepass then
        if a2 == ProductKind.DeveloperSubscription then
            v1 = true

            if a1 ~= ProductPurchaseSurface.EDP then
                v1 = a1 == ProductPurchaseSurface.ExperienceStore
            end

            if v1 then
                return function() -- Line: 118; upvalues: DataHydration (upval), a3 (val)
                    DataHydration.Game.getGameSubscriptionStore(false).updateGameSubscriptionInfo(
                        a3,
                        {isSubscribed = true}
                    )
                end
            end

            if FFlagEnableGameItemDetailsSdui and a1 == ProductPurchaseSurface.GameItemDetailsPage then
                return function() -- Line: 118; upvalues: DataHydration (upval), a3 (val)
                    DataHydration.Game.getGameSubscriptionStore(false).updateGameSubscriptionInfo(
                        a3,
                        {isSubscribed = true}
                    )
                end
            end

            if a2 == ProductKind.Product and a4 then
                v1 = true

                if a1 ~= ProductPurchaseSurface.EDP then
                    v1 = a1 == ProductPurchaseSurface.ExperienceStore
                end

                if not v1 and a1 ~= ProductPurchaseSurface.HomePageGameItemShop then
                    if FFlagEnableSearchGameItemOwnershipUpdate
                        and a1 == ProductPurchaseSurface.SearchPageGameItemShop then
                        return function() -- Line: 141; upvalues: Players (upval), DataHydration (upval), a4 (val)
                            local LocalPlayer = Players.LocalPlayer
                            local UserId = LocalPlayer and LocalPlayer.UserId

                            if UserId == nil then
                                return
                            end

                            ;(DataHydration.Game.getGameDeveloperProductStore(false)).fetchStatuses(tostring(UserId), (tostring(a4)))
                        end
                    end

                    if FFlagAppIaHomeCampaignSubTab
                        and a1 == ProductPurchaseSurface.CampaignPageGameItemShop then
                        return function() -- Line: 141; upvalues: Players (upval), DataHydration (upval), a4 (val)
                            local LocalPlayer = Players.LocalPlayer
                            local UserId = LocalPlayer and LocalPlayer.UserId

                            if UserId == nil then
                                return
                            end

                            ;(DataHydration.Game.getGameDeveloperProductStore(false)).fetchStatuses(tostring(UserId), (tostring(a4)))
                        end
                    end

                    if FFlagEnableEdpPreviewPurchaseSurface and a1 == ProductPurchaseSurface.EDPPreview then
                        return function() -- Line: 141; upvalues: Players (upval), DataHydration (upval), a4 (val)
                            local LocalPlayer = Players.LocalPlayer
                            local UserId = LocalPlayer and LocalPlayer.UserId

                            if UserId == nil then
                                return
                            end

                            ;(DataHydration.Game.getGameDeveloperProductStore(false)).fetchStatuses(tostring(UserId), (tostring(a4)))
                        end
                    end

                    if FFlagEnableGameItemDetailsSdui and a1 == ProductPurchaseSurface.GameItemDetailsPage then
                        return function() -- Line: 141; upvalues: Players (upval), DataHydration (upval), a4 (val)
                            local LocalPlayer = Players.LocalPlayer
                            local UserId = LocalPlayer and LocalPlayer.UserId

                            if UserId == nil then
                                return
                            end

                            ;(DataHydration.Game.getGameDeveloperProductStore(false)).fetchStatuses(tostring(UserId), (tostring(a4)))
                        end
                    end

                    return nil
                end

                return function() -- Line: 141; upvalues: Players (upval), DataHydration (upval), a4 (val)
                    local LocalPlayer = Players.LocalPlayer
                    local UserId = LocalPlayer and LocalPlayer.UserId

                    if UserId == nil then
                        return
                    end

                    ;(DataHydration.Game.getGameDeveloperProductStore(false)).fetchStatuses(tostring(UserId), (tostring(a4)))
                end
            end

            return nil
        end

        if a2 == ProductKind.Product and a4 then
            v1 = true

            if a1 ~= ProductPurchaseSurface.EDP then
                v1 = a1 == ProductPurchaseSurface.ExperienceStore
            end

            if not v1 and a1 ~= ProductPurchaseSurface.HomePageGameItemShop then
                if FFlagEnableSearchGameItemOwnershipUpdate
                    and a1 == ProductPurchaseSurface.SearchPageGameItemShop then
                    return function() -- Line: 141; upvalues: Players (upval), DataHydration (upval), a4 (val)
                        local LocalPlayer = Players.LocalPlayer
                        local UserId = LocalPlayer and LocalPlayer.UserId

                        if UserId == nil then
                            return
                        end

                        ;(DataHydration.Game.getGameDeveloperProductStore(false)).fetchStatuses(tostring(UserId), (tostring(a4)))
                    end
                end

                if FFlagAppIaHomeCampaignSubTab and a1 == ProductPurchaseSurface.CampaignPageGameItemShop then
                    return function() -- Line: 141; upvalues: Players (upval), DataHydration (upval), a4 (val)
                        local LocalPlayer = Players.LocalPlayer
                        local UserId = LocalPlayer and LocalPlayer.UserId

                        if UserId == nil then
                            return
                        end

                        ;(DataHydration.Game.getGameDeveloperProductStore(false)).fetchStatuses(tostring(UserId), (tostring(a4)))
                    end
                end

                if FFlagEnableEdpPreviewPurchaseSurface and a1 == ProductPurchaseSurface.EDPPreview then
                    return function() -- Line: 141; upvalues: Players (upval), DataHydration (upval), a4 (val)
                        local LocalPlayer = Players.LocalPlayer
                        local UserId = LocalPlayer and LocalPlayer.UserId

                        if UserId == nil then
                            return
                        end

                        ;(DataHydration.Game.getGameDeveloperProductStore(false)).fetchStatuses(tostring(UserId), (tostring(a4)))
                    end
                end

                if FFlagEnableGameItemDetailsSdui and a1 == ProductPurchaseSurface.GameItemDetailsPage then
                    return function() -- Line: 141; upvalues: Players (upval), DataHydration (upval), a4 (val)
                        local LocalPlayer = Players.LocalPlayer
                        local UserId = LocalPlayer and LocalPlayer.UserId

                        if UserId == nil then
                            return
                        end

                        ;(DataHydration.Game.getGameDeveloperProductStore(false)).fetchStatuses(tostring(UserId), (tostring(a4)))
                    end
                end

                return nil
            end

            return function() -- Line: 141; upvalues: Players (upval), DataHydration (upval), a4 (val)
                local LocalPlayer = Players.LocalPlayer
                local UserId = LocalPlayer and LocalPlayer.UserId

                if UserId == nil then
                    return
                end

                ;(DataHydration.Game.getGameDeveloperProductStore(false)).fetchStatuses(tostring(UserId), (tostring(a4)))
            end
        end

        return nil
    end

    v1 = true

    if a1 ~= ProductPurchaseSurface.EDP then
        v1 = a1 == ProductPurchaseSurface.ExperienceStore
    end

    if not v1 and a1 ~= ProductPurchaseSurface.HomePageGameItemShop then
        if FFlagEnableSearchGameItemOwnershipUpdate and a1 == ProductPurchaseSurface.SearchPageGameItemShop then
            return function() -- Line: 105; upvalues: DataHydration (upval), a3 (val)
                DataHydration.Game.getGamePassStore(false).updateGamePassInfo(
                    a3,
                    {isOwned = true}
                )
            end
        end

        if FFlagAppIaHomeCampaignSubTab and a1 == ProductPurchaseSurface.CampaignPageGameItemShop then
            return function() -- Line: 105; upvalues: DataHydration (upval), a3 (val)
                DataHydration.Game.getGamePassStore(false).updateGamePassInfo(
                    a3,
                    {isOwned = true}
                )
            end
        end

        if FFlagEnableEdpPreviewPurchaseSurface and a1 == ProductPurchaseSurface.EDPPreview then
            return function() -- Line: 105; upvalues: DataHydration (upval), a3 (val)
                DataHydration.Game.getGamePassStore(false).updateGamePassInfo(
                    a3,
                    {isOwned = true}
                )
            end
        end

        if FFlagEnableGameItemDetailsSdui and a1 == ProductPurchaseSurface.GameItemDetailsPage then
            return function() -- Line: 105; upvalues: DataHydration (upval), a3 (val)
                DataHydration.Game.getGamePassStore(false).updateGamePassInfo(
                    a3,
                    {isOwned = true}
                )
            end
        end

        if a2 ~= ProductKind.DeveloperSubscription then
            if a2 == ProductKind.Product and a4 then
                v1 = true

                if a1 ~= ProductPurchaseSurface.EDP then
                    v1 = a1 == ProductPurchaseSurface.ExperienceStore
                end

                if not v1 and a1 ~= ProductPurchaseSurface.HomePageGameItemShop then
                    if FFlagEnableSearchGameItemOwnershipUpdate
                        and a1 == ProductPurchaseSurface.SearchPageGameItemShop then
                        return function() -- Line: 141; upvalues: Players (upval), DataHydration (upval), a4 (val)
                            local LocalPlayer = Players.LocalPlayer
                            local UserId = LocalPlayer and LocalPlayer.UserId

                            if UserId == nil then
                                return
                            end

                            ;(DataHydration.Game.getGameDeveloperProductStore(false)).fetchStatuses(tostring(UserId), (tostring(a4)))
                        end
                    end

                    if FFlagAppIaHomeCampaignSubTab
                        and a1 == ProductPurchaseSurface.CampaignPageGameItemShop then
                        return function() -- Line: 141; upvalues: Players (upval), DataHydration (upval), a4 (val)
                            local LocalPlayer = Players.LocalPlayer
                            local UserId = LocalPlayer and LocalPlayer.UserId

                            if UserId == nil then
                                return
                            end

                            ;(DataHydration.Game.getGameDeveloperProductStore(false)).fetchStatuses(tostring(UserId), (tostring(a4)))
                        end
                    end

                    if FFlagEnableEdpPreviewPurchaseSurface and a1 == ProductPurchaseSurface.EDPPreview then
                        return function() -- Line: 141; upvalues: Players (upval), DataHydration (upval), a4 (val)
                            local LocalPlayer = Players.LocalPlayer
                            local UserId = LocalPlayer and LocalPlayer.UserId

                            if UserId == nil then
                                return
                            end

                            ;(DataHydration.Game.getGameDeveloperProductStore(false)).fetchStatuses(tostring(UserId), (tostring(a4)))
                        end
                    end

                    if FFlagEnableGameItemDetailsSdui and a1 == ProductPurchaseSurface.GameItemDetailsPage then
                        return function() -- Line: 141; upvalues: Players (upval), DataHydration (upval), a4 (val)
                            local LocalPlayer = Players.LocalPlayer
                            local UserId = LocalPlayer and LocalPlayer.UserId

                            if UserId == nil then
                                return
                            end

                            ;(DataHydration.Game.getGameDeveloperProductStore(false)).fetchStatuses(tostring(UserId), (tostring(a4)))
                        end
                    end

                    return nil
                end

                return function() -- Line: 141; upvalues: Players (upval), DataHydration (upval), a4 (val)
                    local LocalPlayer = Players.LocalPlayer
                    local UserId = LocalPlayer and LocalPlayer.UserId

                    if UserId == nil then
                        return
                    end

                    ;(DataHydration.Game.getGameDeveloperProductStore(false)).fetchStatuses(tostring(UserId), (tostring(a4)))
                end
            end

            return nil
        end

        v1 = true

        if a1 ~= ProductPurchaseSurface.EDP then
            v1 = a1 == ProductPurchaseSurface.ExperienceStore
        end

        if v1 then
            return function() -- Line: 118; upvalues: DataHydration (upval), a3 (val)
                DataHydration.Game.getGameSubscriptionStore(false).updateGameSubscriptionInfo(
                    a3,
                    {isSubscribed = true}
                )
            end
        end

        if FFlagEnableGameItemDetailsSdui and a1 == ProductPurchaseSurface.GameItemDetailsPage then
            return function() -- Line: 118; upvalues: DataHydration (upval), a3 (val)
                DataHydration.Game.getGameSubscriptionStore(false).updateGameSubscriptionInfo(
                    a3,
                    {isSubscribed = true}
                )
            end
        end

        if a2 == ProductKind.Product and a4 then
            v1 = true

            if a1 ~= ProductPurchaseSurface.EDP then
                v1 = a1 == ProductPurchaseSurface.ExperienceStore
            end

            if not v1 and a1 ~= ProductPurchaseSurface.HomePageGameItemShop then
                if FFlagEnableSearchGameItemOwnershipUpdate
                    and a1 == ProductPurchaseSurface.SearchPageGameItemShop then
                    return function() -- Line: 141; upvalues: Players (upval), DataHydration (upval), a4 (val)
                        local LocalPlayer = Players.LocalPlayer
                        local UserId = LocalPlayer and LocalPlayer.UserId

                        if UserId == nil then
                            return
                        end

                        ;(DataHydration.Game.getGameDeveloperProductStore(false)).fetchStatuses(tostring(UserId), (tostring(a4)))
                    end
                end

                if FFlagAppIaHomeCampaignSubTab and a1 == ProductPurchaseSurface.CampaignPageGameItemShop then
                    return function() -- Line: 141; upvalues: Players (upval), DataHydration (upval), a4 (val)
                        local LocalPlayer = Players.LocalPlayer
                        local UserId = LocalPlayer and LocalPlayer.UserId

                        if UserId == nil then
                            return
                        end

                        ;(DataHydration.Game.getGameDeveloperProductStore(false)).fetchStatuses(tostring(UserId), (tostring(a4)))
                    end
                end

                if FFlagEnableEdpPreviewPurchaseSurface and a1 == ProductPurchaseSurface.EDPPreview then
                    return function() -- Line: 141; upvalues: Players (upval), DataHydration (upval), a4 (val)
                        local LocalPlayer = Players.LocalPlayer
                        local UserId = LocalPlayer and LocalPlayer.UserId

                        if UserId == nil then
                            return
                        end

                        ;(DataHydration.Game.getGameDeveloperProductStore(false)).fetchStatuses(tostring(UserId), (tostring(a4)))
                    end
                end

                if FFlagEnableGameItemDetailsSdui and a1 == ProductPurchaseSurface.GameItemDetailsPage then
                    return function() -- Line: 141; upvalues: Players (upval), DataHydration (upval), a4 (val)
                        local LocalPlayer = Players.LocalPlayer
                        local UserId = LocalPlayer and LocalPlayer.UserId

                        if UserId == nil then
                            return
                        end

                        ;(DataHydration.Game.getGameDeveloperProductStore(false)).fetchStatuses(tostring(UserId), (tostring(a4)))
                    end
                end

                return nil
            end

            return function() -- Line: 141; upvalues: Players (upval), DataHydration (upval), a4 (val)
                local LocalPlayer = Players.LocalPlayer
                local UserId = LocalPlayer and LocalPlayer.UserId

                if UserId == nil then
                    return
                end

                ;(DataHydration.Game.getGameDeveloperProductStore(false)).fetchStatuses(tostring(UserId), (tostring(a4)))
            end
        end

        return nil
    end

    return function() -- Line: 105; upvalues: DataHydration (upval), a3 (val)
        DataHydration.Game.getGamePassStore(false).updateGamePassInfo(
            a3,
            {isOwned = true}
        )
    end
end

local function buildOnPurchaseComplete(a1, a2, a3)
    -- Line: 156
    -- upvalues: u80 (val), ProductPurchaseSurface (val), ExperienceService (val), CloseCentralOverlay (val)
    -- types: a1: string?, a2: string?
    if u80 then
        local v1 = true

        if a1 ~= ProductPurchaseSurface.EDP then
            v1 = a1 == ProductPurchaseSurface.ExperienceStore
        end

        if v1 and a2 then
            return function()
                -- Line: 158
                -- upvalues: ExperienceService (upval), a2 (val), a3 (val), CloseCentralOverlay (upval)
                ExperienceService:LaunchExperience({placeId = tonumber(a2)})
                a3(CloseCentralOverlay())
            end
        end
    end

    return nil
end

local function buildOnLaunchAfterPurchase(a1, a2, a3)
    -- Line: 169
    -- upvalues: SduiErrorType (val), SduiActionType (val), SduiCoreSystem (val), sduiReportGamePlayIntent (val)
    -- types: a3: string?
    return function()
        -- Line: 174
        -- upvalues: a1 (val), a3 (val), SduiErrorType (upval), SduiActionType (upval), SduiCoreSystem (upval), a2 (val)
        -- upvalues: sduiReportGamePlayIntent (upval)
        local logger = a1.dependencies.logger

        if a3 == nil then
            logger.reportError(
                SduiErrorType.InvalidActionParams,
                {
                    message = "Missing rootPlaceId for launch-after-purchase play attribution",
                    name = SduiActionType.OpenPurchasePrompt,
                },
                a1.appPage
            )
            return
        end

        local v1 = SduiCoreSystem.findAnalyticsFieldInAncestors("universeId", a2)

        if v1 ~= nil and tostring(v1) ~= "" then
            sduiReportGamePlayIntent({
                actionType = "PlayAfterPurchase",
                sduiContext = a1,
                analyticsContext = a2,
                universeId = tostring(v1),
                placeId = a3,
                rootPlaceId = a3,
            })
            return
        end

        logger.reportError(
            SduiErrorType.InvalidActionParams,
            {
                message = "Missing universeId for launch-after-purchase play attribution",
                name = SduiActionType.OpenPurchasePrompt,
            },
            a1.appPage
        )
    end
end

local function buildOnFlowComplete(a1) -- Line: 204; upvalues: CloseCentralOverlay (val)
    return function() -- Line: 205; upvalues: a1 (val), CloseCentralOverlay (upval)
        a1(CloseCentralOverlay())
    end
end

local function normalizeProductPayload(a1, a2)
    -- Line: 213
    -- upvalues: ProductKind (val)
    -- types: a1: table, a2: string?
    local v1

    if a2 == ProductKind.Gamepass then
        if typeof(a1.id) == "string" then
            v1 = tonumber(a1.id)

            if v1 ~= nil then
                a1.id = v1
            end
        end
    elseif a2 == ProductKind.Product and typeof(a1.id) == "string" then
        v1 = tonumber(a1.id)

        if v1 ~= nil then
            a1.id = v1
        end
    end

    if a2 == ProductKind.DeveloperSubscription then
        local expectedPrice = a1.expectedPrice

        if typeof(expectedPrice) == "string" then
            expectedPrice = tonumber(expectedPrice) or 0
            a1.expectedPrice = expectedPrice
        end

        if a1.isSubscriptionInRobux == nil then
            local v2 = false

            if typeof(expectedPrice) == "number" then
                v2 = expectedPrice > 0
            end

            a1.isSubscriptionInRobux = v2
        end
    end
end

local u89 = {[ProductPurchaseSurface.HomePageGameItemShop] = "homePageGameItemShop"}
local v1 = if not FFlagEnableSearchGameItemOwnershipUpdate then nil else "searchPageGameItemShop"
u89[ProductPurchaseSurface.SearchPageGameItemShop] = v1
v1 = if not FFlagEnableEdpPreviewPurchaseSurface then nil else "experienceDetailPagePreview"
u89[ProductPurchaseSurface.EDPPreview] = v1
v1 = if not FFlagEnableExperienceStorePurchaseSurface then nil else "experienceDetailPageStore"
u89[ProductPurchaseSurface.ExperienceStore] = v1
v1 = if not FFlagEnableCampaignGameItemPurchaseLocation then nil else "campaignPageGameItemShop"
u89[ProductPurchaseSurface.CampaignPageGameItemShop] = v1
v1 = if not FFlagEnableGameItemDetailsSdui then nil else "gameItemDetailsPage"
u89[ProductPurchaseSurface.GameItemDetailsPage] = v1

local function buildPurchasePayload(a1) -- Line: 257; upvalues: HttpService (val); types: a1: string
    return HttpService:JSONEncode({surface = {scopeType = "lua", location = {locationType = a1}}})
end

return function(a1, a2, a3)
    -- Line: 268
    -- upvalues: SduiErrorType (val), SduiActionType (val), normalizeProductPayload (val), u89 (val)
    -- upvalues: buildPurchasePayload (val), PurchasePromptLite (val), TimeToInteractiveTracker (val)
    -- upvalues: SetCentralOverlay (val), CentralOverlayType (val), buildOnPurchaseSuccess (val), Promise (val)
    -- upvalues: mapPriceDiscountDetails (val), CloseCentralOverlay (val), u80 (val), ProductPurchaseSurface (val)
    -- upvalues: ExperienceService (val), SduiCoreSystem (val), sduiReportGamePlayIntent (val)
    local v1, v2
    local logger = a3.dependencies.logger
    local appPage = a3.appPage
    local dispatch = a3.dependencies.dispatch
    local actionParams = a1 and a1.actionParams

    if actionParams == nil then
        logger.reportError(
            SduiErrorType.InvalidActionParams,
            {message = "Missing action params", name = SduiActionType.OpenPurchasePrompt},
            appPage
        )
        return
    end

    local productPayload = actionParams.productPayload
    local displayInfo = actionParams.displayInfo
    local purchaseOptions = actionParams.purchaseOptions
    local purchaseAnalyticsMetadata = actionParams.purchaseAnalyticsMetadata
    local rootPlaceId = actionParams.rootPlaceId

    if productPayload == nil then
        logger.reportError(
            SduiErrorType.InvalidActionParams,
            {message = "Missing productPayload", name = SduiActionType.OpenPurchasePrompt},
            appPage
        )
        return
    end

    local kind = productPayload.kind
    local id = productPayload.id or productPayload.subscriptionId

    normalizeProductPayload(productPayload, kind)

    local surface = purchaseAnalyticsMetadata and purchaseAnalyticsMetadata.surface

    if surface ~= nil then
        v1 = u89[surface]

        if v1 ~= nil then
            productPayload.purchasePayload = buildPurchasePayload(v1)
        end
    end

    if purchaseOptions and purchaseOptions.enablePreloadedPurchaseUi ~= nil then
        purchaseOptions.enablePreloadedPurchaseUI = purchaseOptions.enablePreloadedPurchaseUi
        purchaseOptions.enablePreloadedPurchaseUi = nil
    end

    v1 = PurchasePromptLite.getTTIEventName(surface or "Unknown")
    TimeToInteractiveTracker.trackStart(v1)

    TimeToInteractiveTracker.updateMetadata(
        v1,
        {category = "unified_purchase_modal", page = surface}
    )

    local UnifiedProductPurchaseModal = CentralOverlayType.UnifiedProductPurchaseModal
    local v3 = {productPayload = productPayload}
    local v4 = {onPurchaseSuccess = buildOnPurchaseSuccess(surface, kind, id, rootPlaceId)}
    v4.fetchProductInfo = if displayInfo ~= nil then
        function()
            -- Line: 65
            -- upvalues: Promise (upval), displayInfo (val), kind (val), mapPriceDiscountDetails (upval)
            local resolve = Promise.resolve
            local v1 = {
                ProductId = displayInfo.productId,
                TargetId = displayInfo.targetId,
                Name = displayInfo.productName,
                Description = displayInfo.description,
                PriceInRobux = displayInfo.priceInRobux,
                IsForSale = if displayInfo.isForSale == nil then true else displayInfo.isForSale,
            }
            local productType = displayInfo.productType or kind
            v1.ProductType = productType
            v1.ImageUrl = displayInfo.imageUrl
            v1.DisplayPrice = displayInfo.displayPrice
            v1.IconImageAssetId = displayInfo.iconImageAssetId
            v1.BasePriceInRobux = displayInfo.basePriceInRobux
            v1.PriceDiscountDetails = mapPriceDiscountDetails(displayInfo.priceDiscountDetails)

            return resolve(v1)
        end
    else
        nil

    function v4.onFlowComplete() -- Line: 205; upvalues: dispatch (val), CloseCentralOverlay (upval)
        dispatch(CloseCentralOverlay())
    end

    if not u80 then
        v2 = nil
    else
        local v5 = true

        if surface ~= ProductPurchaseSurface.EDP then
            v5 = surface == ProductPurchaseSurface.ExperienceStore
        end

        v2 = if not v5 then
            nil
        else
            if not rootPlaceId then
                nil
            else
                function()
                    -- Line: 158
                    -- upvalues: ExperienceService (upval), rootPlaceId (val), dispatch (val)
                    -- upvalues: CloseCentralOverlay (upval)
                    ExperienceService:LaunchExperience({placeId = tonumber(rootPlaceId)})
                    dispatch(CloseCentralOverlay())
                end
    end

    v4.onPurchaseComplete = v2

    function v4.onLaunchAfterPurchase()
        -- Line: 174
        -- upvalues: a3 (val), rootPlaceId (val), SduiErrorType (upval), SduiActionType (upval), SduiCoreSystem (upval)
        -- upvalues: a2 (val), sduiReportGamePlayIntent (upval)
        local logger = a3.dependencies.logger

        if rootPlaceId == nil then
            logger.reportError(
                SduiErrorType.InvalidActionParams,
                {
                    message = "Missing rootPlaceId for launch-after-purchase play attribution",
                    name = SduiActionType.OpenPurchasePrompt,
                },
                a3.appPage
            )
            return
        end

        local v1 = SduiCoreSystem.findAnalyticsFieldInAncestors("universeId", a2)

        if v1 ~= nil and tostring(v1) ~= "" then
            sduiReportGamePlayIntent({
                actionType = "PlayAfterPurchase",
                sduiContext = a3,
                analyticsContext = a2,
                universeId = tostring(v1),
                placeId = rootPlaceId,
                rootPlaceId = rootPlaceId,
            })
            return
        end

        logger.reportError(
            SduiErrorType.InvalidActionParams,
            {
                message = "Missing universeId for launch-after-purchase play attribution",
                name = SduiActionType.OpenPurchasePrompt,
            },
            a3.appPage
        )
    end

    v3.purchaseCallbacks = v4
    v3.purchaseAnalyticsMetadata = purchaseAnalyticsMetadata
    v3.purchaseOptions = purchaseOptions

    dispatch(SetCentralOverlay(UnifiedProductPurchaseModal, v3))
end