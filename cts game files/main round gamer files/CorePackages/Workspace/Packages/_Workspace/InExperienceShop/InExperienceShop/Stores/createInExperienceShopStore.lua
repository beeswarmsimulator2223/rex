-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceShop.InExperienceShop.Stores.createInExperienceShopStore
-- Decompile time: 161.10 ms

local MarketplaceService = game:GetService("MarketplaceService")
local Players = game:GetService("Players")
local InExperienceShop = script:FindFirstAncestor("InExperienceShop")
local Parent = InExperienceShop.Parent
local Promise = require(Parent.Promise)
local SharedFlags = require(Parent.SharedFlags)
local Signals = require(Parent.Signals)
local PioneerInfo = require(Parent.PioneerUtils).PioneerInfo
local createSignal = Signals.createSignal
local InExperienceOffers = require(Parent.InExperienceOffers)
local FFlagEnableOffersPrefetch = SharedFlags.FFlagEnableOffersPrefetch
local FFlagOfferNineDotActivityIndicator = SharedFlags.FFlagOfferNineDotActivityIndicator
local FFlagOfferNotifyOnGlobalIcon = SharedFlags.FFlagOfferNotifyOnGlobalIcon
local FFlagHideOfferNotificationsWhenShopEmpty = SharedFlags.FFlagHideOfferNotificationsWhenShopEmpty
local Constants = require(InExperienceShop.Constants)

require(InExperienceShop.Types)

local hasOfferEligibleCategory = require(InExperienceShop.Utils.hasOfferEligibleCategory)
local Errors = require(InExperienceShop.Api.Errors)
local fetchAllShopData = require(InExperienceShop.Api.fetchAllShopData)
local fetchShopWidgetsOnly = require(InExperienceShop.Api.fetchShopWidgetsOnly)
local fetchRobuxWidgetsAfterPurchase = require(InExperienceShop.Api.fetchRobuxWidgetsAfterPurchase)
local mergeRobuxShopData = require(InExperienceShop.Api.mergeRobuxShopData)
local multiGetProductInfo = require(InExperienceShop.Api.multiGetProductInfo)
local streamMultiGetProductInfo = require(InExperienceShop.Api.streamMultiGetProductInfo)
local logCounter = require(InExperienceShop.Internal.logCounter)
local ShopDebugLogger = require(InExperienceShop.Internal.ShopDebugLogger)
local ProductInfoFailedItemsCounter = require(InExperienceShop.Events.ProductInfoFailedItemsCounter)
local userOwnsGamePass = require(InExperienceShop.Api.userOwnsGamePass)
local userOwnsGamePassHttp = require(InExperienceShop.Api.userOwnsGamePassHttp)
local fetchGamePassTrialAvailabilities = require(InExperienceShop.Api.fetchGamePassTrialAvailabilities)
local redeemGamePassTrial = require(InExperienceShop.Api.redeemGamePassTrial)
local getPassOwnership = require(InExperienceShop.Api.getPassOwnership)
local FFlagShopUseMockData = require(InExperienceShop.Flags.FFlagShopUseMockData)
local FFlagShopUseMockUserOwnsGamePass = require(InExperienceShop.Flags.FFlagShopUseMockUserOwnsGamePass)
local FFlagShopUseMockGamePassTrialAvailabilities = require(InExperienceShop.Flags.FFlagShopUseMockGamePassTrialAvailabilities)
local FFlagShopUseMockGamePassTrialRedemption = require(InExperienceShop.Flags.FFlagShopUseMockGamePassTrialRedemption)
local FFlagMockGetGamePassOwnership = require(InExperienceShop.Flags.FFlagMockGetGamePassOwnership)
local FFlagUseGetGamePassOwnershipApi = SharedFlags.FFlagUseGetGamePassOwnershipApi
local FFlagLuaAppEnableGamePassFreeTrials = require(InExperienceShop.Flags.FFlagLuaAppEnableGamePassFreeTrials)
local FFlagEnableFreeTrialTopBarChip = require(InExperienceShop.Flags.FFlagEnableFreeTrialTopBarChip)
local FFlagEnableGamePassTrialUnifiedLogging = require(InExperienceShop.Flags.FFlagEnableGamePassTrialUnifiedLogging)
local FFlagCloseShopOnTrialRedemption = require(InExperienceShop.Flags.FFlagCloseShopOnTrialRedemption)
local FFlagShopUseMockMultiGetProductInfo = require(InExperienceShop.Flags.FFlagShopUseMockMultiGetProductInfo)
local FFlagEnableShopExposureLogging = require(InExperienceShop.Flags.FFlagEnableShopExposureLogging)
local FFlagEnableShopFlagLinkedExposureLogging = require(InExperienceShop.Flags.FFlagEnableShopFlagLinkedExposureLogging)
local FStringExperienceShopFlagLinkedLayer = require(InExperienceShop.Flags.FStringExperienceShopFlagLinkedLayer)
local FStringExperienceShopLayer1 = require(InExperienceShop.Flags.FStringExperienceShopLayer1)
local FStringExperienceShopLayer2 = require(InExperienceShop.Flags.FStringExperienceShopLayer2)
local FFlagRefetchRobuxWidgetAfterPurchase = require(InExperienceShop.Flags.FFlagRefetchRobuxWidgetAfterPurchase)
local FFlagRefetchShopWidgetsAfterPassPurchase = require(InExperienceShop.Flags.FFlagRefetchShopWidgetsAfterPassPurchase)
local FFlagRefetchTrialsAfterGamePassPurchase = require(InExperienceShop.Flags.FFlagRefetchTrialsAfterGamePassPurchase)
local FFlagSkipPaymentSessionForPlainRobux = require(InExperienceShop.Flags.FFlagSkipPaymentSessionForPlainRobux)
local FFlagEnablePartialDisplayInExperienceShop = require(InExperienceShop.Flags.FFlagEnablePartialDisplayInExperienceShop)

require(InExperienceShop.Flags.FFlagPromoteRobuxInTopPicks)

local FFlagEnableInExperienceShop = SharedFlags.FFlagEnableInExperienceShop
local FFlagLuaAppEnableNativePurchaseFinishedV2Signals = SharedFlags.FFlagLuaAppEnableNativePurchaseFinishedV2Signals
local FFlagShopRobuxPurchaseCompletionModal = require(InExperienceShop.Flags.FFlagShopRobuxPurchaseCompletionModal)
local FIntShopOwnershipFetchMaxAttempts = require(InExperienceShop.Flags.FIntShopOwnershipFetchMaxAttempts)
local MockFetchAllShopData = require(InExperienceShop.Mocks.MockFetchAllShopData)
local MockMultiGetProductInfo = require(InExperienceShop.Mocks.MockMultiGetProductInfo)
local MockUserOwnsGamePass = require(InExperienceShop.Mocks.MockUserOwnsGamePass)
local MockGamePassTrialAvailabilities = require(InExperienceShop.Mocks.MockGamePassTrialAvailabilities)
local MockGetPassOwnership = require(InExperienceShop.Mocks.MockGetPassOwnership)
local promoteBonusRobuxPackageToTopPicks = require(InExperienceShop.Api.promoteBonusRobuxPackageToTopPicks)
local BonusPromotionEligibility = require(InExperienceShop.Api.BonusPromotionEligibility)
local sortRobuxPackagesByAmountDescending = require(InExperienceShop.Utils.sortRobuxPackagesByAmountDescending)
local findTopPicksSectionIndex = require(InExperienceShop.Utils.findTopPicksSectionIndex)
local moveItemToPositionInShop = require(InExperienceShop.Utils.moveItemToPositionInShop)
local parseGamePassTrialRedeemErrorCode = require(InExperienceShop.Utils.parseGamePassTrialRedeemErrorCode)
local FFlagEnableExperienceShopGlobalIcon = require(InExperienceShop.Flags.FFlagEnableExperienceShopGlobalIcon)
local u250 = {InExperienceOffers.FeatureKeys.RobloxShop}

local function isValidShopData(a1) -- Line: 189
    local v1 = false

    if type(a1) == "table" then
        v1 = false

        if type(a1.categories) == "table" then
            v1 = type(a1.sections) == "table"
        end
    end

    return v1
end

local function isPartialDisplayEnabled() -- Line: 207; upvalues: FFlagEnablePartialDisplayInExperienceShop (val)
    if typeof(FFlagEnablePartialDisplayInExperienceShop) == "function" then
        return (FFlagEnablePartialDisplayInExperienceShop())
    end

    return FFlagEnablePartialDisplayInExperienceShop
end

return function()
    -- Line: 213
    -- upvalues: createSignal (val), Constants (val), FFlagEnableGamePassTrialUnifiedLogging (val)
    -- upvalues: FFlagLuaAppEnableGamePassFreeTrials (val), ShopDebugLogger (val)
    -- upvalues: FFlagRefetchRobuxWidgetAfterPurchase (val), FFlagShopRobuxPurchaseCompletionModal (val)
    -- upvalues: PioneerInfo (val), sortRobuxPackagesByAmountDescending (val), promoteBonusRobuxPackageToTopPicks (val)
    -- upvalues: findTopPicksSectionIndex (val), moveItemToPositionInShop (val), FFlagEnableInExperienceShop (val)
    -- upvalues: BonusPromotionEligibility (val), FFlagUseGetGamePassOwnershipApi (val), Players (val), Promise (val)
    -- upvalues: FFlagMockGetGamePassOwnership (val), MockGetPassOwnership (val), getPassOwnership (val)
    -- upvalues: FFlagShopUseMockUserOwnsGamePass (val), MockUserOwnsGamePass (val), userOwnsGamePass (val)
    -- upvalues: FFlagShopUseMockGamePassTrialAvailabilities (val), MockGamePassTrialAvailabilities (val)
    -- upvalues: fetchGamePassTrialAvailabilities (val), FFlagRefetchTrialsAfterGamePassPurchase (val)
    -- upvalues: InExperienceShop (val), MarketplaceService (val), parseGamePassTrialRedeemErrorCode (val)
    -- upvalues: FFlagShopUseMockGamePassTrialRedemption (val), FFlagEnableFreeTrialTopBarChip (val)
    -- upvalues: FFlagCloseShopOnTrialRedemption (val), redeemGamePassTrial (val)
    -- upvalues: FFlagEnableExperienceShopGlobalIcon (val), FFlagHideOfferNotificationsWhenShopEmpty (val)
    -- upvalues: InExperienceOffers (val), hasOfferEligibleCategory (val), FFlagShopUseMockData (val)
    -- upvalues: FFlagShopUseMockMultiGetProductInfo (val), MockMultiGetProductInfo (val)
    -- upvalues: streamMultiGetProductInfo (val), logCounter (val), ProductInfoFailedItemsCounter (val), Errors (val)
    -- upvalues: FFlagEnableOffersPrefetch (val), u250 (val), FFlagEnablePartialDisplayInExperienceShop (val)
    -- upvalues: fetchShopWidgetsOnly (val), MockFetchAllShopData (val), fetchAllShopData (val)
    -- upvalues: multiGetProductInfo (val), FFlagOfferNineDotActivityIndicator (val), FFlagOfferNotifyOnGlobalIcon (val)
    -- upvalues: FFlagEnableShopExposureLogging (val), Parent (val), FStringExperienceShopLayer1 (val)
    -- upvalues: FStringExperienceShopLayer2 (val), FFlagEnableShopFlagLinkedExposureLogging (val)
    -- upvalues: FStringExperienceShopFlagLinkedLayer (val), fetchRobuxWidgetsAfterPurchase (val)
    -- upvalues: mergeRobuxShopData (val), FFlagRefetchShopWidgetsAfterPassPurchase (val)
    -- upvalues: FIntShopOwnershipFetchMaxAttempts (val), userOwnsGamePassHttp (val)
    -- upvalues: FFlagSkipPaymentSessionForPlainRobux (val), FFlagLuaAppEnableNativePurchaseFinishedV2Signals (val)
    local pollOwnershipUntilTrue
    local u2, u3 = createSignal({})
    local u6, u7 = createSignal({})
    local v1, u11 = createSignal(false)
    local v2, u15 = createSignal(nil)
    local v3, u19 = createSignal(nil)
    local v4, u23 = createSignal(false)
    local v5, u27 = createSignal(false)
    local v6, u31 = createSignal(false)
    local u34, u35 = createSignal({})
    local u41, u42 = createSignal({available = {}, active = {}, redeemed = {}})
    local v7, u46 = createSignal({})
    local v8, u51 = createSignal(Constants.MIN_COLUMNS)
    local v9, u55 = createSignal(nil)
    local u56 = {}
    local u57 = false
    local u58 = false
    local v10, u67 = createSignal(if not FFlagEnableGamePassTrialUnifiedLogging then "settled" else if not FFlagLuaAppEnableGamePassFreeTrials then "settled" else "pending")
    local u68 = false
    local u69 = nil
    local u70 = nil
    local u71 = nil
    local u72 = {}
    local u73 = false

    local function bonusGamePassIdForNativePurchase(a1, a2, a3)
        -- Line: 274
        -- upvalues: ShopDebugLogger (upval), FFlagRefetchRobuxWidgetAfterPurchase (upval), u69 (ref), u70 (ref)
        -- upvalues: FFlagShopRobuxPurchaseCompletionModal (upval), u71 (ref), PioneerInfo (upval), u55 (val)
        -- types: a1: string?, a2: string, a3: number?
        if a2 == "" then
            ShopDebugLogger.log("bonusGamePassIdForNativePurchase: skip, empty store SKU")
            return
        end

        u69 = if not FFlagRefetchRobuxWidgetAfterPurchase then
            a1
        else
            if a1 == nil then nil else if a1 == "" then nil else a1
        u70 = a2

        if FFlagShopRobuxPurchaseCompletionModal then
            u71 = if not PioneerInfo.isDaveyBazooka() then
                nil
            else
                if a3 == nil then nil else if not (a3 > 0) then nil else a3
            u55(nil)
        end

        ShopDebugLogger.logLazy(function() -- Line: 295; upvalues: u69 (upval), a2 (val)
            return "bonusGamePassIdForNativePurchase: recorded bonusGamePassId="
                .. (tostring(u69)) .. " storeSku=" .. a2
        end)
    end

    local u77 = false
    local u78 = false
    local u79 = false
    local u80 = false
    local u81 = 0
    local u82 = 0
    local u83 = false
    local u84 = {}
    local u85 = {}
    local u86 = {}
    local u87 = {}
    local v11, v12 = createSignal(false)
    local v13, v14 = createSignal(false)

    local function commitBonusPromotionEligibility(a1, a2)
        -- Line: 355
        -- upvalues: u86 (val), u46 (val)
        -- types: a1: string
        u86[a1] = a2
        u46(table.clone(u86))
    end

    local function sortRobuxPackagesInSections(a1)
        -- Line: 360
        -- upvalues: sortRobuxPackagesByAmountDescending (upval)
        -- types: a1: table
        local robuxPackages, robuxPackages_2, v1
        local v2 = false

        for i, j in a1 do
            robuxPackages = j.robuxPackages

            if robuxPackages ~= nil and #robuxPackages > 1 then
                v2 = true
                break
            end
        end

        if not v2 then
            return a1
        end

        local v3 = table.clone(a1)

        for i2, v in ipairs(a1) do
            robuxPackages_2 = v.robuxPackages

            if robuxPackages_2 ~= nil and not (#robuxPackages_2 <= 1) then
                v1 = {
                    id = v.id,
                    name = v.name,
                    items = v.items,
                    categoryType = v.categoryType,
                    stableCategoryId = v.stableCategoryId,
                    categoryGroup = v.categoryGroup,
                    paymentSessionId = v.paymentSessionId,
                    bonusJwt = v.bonusJwt,
                    robuxPackages = sortRobuxPackagesByAmountDescending(robuxPackages_2),
                    featuredRobuxPackage = v.featuredRobuxPackage,
                }
                v3[i2] = v1
            end
        end

        return v3
    end

    local function reapplyFeaturedPromotion()
        -- Line: 395
        -- upvalues: promoteBonusRobuxPackageToTopPicks (upval), u85 (ref), u86 (val), u7 (val)
        -- upvalues: sortRobuxPackagesInSections (val)
        u7((sortRobuxPackagesInSections((promoteBonusRobuxPackageToTopPicks.promoteBonusRobuxPackageToTopPicks(u85, u86)))))
    end

    local function bumpRedeemedTrialToTopPicks(a1)
        -- Line: 404
        -- upvalues: findTopPicksSectionIndex (upval), u85 (ref), moveItemToPositionInShop (upval)
        -- upvalues: promoteBonusRobuxPackageToTopPicks (upval), u86 (val), u7 (val), sortRobuxPackagesInSections (val)
        -- types: a1: string
        local v1 = findTopPicksSectionIndex(u85)

        if v1 ~= nil then
            u85 = moveItemToPositionInShop(u85, v1, a1, "GamePass", 1)
        end

        u7((sortRobuxPackagesInSections((promoteBonusRobuxPackageToTopPicks.promoteBonusRobuxPackageToTopPicks(u85, u86)))))
    end

    local function writeOwnership(a1, a2)
        -- Line: 412
        -- upvalues: u34 (val), u35 (val), FFlagEnableInExperienceShop (upval)
        -- upvalues: promoteBonusRobuxPackageToTopPicks (upval), u85 (ref), BonusPromotionEligibility (upval), u86 (val)
        -- upvalues: u46 (val), u7 (val), sortRobuxPackagesInSections (val)
        -- types: a1: string, a2: boolean
        local v1 = table.clone(u34(false))
        v1[a1] = a2

        u35(v1)

        if a2 and FFlagEnableInExperienceShop then
            local v2 = promoteBonusRobuxPackageToTopPicks.findFirstBonusRobuxPackage(u85)
            local v3 = if v2 == nil then
                nil
            else
                promoteBonusRobuxPackageToTopPicks.getBonusGamePassId(v2)

            if v3 ~= nil and v3 == a1 then
                u86[a1] = BonusPromotionEligibility.Ineligible
                u46(table.clone(u86))
                u7((sortRobuxPackagesInSections((promoteBonusRobuxPackageToTopPicks.promoteBonusRobuxPackageToTopPicks(u85, u86)))))
            end
        end
    end

    local function fetchOwnedGamePass(a1)
        -- Line: 435
        -- upvalues: FFlagUseGetGamePassOwnershipApi (upval), Players (upval), Promise (upval)
        -- upvalues: FFlagMockGetGamePassOwnership (upval), MockGetPassOwnership (upval), getPassOwnership (upval)
        -- upvalues: FFlagShopUseMockUserOwnsGamePass (upval), MockUserOwnsGamePass (upval), userOwnsGamePass (upval)
        -- types: a1: number
        if not FFlagUseGetGamePassOwnershipApi then
            return (if not FFlagShopUseMockUserOwnsGamePass then userOwnsGamePass else MockUserOwnsGamePass)(a1)
        end

        local LocalPlayer = Players.LocalPlayer

        if LocalPlayer == nil then
            return Promise.reject("fetchOwnedGamePass: no LocalPlayer")
        end

        if FFlagMockGetGamePassOwnership then
            return MockGetPassOwnership.getPassOwnership(LocalPlayer, a1)
        end

        return (getPassOwnership.getPassOwnership(LocalPlayer, a1)):andThen(function(a1) -- Line: 444
            if a1 == nil then
                return false
            end

            return a1.Owned == true
        end)
    end

    local function currentlyOwnsGamePass(a1)
        -- Line: 457
        -- upvalues: Promise (upval), fetchOwnedGamePass (val)
        -- types: a1: string
        local v1 = tonumber(a1)

        if v1 == nil then
            return Promise.resolve(false)
        end

        return fetchOwnedGamePass(v1)
    end

    local function fetchGamePassOwnership(a1)
        -- Line: 469
        -- upvalues: u56 (val), u34 (val), fetchOwnedGamePass (val), writeOwnership (val)
        -- types: a1: string
        if u56[a1] or u34(false)[a1] ~= nil then
            return
        end

        local v1 = tonumber(a1)

        if v1 == nil then
            return
        end

        u56[a1] = true
        ;(((fetchOwnedGamePass(v1)):andThen(function(a1_2)
            -- Line: 482
            -- upvalues: u34 (upval), a1 (val), writeOwnership (upval)
            -- types: a1_2: boolean
            if (u34(false))[a1] ~= nil then
                return
            end

            writeOwnership(a1, a1_2)
        end)):catch(function(a1_2) -- Line: 494; upvalues: a1 (val)
            warn("[Shop] fetchGamePassOwnership failed", a1, (tostring(a1_2)))
        end)):finally(function() -- Line: 500; upvalues: u56 (upval), a1 (val)
            u56[a1] = nil
        end)
    end

    local hydrateGamePassTrialAvailabilities = nil

    local function retryTrialsIfRequested()
        -- Line: 507
        -- upvalues: u68 (ref), u78 (ref), u58 (ref), u57 (ref), hydrateGamePassTrialAvailabilities (ref)
        if u68 and u78 and not u58 and not u57 then
            hydrateGamePassTrialAvailabilities()
        end
    end

    local function reconcileTrials(a1) -- Line: 518; upvalues: u34 (val), u41 (val)
        local v1 = u34(false)
        local v2 = table.clone(a1.available)
        local v3 = table.clone(a1.active)

        for i in u41(false).active do
            if v2[i] then
                v2[i] = nil
                v3[i] = true
            end
        end

        for j in v3 do
            if v1[j] then
                v3[j] = nil
            end
        end

        return {available = v2, active = v3, redeemed = a1.redeemed}
    end

    function hydrateGamePassTrialAvailabilities()
        -- Line: 536
        -- upvalues: FFlagLuaAppEnableGamePassFreeTrials (upval), u58 (ref), u57 (ref), u68 (ref)
        -- upvalues: FFlagShopUseMockGamePassTrialAvailabilities (upval), MockGamePassTrialAvailabilities (upval)
        -- upvalues: fetchGamePassTrialAvailabilities (upval), FFlagRefetchTrialsAfterGamePassPurchase (upval)
        -- upvalues: reconcileTrials (val), u42 (val), FFlagEnableGamePassTrialUnifiedLogging (upval), u67 (val)
        -- upvalues: u78 (ref), hydrateGamePassTrialAvailabilities (ref)
        if not FFlagLuaAppEnableGamePassFreeTrials then
            return
        end

        if not u58 and not u57 then
            u68 = false
            u57 = true
            local fetchGamePassTrialAvailabilities_2 = if not FFlagShopUseMockGamePassTrialAvailabilities then
                fetchGamePassTrialAvailabilities.fetchGamePassTrialAvailabilities
            else
                MockGamePassTrialAvailabilities.fetchGamePassTrialAvailabilities

            ;(((fetchGamePassTrialAvailabilities_2(game.GameId)):andThen(function(a1)
                -- Line: 549
                -- upvalues: FFlagRefetchTrialsAfterGamePassPurchase (upval), reconcileTrials (upval), u42 (upval)
                -- upvalues: u58 (upval), FFlagEnableGamePassTrialUnifiedLogging (upval), u67 (upval)
                if FFlagRefetchTrialsAfterGamePassPurchase then
                    a1 = reconcileTrials(a1)
                end

                u42(a1)

                u58 = true

                if FFlagEnableGamePassTrialUnifiedLogging then
                    u67("settled")
                end
            end)):catch(function(a1)
                -- Line: 559
                -- upvalues: FFlagEnableGamePassTrialUnifiedLogging (upval), u67 (upval)
                local errorMessage = if typeof(a1) ~= "table" then
                    a1
                else
                    if a1.errorMessage == nil then a1 else a1.errorMessage
                warn("[Shop] hydrateGamePassTrialAvailabilities failed", errorMessage)

                if FFlagEnableGamePassTrialUnifiedLogging then
                    u67("settled")
                end
            end)):finally(function()
                -- Line: 567
                -- upvalues: u57 (upval), u68 (upval), u78 (upval), u58 (upval)
                -- upvalues: hydrateGamePassTrialAvailabilities (upval)
                u57 = false

                if u68 and u78 and not u58 and not u57 then
                    hydrateGamePassTrialAvailabilities()
                end
            end)
        end
    end

    local function applyWidgetTrialAvailabilities(a1)
        -- Line: 576
        -- upvalues: FFlagLuaAppEnableGamePassFreeTrials (upval), FFlagShopUseMockGamePassTrialAvailabilities (upval)
        -- upvalues: u58 (ref), u57 (ref), u42 (val), FFlagEnableGamePassTrialUnifiedLogging (upval), u67 (val)
        if FFlagLuaAppEnableGamePassFreeTrials and not FFlagShopUseMockGamePassTrialAvailabilities then
            local gamePassTrialAvailabilities = a1.gamePassTrialAvailabilities

            if gamePassTrialAvailabilities ~= nil and not u58 and not u57 then
                u42(gamePassTrialAvailabilities)

                u58 = true

                if FFlagEnableGamePassTrialUnifiedLogging then
                    u67("settled")
                end

                return true
            end

            return false
        end

        return false
    end

    local u129, u130 = createSignal({})
    local v15, u134 = createSignal(nil)
    local v16, u138 = createSignal(nil)
    local u141, u142 = createSignal(0)

    local function recordRedeemedTrialThumbnail(a1, a2)
        -- Line: 596
        -- upvalues: u134 (val)
        -- types: a1: string, a2: string?
        u134({image = if a2 == nil then "" else a2, gamePassId = a1})
    end

    local function noteTrialRedeemSucceeded() -- Line: 603; upvalues: u142 (val), u141 (val)
        u142(u141(false) + 1)
    end

    local v17, u148 = createSignal(nil)

    local function sendTrialEvent(a1, a2, a3, a4, a5)
        -- Line: 609
        -- upvalues: InExperienceShop (upval)
        -- types: a1: number, a2: string, a3: string, a4: table, a5: table?
        (require(InExperienceShop.Analytics.sendGamePassTrialUnifiedEvent)).send({
            action = a1,
            elementName = a2,
            itemId = a3,
            shopPageType = a4.shopPageType,
            universeId = a4.universeId,
            trialStatus = a4.trialStatus,
            metadata = a5,
        })
    end

    local function setGamePassTrialRedemptionInFlight(a1, a2)
        -- Line: 631
        -- upvalues: u129 (val), u130 (val)
        -- types: a1: string, a2: boolean
        local v1 = table.clone(u129(false))

        if not a2 then
            v1[a1] = nil
        else
            v1[a1] = true
        end

        u130(v1)
    end

    local function signalGamePassFreeTrialRedeemed(a1)
        -- Line: 645
        -- upvalues: Players (upval), MarketplaceService (upval)
        -- types: a1: number
        local LocalPlayer = Players.LocalPlayer

        if LocalPlayer == nil then
            return
        end

        local u3 = MarketplaceService
        local success, err = pcall(function() -- Line: 651; upvalues: u3 (val), LocalPlayer (val), a1 (val)
            u3:SignalGamePassFreeTrialRedeemed(LocalPlayer, a1)
        end)

        if not success then
            warn("[Shop] SignalGamePassFreeTrialRedeemed failed", a1, err)
        end
    end

    local function markGamePassTrialActive(a1) -- Line: 659; upvalues: u41 (val), u42 (val); types: a1: string
        local v1 = u41(false)
        local v2 = table.clone(v1.available)
        local v3 = table.clone(v1.active)
        local v4 = table.clone(
            v1.redeemed or {}
        )
        v2[a1] = nil
        v4[a1] = nil
        v3[a1] = true

        u42({available = v2, active = v3, redeemed = v4})
    end

    local function getTrialRedemptionFailureReason(a1)
        -- Line: 674
        -- upvalues: parseGamePassTrialRedeemErrorCode (upval)
        local v1 = parseGamePassTrialRedeemErrorCode(a1)

        if v1 ~= nil then
            return v1
        end

        if typeof(a1) == "table" then
            local errorMessage = a1.errorMessage

            if type(errorMessage) == "string" then
                return errorMessage
            end

            local responseCode = a1.responseCode

            if responseCode ~= nil then
                return (tostring(responseCode))
            end
        end

        return (tostring(a1))
    end

    local function redeemGamePassTrial_2(a1, a2, a3)
        -- Line: 692
        -- upvalues: u129 (val), FFlagShopUseMockGamePassTrialRedemption (upval)
        -- upvalues: FFlagEnableGamePassTrialUnifiedLogging (upval), InExperienceShop (upval), sendTrialEvent (val)
        -- upvalues: markGamePassTrialActive (val), FFlagEnableFreeTrialTopBarChip (upval), u134 (val)
        -- upvalues: FFlagCloseShopOnTrialRedemption (upval), u142 (val), u141 (val), findTopPicksSectionIndex (upval)
        -- upvalues: u85 (ref), moveItemToPositionInShop (upval), promoteBonusRobuxPackageToTopPicks (upval), u86 (val)
        -- upvalues: u7 (val), sortRobuxPackagesInSections (val), Players (upval), MarketplaceService (upval)
        -- upvalues: u130 (val), redeemGamePassTrial (upval), fetchGamePassTrialAvailabilities (upval), u42 (val)
        -- upvalues: u58 (ref), parseGamePassTrialRedeemErrorCode (upval), FFlagLuaAppEnableGamePassFreeTrials (upval)
        -- upvalues: u148 (val), FFlagRefetchTrialsAfterGamePassPurchase (upval)
        -- upvalues: hydrateGamePassTrialAvailabilities (ref)
        -- types: a1: string, a3: string?
        if u129(false)[a1] then
            return
        end

        local u11 = if typeof(a2) ~= "table" then {} else a2

        if not FFlagShopUseMockGamePassTrialRedemption then
            local u97 = tonumber(a1)

            if u97 == nil then
                warn("[Shop] redeemGamePassTrial skipped, gamePassId is not numeric", a1)
                return
            end

            local u110 = false
            local u113 = 0

            if FFlagEnableGamePassTrialUnifiedLogging then
                local sendGamePassTrialUnifiedEvent_2 = require(InExperienceShop.Analytics.sendGamePassTrialUnifiedEvent)
                u110 = true
                u113 = os.clock()

                sendTrialEvent(sendGamePassTrialUnifiedEvent_2.clickAction, sendGamePassTrialUnifiedEvent_2.trialElement, a1, u11)
            end

            local v1 = table.clone(u129(false))
            v1[a1] = true

            u130(v1)

            local u130_2 = false
            ;((((redeemGamePassTrial.redeemGamePassTrial(u97)):andThen(function()
                -- Line: 745
                -- upvalues: u130_2 (ref), u110 (ref), InExperienceShop (upval), u113 (ref), sendTrialEvent (upval)
                -- upvalues: a1 (val), u11 (val), FFlagEnableFreeTrialTopBarChip (upval), a3 (val), u134 (upval)
                -- upvalues: FFlagCloseShopOnTrialRedemption (upval), u142 (upval), u141 (upval)
                -- upvalues: findTopPicksSectionIndex (upval), u85 (upval), moveItemToPositionInShop (upval)
                -- upvalues: promoteBonusRobuxPackageToTopPicks (upval), u86 (upval), u7 (upval)
                -- upvalues: sortRobuxPackagesInSections (upval), u97 (val), Players (upval), MarketplaceService (upval)
                -- upvalues: fetchGamePassTrialAvailabilities (upval)
                local v1
                u130_2 = true

                if u110 then
                    local sendGamePassTrialUnifiedEvent = require(InExperienceShop.Analytics.sendGamePassTrialUnifiedEvent)
                    v1 = math.floor(((os.clock()) - u113) * 1000)

                    sendTrialEvent(
                        sendGamePassTrialUnifiedEvent.successAction,
                        sendGamePassTrialUnifiedEvent.trialElement,
                        a1,
                        u11,
                        {latencyMs = v1}
                    )
                end

                if FFlagEnableFreeTrialTopBarChip then
                    u134({image = if a3 == nil then "" else a3, gamePassId = a1})
                end

                if FFlagCloseShopOnTrialRedemption then
                    u142(u141(false) + 1)
                end

                v1 = findTopPicksSectionIndex(u85)

                if v1 ~= nil then
                    u85 = moveItemToPositionInShop(u85, v1, a1, "GamePass", 1)
                end

                local v2 = promoteBonusRobuxPackageToTopPicks.promoteBonusRobuxPackageToTopPicks(u85, u86)
                u7((sortRobuxPackagesInSections(v2)))

                local u61 = u97
                local LocalPlayer = Players.LocalPlayer

                if LocalPlayer ~= nil then
                    local u64 = MarketplaceService
                    local success, err = pcall(function()
                        -- Line: 651
                        -- upvalues: u64 (val), LocalPlayer (val), u61 (val)
                        u64:SignalGamePassFreeTrialRedeemed(LocalPlayer, u61)
                    end)

                    if not success then
                        warn("[Shop] SignalGamePassFreeTrialRedeemed failed", u61, err)
                    end
                end

                return fetchGamePassTrialAvailabilities.fetchGamePassTrialAvailabilities(game.GameId)
            end)):andThen(function(a1_2)
                -- Line: 766
                -- upvalues: u42 (upval), u58 (upval), a1 (val), markGamePassTrialActive (upval)
                u42(a1_2)

                u58 = true

                if a1_2.available[a1] then
                    markGamePassTrialActive(a1)
                end
            end)):catch(function(a1_2)
                -- Line: 774
                -- upvalues: a1 (val), u130_2 (ref), markGamePassTrialActive (upval), u110 (ref)
                -- upvalues: InExperienceShop (upval), u113 (ref), sendTrialEvent (upval), u11 (val)
                -- upvalues: parseGamePassTrialRedeemErrorCode (upval), FFlagLuaAppEnableGamePassFreeTrials (upval)
                -- upvalues: u148 (upval), a2 (val), FFlagRefetchTrialsAfterGamePassPurchase (upval), u58 (upval)
                -- upvalues: hydrateGamePassTrialAvailabilities (upval)
                warn("[Shop] redeemGamePassTrial failed", a1, (tostring(a1_2)))

                if u130_2 then
                    markGamePassTrialActive(a1)
                elseif u110 then
                    local v1
                    local sendGamePassTrialUnifiedEvent = require(InExperienceShop.Analytics.sendGamePassTrialUnifiedEvent)
                    local v2 = math.floor(((os.clock()) - u113) * 1000)
                    local v3 = sendTrialEvent
                    local failureAction = sendGamePassTrialUnifiedEvent.failureAction
                    local trialElement = sendGamePassTrialUnifiedEvent.trialElement
                    local v4 = {latencyMs = v2}
                    local v5 = parseGamePassTrialRedeemErrorCode(a1_2)

                    if v5 ~= nil then
                        v1 = v5
                    elseif typeof(a1_2) ~= "table" then
                        v1 = tostring(a1_2)
                    else
                        local errorMessage = a1_2.errorMessage

                        if type(errorMessage) ~= "string" then
                            local responseCode = a1_2.responseCode
                            v1 = if responseCode == nil then tostring(a1_2) else tostring(responseCode)
                        else
                            v1 = errorMessage
                        end
                    end

                    v4.failureReason = v1
                    v3(failureAction, trialElement, a1, u11, v4)
                end

                if FFlagLuaAppEnableGamePassFreeTrials and not u130_2 then
                    u148({
                        gamePassId = a1,
                        errorCode = parseGamePassTrialRedeemErrorCode(a1_2),
                        purchaseContext = a2,
                    })
                end

                if FFlagRefetchTrialsAfterGamePassPurchase and not u130_2 then
                    u58 = false
                    hydrateGamePassTrialAvailabilities()
                end
            end)):finally(function() -- Line: 798; upvalues: a1 (val), u129 (upval), u130 (upval)
                local v1 = table.clone(u129(false))
                v1[a1] = nil

                u130(v1)
            end)

            return
        end

        if FFlagEnableGamePassTrialUnifiedLogging then
            local sendGamePassTrialUnifiedEvent = require(InExperienceShop.Analytics.sendGamePassTrialUnifiedEvent)
            sendTrialEvent(sendGamePassTrialUnifiedEvent.clickAction, sendGamePassTrialUnifiedEvent.trialElement, a1, u11)

            sendTrialEvent(
                sendGamePassTrialUnifiedEvent.successAction,
                sendGamePassTrialUnifiedEvent.trialElement,
                a1,
                u11,
                {latencyMs = 0}
            )
        end

        markGamePassTrialActive(a1)

        if FFlagEnableFreeTrialTopBarChip then
            u134({image = if a3 == nil then "" else a3, gamePassId = a1})
        end

        if FFlagCloseShopOnTrialRedemption then
            u142(u141(false) + 1)
        end

        local v2 = findTopPicksSectionIndex(u85)

        if v2 ~= nil then
            u85 = moveItemToPositionInShop(u85, v2, a1, "GamePass", 1)
        end

        local v3 = promoteBonusRobuxPackageToTopPicks.promoteBonusRobuxPackageToTopPicks(u85, u86)
        u7((sortRobuxPackagesInSections(v3)))

        local u82 = tonumber(a1)

        if u82 ~= nil then
            local LocalPlayer = Players.LocalPlayer

            if LocalPlayer == nil then
                return
            end

            local u85_2 = MarketplaceService
            local success, err = pcall(function() -- Line: 651; upvalues: u85_2 (val), LocalPlayer (val), u82 (val)
                u85_2:SignalGamePassFreeTrialRedeemed(LocalPlayer, u82)
            end)

            if not success then
                warn("[Shop] SignalGamePassFreeTrialRedeemed failed", u82, err)
            end
        end
    end

    local function fetchBonusGamePassOwnershipForPromotionId(a1)
        -- Line: 803
        -- upvalues: FFlagRefetchRobuxWidgetAfterPurchase (upval), u72 (val), ShopDebugLogger (upval), u87 (val)
        -- upvalues: BonusPromotionEligibility (upval), u86 (val), u46 (val), promoteBonusRobuxPackageToTopPicks (upval)
        -- upvalues: u85 (ref), u7 (val), sortRobuxPackagesInSections (val), fetchOwnedGamePass (val), u34 (val)
        -- upvalues: writeOwnership (val)
        -- types: a1: string
        if FFlagRefetchRobuxWidgetAfterPurchase and u72[a1] then
            ShopDebugLogger.logLazy(function() -- Line: 805; upvalues: a1 (val)
                return "fetchBonusGamePassOwnershipForPromotion: skip, poll in flight itemId=" .. a1
            end)
            return
        end

        if u87[a1] then
            return
        end

        u86[a1] = BonusPromotionEligibility.Unknown
        u46(table.clone(u86))

        local v1 = promoteBonusRobuxPackageToTopPicks.promoteBonusRobuxPackageToTopPicks(u85, u86)
        u7((sortRobuxPackagesInSections(v1)))

        v1 = tonumber(a1)

        if v1 ~= nil then
            u87[a1] = true
            ;(((fetchOwnedGamePass(v1)):andThen(function(a1_2)
                -- Line: 826
                -- upvalues: a1 (val), BonusPromotionEligibility (upval), u86 (upval), u46 (upval), u34 (upval)
                -- upvalues: writeOwnership (upval), promoteBonusRobuxPackageToTopPicks (upval), u85 (upval), u7 (upval)
                -- upvalues: sortRobuxPackagesInSections (upval)
                -- types: a1_2: boolean
                local Ineligible = if not a1_2 then
                    BonusPromotionEligibility.Eligible
                else
                    BonusPromotionEligibility.Ineligible
                u86[a1] = Ineligible

                u46(table.clone(u86))

                if (u34(false))[a1] == nil then
                    writeOwnership(a1, a1_2)
                end

                local v1 = promoteBonusRobuxPackageToTopPicks.promoteBonusRobuxPackageToTopPicks(u85, u86)
                u7((sortRobuxPackagesInSections(v1)))
            end)):catch(function(a1_2)
                -- Line: 836
                -- upvalues: a1 (val), BonusPromotionEligibility (upval), u86 (upval), u46 (upval)
                -- upvalues: promoteBonusRobuxPackageToTopPicks (upval), u85 (upval), u7 (upval)
                -- upvalues: sortRobuxPackagesInSections (upval)
                warn("[Shop] fetchBonusGamePassOwnershipForPromotion failed", a1, (tostring(a1_2)))

                u86[a1] = BonusPromotionEligibility.Ineligible
                u46(table.clone(u86))

                local v1 = promoteBonusRobuxPackageToTopPicks.promoteBonusRobuxPackageToTopPicks(u85, u86)
                u7((sortRobuxPackagesInSections(v1)))
            end)):finally(function() -- Line: 841; upvalues: u87 (upval), a1 (val)
                u87[a1] = nil
            end)

            return
        end

        u86[a1] = BonusPromotionEligibility.Ineligible
        u46(table.clone(u86))

        local v2 = promoteBonusRobuxPackageToTopPicks.promoteBonusRobuxPackageToTopPicks(u85, u86)
        u7((sortRobuxPackagesInSections(v2)))
    end

    local function fetchBonusGamePassOwnershipForPromotion(a1)
        -- Line: 846
        -- upvalues: FFlagEnableInExperienceShop (upval), promoteBonusRobuxPackageToTopPicks (upval)
        -- upvalues: fetchBonusGamePassOwnershipForPromotionId (val)
        -- types: a1: table
        if not FFlagEnableInExperienceShop then
            return
        end

        local v1 = promoteBonusRobuxPackageToTopPicks.findFirstBonusRobuxPackage(a1)
        local v2 = if v1 == nil then nil else promoteBonusRobuxPackageToTopPicks.getBonusGamePassId(v1)

        for i, j in if v2 == nil then {} else {v2} do
            fetchBonusGamePassOwnershipForPromotionId(j)
        end
    end

    local function applySections(a1)
        -- Line: 860
        -- upvalues: u85 (ref), promoteBonusRobuxPackageToTopPicks (upval), u86 (val), u7 (val)
        -- upvalues: sortRobuxPackagesInSections (val), fetchBonusGamePassOwnershipForPromotion (val)
        -- types: a1: table
        u85 = promoteBonusRobuxPackageToTopPicks.withoutFeaturedPromotion(a1)
        u7((sortRobuxPackagesInSections((promoteBonusRobuxPackageToTopPicks.promoteBonusRobuxPackageToTopPicks(u85, u86)))))
        fetchBonusGamePassOwnershipForPromotion(u85)
    end

    local function commitShopMetadata(a1)
        -- Line: 870
        -- upvalues: u31 (val), FFlagEnableExperienceShopGlobalIcon (upval), u19 (val), u23 (val), u27 (val)
        u31(a1.notificationFreeTrialTopBarChip == true)

        if FFlagEnableExperienceShopGlobalIcon then
            local metadata = a1.metadata
            u19(metadata)
            u23((if metadata == nil then nil else metadata.inExperienceGlobalIconEnabled) == "true")

            local v1 = false

            if metadata ~= nil then
                v1 = metadata.newOffers == true
            end

            u27(v1)
        end
    end

    local function publishShopHasItems(a1)
        -- Line: 889
        -- upvalues: FFlagHideOfferNotificationsWhenShopEmpty (upval), InExperienceOffers (upval)
        -- upvalues: hasOfferEligibleCategory (upval)
        if FFlagHideOfferNotificationsWhenShopEmpty then
            InExperienceOffers.getOffersStore(false).setShopHasItems(hasOfferEligibleCategory(a1.categories))
        end
    end

    local function buildProductInfoRequestsForHydration(a1, a2)
        -- Line: 895
        -- upvalues: InExperienceShop (upval), FFlagEnableInExperienceShop (upval)
        -- types: a1: table, a2: table
        local refreshShopItems = require(InExperienceShop.Api.refreshShopItems)
        local hydrateRobuxBonusItems = require(InExperienceShop.Api.hydrateRobuxBonusItems)
        local v1 = refreshShopItems.buildRequestsFromSections(a1)

        if FFlagEnableInExperienceShop then
            hydrateRobuxBonusItems.appendBonusItemRequests(v1, a1)
        end

        refreshShopItems.appendFailedItemRequests(v1, a2)

        return v1
    end

    local function applyStreamingProductInfoResult(a1, a2, a3)
        -- Line: 909
        -- upvalues: InExperienceShop (upval), FFlagEnableInExperienceShop (upval)
        -- types: a1: table, a3: table
        local refreshShopItems = require(InExperienceShop.Api.refreshShopItems)
        local hydrateRobuxBonusItems = require(InExperienceShop.Api.hydrateRobuxBonusItems)
        local makeRequestKey = require(InExperienceShop.Api.shopItemMapping).makeRequestKey
        local v1 = makeRequestKey(a2.request.id, a2.request.infoType)
        local v2 = {}
        local v3 = {}

        for i, j in a3 do
            if makeRequestKey(j.id, j.infoType) ~= v1 then
                table.insert(v3, j)
            else
                table.insert(v2, j)
            end
        end

        local v4 = refreshShopItems.mergeProductInfoIntoSections(
            a1,
            {a2}
        )
        local v5, v6 = refreshShopItems.insertRecoveredItemsIntoSections(
            if not FFlagEnableInExperienceShop then
                v4
            else
                hydrateRobuxBonusItems.mergeBonusItemDetailsIntoSections(
                    v4,
                    {a2}
                ),
            {a2},
            v2
        )

        for k, n in v6 do
            table.insert(v3, n)
        end

        return v5, v3
    end

    local function routeStreamMultiGetProductInfo(a1, a2)
        -- Line: 944
        -- upvalues: FFlagShopUseMockData (upval), FFlagShopUseMockMultiGetProductInfo (upval)
        -- upvalues: MockMultiGetProductInfo (upval), streamMultiGetProductInfo (upval)
        -- types: a1: table, a2: function
        if FFlagShopUseMockData and FFlagShopUseMockMultiGetProductInfo then
            return MockMultiGetProductInfo.streamMultiGetProductInfo(
                a1,
                {onResult = a2},
                0
            )
        end

        return streamMultiGetProductInfo(
            a1,
            {onResult = a2}
        )
    end

    local function streamProductInfoIntoSections(a1, a2, a3, a4)
        -- Line: 954
        -- upvalues: u83 (ref), u82 (ref), u85 (ref), promoteBonusRobuxPackageToTopPicks (upval), u86 (val), u7 (val)
        -- upvalues: sortRobuxPackagesInSections (val), fetchBonusGamePassOwnershipForPromotion (val)
        -- upvalues: routeStreamMultiGetProductInfo (val), applyStreamingProductInfoResult (val), u84 (ref)
        -- upvalues: logCounter (upval), ProductInfoFailedItemsCounter (upval)
        -- types: a1: table, a2: table, a3: table, a4: function?
        if #a2 == 0 then
            if a4 then
                a4(a3)
            end

            return
        end

        u83 = true
        local u9 = a1
        local u10 = a3
        local u11 = nil
        local u12 = false
        local u13 = u82

        local function flushPendingSections()
            -- Line: 974
            -- upvalues: u12 (ref), u11 (ref), u13 (val), u82 (upval), u85 (upval)
            -- upvalues: promoteBonusRobuxPackageToTopPicks (upval), u86 (upval), u7 (upval)
            -- upvalues: sortRobuxPackagesInSections (upval), fetchBonusGamePassOwnershipForPromotion (upval)
            u12 = false

            if u11 ~= nil and u13 == u82 then
                local v1 = u11
                u85 = promoteBonusRobuxPackageToTopPicks.withoutFeaturedPromotion(v1)
                local v2 = promoteBonusRobuxPackageToTopPicks.promoteBonusRobuxPackageToTopPicks(u85, u86)

                u7((sortRobuxPackagesInSections(v2)))
                fetchBonusGamePassOwnershipForPromotion(u85)
            end

            u11 = nil
        end

        local function scheduleFlush(a1)
            -- Line: 982
            -- upvalues: u11 (ref), u12 (ref), flushPendingSections (val)
            -- types: a1: table
            u11 = a1

            if u12 then
                return
            end

            u12 = true
            task.delay(0.05, flushPendingSections)
        end

        ;((routeStreamMultiGetProductInfo(
            a2,
            function(a1)
                -- Line: 991
                -- upvalues: u9 (ref), u10 (ref), applyStreamingProductInfoResult (upval), u11 (ref), u12 (ref)
                -- upvalues: flushPendingSections (val)
                local v1, v2 = applyStreamingProductInfoResult(u9, a1, u10)
                u10 = v2
                u11 = v1

                if u12 then
                    return
                end

                u12 = true
                task.delay(0.05, flushPendingSections)
            end
        )):andThen(function(a1)
            -- Line: 996
            -- upvalues: u12 (ref), u11 (ref), u13 (val), u82 (upval), u85 (upval)
            -- upvalues: promoteBonusRobuxPackageToTopPicks (upval), u86 (upval), u7 (upval)
            -- upvalues: sortRobuxPackagesInSections (upval), fetchBonusGamePassOwnershipForPromotion (upval)
            -- upvalues: u83 (upval), a4 (val), u84 (upval), u9 (ref), u10 (ref), logCounter (upval)
            -- upvalues: ProductInfoFailedItemsCounter (upval)
            -- types: a1: table
            local v1, v2
            u12 = false

            if u11 ~= nil and u13 == u82 then
                v1 = u11
                u85 = promoteBonusRobuxPackageToTopPicks.withoutFeaturedPromotion(v1)
                v2 = promoteBonusRobuxPackageToTopPicks.promoteBonusRobuxPackageToTopPicks(u85, u86)

                u7((sortRobuxPackagesInSections(v2)))
                fetchBonusGamePassOwnershipForPromotion(u85)
            end

            u11 = nil

            if u13 ~= u82 then
                u83 = false

                if a4 then
                    a4(u84)
                end

                return
            end

            v1 = u9
            u85 = promoteBonusRobuxPackageToTopPicks.withoutFeaturedPromotion(v1)
            v2 = promoteBonusRobuxPackageToTopPicks.promoteBonusRobuxPackageToTopPicks(u85, u86)

            u7((sortRobuxPackagesInSections(v2)))
            fetchBonusGamePassOwnershipForPromotion(u85)

            u84 = u10

            if #u10 > 0 then
                logCounter(ProductInfoFailedItemsCounter, #u10)
            end

            u83 = false

            if a4 then
                a4(u10)
            end
        end)):catch(function(a1)
            -- Line: 1015
            -- upvalues: u12 (ref), u11 (ref), u13 (val), u82 (upval), u85 (upval)
            -- upvalues: promoteBonusRobuxPackageToTopPicks (upval), u86 (upval), u7 (upval)
            -- upvalues: sortRobuxPackagesInSections (upval), fetchBonusGamePassOwnershipForPromotion (upval)
            -- upvalues: u83 (upval), a4 (val), u10 (ref)
            warn("[Shop] streamProductInfoIntoSections failed", (tostring(a1)))

            u12 = false

            if u11 ~= nil and u13 == u82 then
                local v1 = u11
                u85 = promoteBonusRobuxPackageToTopPicks.withoutFeaturedPromotion(v1)
                local v2 = promoteBonusRobuxPackageToTopPicks.promoteBonusRobuxPackageToTopPicks(u85, u86)

                u7((sortRobuxPackagesInSections(v2)))
                fetchBonusGamePassOwnershipForPromotion(u85)
            end

            u11 = nil
            u83 = false

            if a4 then
                a4(u10)
            end
        end)
    end

    local function finishWidgetFetch(a1) -- Line: 1025; upvalues: u78 (ref), u81 (ref), u80 (ref); types: a1: number
        u78 = a1 == u81
        u80 = not u78
    end

    local function isFailedItemOnScreen(a1) -- Line: 1030; upvalues: u85 (ref); types: a1: table?
        if a1 ~= nil and #a1 ~= 0 then
            local itemType
            local v1 = {}
            local v2 = nil
            local v3 = nil

            for i, j in u85, v2, v3 do
                for k, n in j.items do
                    itemType = n.itemType
                    v1[(("%*:%*"):format(itemType, n.id))] = true
                end
            end

            for m, i5 in a1 do
                if v1[("%*:%*"):format(i5.itemType, i5.id)] then
                    return true
                end
            end

            return false
        end

        return false
    end

    local function runShopFetch(a1, a2, a3)
        -- Line: 1048
        -- upvalues: u78 (ref), u77 (ref), u80 (ref), u81 (ref), u11 (val), u15 (val), FFlagShopUseMockData (upval)
        -- upvalues: Errors (upval), isFailedItemOnScreen (val), u82 (ref), u3 (val), u85 (ref)
        -- upvalues: promoteBonusRobuxPackageToTopPicks (upval), u86 (val), u7 (val), sortRobuxPackagesInSections (val)
        -- upvalues: fetchBonusGamePassOwnershipForPromotion (val), u31 (val)
        -- upvalues: FFlagEnableExperienceShopGlobalIcon (upval), u19 (val), u23 (val), u27 (val)
        -- upvalues: FFlagHideOfferNotificationsWhenShopEmpty (upval), InExperienceOffers (upval)
        -- upvalues: hasOfferEligibleCategory (upval), u84 (ref), FFlagLuaAppEnableGamePassFreeTrials (upval)
        -- upvalues: FFlagShopUseMockGamePassTrialAvailabilities (upval), u58 (ref), u57 (ref), u42 (val)
        -- upvalues: FFlagEnableGamePassTrialUnifiedLogging (upval), u67 (val), hydrateGamePassTrialAvailabilities (ref)
        -- upvalues: FFlagEnableOffersPrefetch (upval), u250 (upval)
        -- types: a1: function, a2: function, a3: string
        if not u78 and not u77 then
            u77 = true
            local u6 = u80
            local u7_2 = u81

            if not u6 then
                u11(true)
                u15(nil)
            end

            ;((if not FFlagShopUseMockData then a1() else a2()):andThen(function(a1)
                -- Line: 1063
                -- upvalues: Errors (upval), a3 (val), u6 (val), isFailedItemOnScreen (upval), u77 (upval), u82 (upval)
                -- upvalues: u3 (upval), u85 (upval), promoteBonusRobuxPackageToTopPicks (upval), u86 (upval)
                -- upvalues: u7 (upval), sortRobuxPackagesInSections (upval)
                -- upvalues: fetchBonusGamePassOwnershipForPromotion (upval), u31 (upval)
                -- upvalues: FFlagEnableExperienceShopGlobalIcon (upval), u19 (upval), u23 (upval), u27 (upval)
                -- upvalues: FFlagHideOfferNotificationsWhenShopEmpty (upval), InExperienceOffers (upval)
                -- upvalues: hasOfferEligibleCategory (upval), u84 (upval), u11 (upval), u7_2 (val), u78 (upval)
                -- upvalues: u81 (upval), u80 (upval), FFlagLuaAppEnableGamePassFreeTrials (upval)
                -- upvalues: FFlagShopUseMockGamePassTrialAvailabilities (upval), u58 (upval), u57 (upval), u42 (upval)
                -- upvalues: FFlagEnableGamePassTrialUnifiedLogging (upval), u67 (upval)
                -- upvalues: hydrateGamePassTrialAvailabilities (upval), FFlagEnableOffersPrefetch (upval), u250 (upval)
                local v1 = false

                if type(a1) == "table" then
                    v1 = false

                    if type(a1.categories) == "table" then
                        v1 = type(a1.sections) == "table"
                    end
                end

                if not v1 then
                    return Errors.rejectSchema(string.format("createInExperienceShopStore: %s payload missing categories/sections", a3), a1)
                end

                if u6 and isFailedItemOnScreen(a1.failedItems) then
                    warn("[Shop] stale widget refetch missing on-screen items", #a1.failedItems)

                    u77 = false

                    return
                end

                u82 = u82 + 1
                u3(a1.categories)

                local sections_2 = a1.sections
                u85 = promoteBonusRobuxPackageToTopPicks.withoutFeaturedPromotion(sections_2)
                local v2 = promoteBonusRobuxPackageToTopPicks.promoteBonusRobuxPackageToTopPicks(u85, u86)

                u7((sortRobuxPackagesInSections(v2)))
                fetchBonusGamePassOwnershipForPromotion(u85)
                u31(a1.notificationFreeTrialTopBarChip == true)

                if FFlagEnableExperienceShopGlobalIcon then
                    local metadata = a1.metadata
                    u19(metadata)

                    local v3 = (if metadata == nil then nil else metadata.inExperienceGlobalIconEnabled)
                        == "true"
                    u23(v3)

                    local v4 = u27
                    local v5 = false

                    if metadata ~= nil then
                        v5 = metadata.newOffers == true
                    end

                    v4(v5)
                end

                if FFlagHideOfferNotificationsWhenShopEmpty then
                    InExperienceOffers.getOffersStore(false).setShopHasItems(hasOfferEligibleCategory(a1.categories))
                end

                u84 = a1.failedItems or {}
                u11(false)

                u77 = false
                u78 = u7_2 == u81
                u80 = not u78

                if not FFlagLuaAppEnableGamePassFreeTrials then
                    v1 = false
                elseif not FFlagShopUseMockGamePassTrialAvailabilities then
                    local gamePassTrialAvailabilities = a1.gamePassTrialAvailabilities

                    if gamePassTrialAvailabilities == nil or u58 then
                        v1 = false
                    elseif not u57 then
                        u42(gamePassTrialAvailabilities)

                        u58 = true

                        if FFlagEnableGamePassTrialUnifiedLogging then
                            u67("settled")
                        end

                        v1 = true
                    else
                        v1 = false
                    end
                else
                    v1 = false
                end

                if not v1 then
                    hydrateGamePassTrialAvailabilities()
                end

                if not FFlagEnableOffersPrefetch then
                    InExperienceOffers.getOffersStore(false).fetchOffers(u250)
                end
            end)):catch(function(a1)
                -- Line: 1099
                -- upvalues: u6 (val), u77 (upval), u15 (upval), u3 (upval), u7 (upval), u84 (upval), u11 (upval)
                if u6 then
                    warn("[Shop] stale widget refetch failed", (tostring(a1)))

                    u77 = false

                    return
                end

                u15(a1)
                u3({})
                u7({})

                u84 = {}
                u11(false)

                u77 = false
            end)
        end
    end

    local function runPartialDisplayShopFetch(a1, a2, a3)
        -- Line: 1117
        -- upvalues: u78 (ref), u77 (ref), u81 (ref), u11 (val), u15 (val), FFlagShopUseMockData (upval), Errors (upval)
        -- upvalues: u3 (val), u85 (ref), promoteBonusRobuxPackageToTopPicks (upval), u86 (val), u7 (val)
        -- upvalues: sortRobuxPackagesInSections (val), fetchBonusGamePassOwnershipForPromotion (val), u31 (val)
        -- upvalues: FFlagEnableExperienceShopGlobalIcon (upval), u19 (val), u23 (val), u27 (val)
        -- upvalues: FFlagHideOfferNotificationsWhenShopEmpty (upval), InExperienceOffers (upval)
        -- upvalues: hasOfferEligibleCategory (upval), u84 (ref), u80 (ref), FFlagLuaAppEnableGamePassFreeTrials (upval)
        -- upvalues: FFlagShopUseMockGamePassTrialAvailabilities (upval), u58 (ref), u57 (ref), u42 (val)
        -- upvalues: FFlagEnableGamePassTrialUnifiedLogging (upval), u67 (val), hydrateGamePassTrialAvailabilities (ref)
        -- upvalues: FFlagEnableOffersPrefetch (upval), u250 (upval), buildProductInfoRequestsForHydration (val)
        -- upvalues: streamProductInfoIntoSections (val)
        -- types: a1: function, a2: function, a3: string
        if not u78 and not u77 then
            u77 = true
            local u6 = u81

            u11(true)
            u15(nil)

            ;((if not FFlagShopUseMockData then a1() else a2()):andThen(function(a1)
                -- Line: 1133
                -- upvalues: Errors (upval), a3 (val), u3 (upval), u85 (upval)
                -- upvalues: promoteBonusRobuxPackageToTopPicks (upval), u86 (upval), u7 (upval)
                -- upvalues: sortRobuxPackagesInSections (upval), fetchBonusGamePassOwnershipForPromotion (upval)
                -- upvalues: u31 (upval), FFlagEnableExperienceShopGlobalIcon (upval), u19 (upval), u23 (upval)
                -- upvalues: u27 (upval), FFlagHideOfferNotificationsWhenShopEmpty (upval), InExperienceOffers (upval)
                -- upvalues: hasOfferEligibleCategory (upval), u84 (upval), u11 (upval), u77 (upval), u6 (val)
                -- upvalues: u78 (upval), u81 (upval), u80 (upval), FFlagLuaAppEnableGamePassFreeTrials (upval)
                -- upvalues: FFlagShopUseMockGamePassTrialAvailabilities (upval), u58 (upval), u57 (upval), u42 (upval)
                -- upvalues: FFlagEnableGamePassTrialUnifiedLogging (upval), u67 (upval)
                -- upvalues: hydrateGamePassTrialAvailabilities (upval), FFlagEnableOffersPrefetch (upval), u250 (upval)
                -- upvalues: buildProductInfoRequestsForHydration (upval), streamProductInfoIntoSections (upval)
                local v1 = false

                if type(a1) == "table" then
                    v1 = false

                    if type(a1.categories) == "table" then
                        v1 = type(a1.sections) == "table"
                    end
                end

                if not v1 then
                    return Errors.rejectSchema(string.format("createInExperienceShopStore: %s payload missing categories/sections", a3), a1)
                end

                u3(a1.categories)

                local sections_2 = a1.sections
                u85 = promoteBonusRobuxPackageToTopPicks.withoutFeaturedPromotion(sections_2)
                local v2 = promoteBonusRobuxPackageToTopPicks.promoteBonusRobuxPackageToTopPicks(u85, u86)

                u7((sortRobuxPackagesInSections(v2)))
                fetchBonusGamePassOwnershipForPromotion(u85)
                u31(a1.notificationFreeTrialTopBarChip == true)

                if FFlagEnableExperienceShopGlobalIcon then
                    local metadata = a1.metadata
                    u19(metadata)

                    local v3 = (if metadata == nil then nil else metadata.inExperienceGlobalIconEnabled)
                        == "true"
                    u23(v3)

                    local v4 = u27
                    local v5 = false

                    if metadata ~= nil then
                        v5 = metadata.newOffers == true
                    end

                    v4(v5)
                end

                if FFlagHideOfferNotificationsWhenShopEmpty then
                    InExperienceOffers.getOffersStore(false).setShopHasItems(hasOfferEligibleCategory(a1.categories))
                end

                u84 = a1.failedItems or {}
                u11(false)

                u77 = false
                u78 = u6 == u81
                u80 = not u78

                if not FFlagLuaAppEnableGamePassFreeTrials then
                    v1 = false
                elseif not FFlagShopUseMockGamePassTrialAvailabilities then
                    local gamePassTrialAvailabilities = a1.gamePassTrialAvailabilities

                    if gamePassTrialAvailabilities == nil or u58 then
                        v1 = false
                    elseif not u57 then
                        u42(gamePassTrialAvailabilities)

                        u58 = true

                        if FFlagEnableGamePassTrialUnifiedLogging then
                            u67("settled")
                        end

                        v1 = true
                    else
                        v1 = false
                    end
                else
                    v1 = false
                end

                if not v1 then
                    hydrateGamePassTrialAvailabilities()
                end

                if not FFlagEnableOffersPrefetch then
                    InExperienceOffers.getOffersStore(false).fetchOffers(u250)
                end

                v1 = u85
                v2 = buildProductInfoRequestsForHydration(v1, u84)

                streamProductInfoIntoSections(v1, v2, u84, nil)
            end)):catch(function(a1)
                -- Line: 1164
                -- upvalues: u15 (upval), u3 (upval), u7 (upval), u84 (upval), u11 (upval), u77 (upval)
                u15(a1)
                u3({})
                u7({})

                u84 = {}
                u11(false)

                u77 = false
            end)
        end
    end

    local function fetchAllShopData_2()
        -- Line: 1174
        -- upvalues: u80 (ref), FFlagEnablePartialDisplayInExperienceShop (upval), runPartialDisplayShopFetch (val)
        -- upvalues: fetchShopWidgetsOnly (upval), MockFetchAllShopData (upval), runShopFetch (val)
        -- upvalues: fetchAllShopData (upval)
        if u80 then
            return
        end

        local v1 = FFlagEnablePartialDisplayInExperienceShop

        if if typeof(v1) ~= "function" then v1 else v1() then
            runPartialDisplayShopFetch(fetchShopWidgetsOnly, MockFetchAllShopData.fetchShopWidgetsOnly, "fetchAllShopData")
            return
        end

        runShopFetch(fetchAllShopData, MockFetchAllShopData.fetchAllShopData, "fetchAllShopData")
    end

    local function prefetchWidgetsOnly()
        -- Line: 1189
        -- upvalues: u80 (ref), runShopFetch (val), fetchShopWidgetsOnly (upval), MockFetchAllShopData (upval)
        if u80 then
            return
        end

        runShopFetch(fetchShopWidgetsOnly, MockFetchAllShopData.fetchShopWidgetsOnly, "prefetchWidgetsOnly")
    end

    local function refreshShopItemInfo()
        -- Line: 1215
        -- upvalues: u78 (ref), u79 (ref), u83 (ref), InExperienceShop (upval), u85 (ref), u6 (val)
        -- upvalues: FFlagEnableInExperienceShop (upval), u84 (ref), FFlagEnablePartialDisplayInExperienceShop (upval)
        -- upvalues: streamProductInfoIntoSections (val), FFlagShopUseMockData (upval)
        -- upvalues: FFlagShopUseMockMultiGetProductInfo (upval), MockMultiGetProductInfo (upval)
        -- upvalues: multiGetProductInfo (upval), u82 (ref), promoteBonusRobuxPackageToTopPicks (upval), u86 (val)
        -- upvalues: u7 (val), sortRobuxPackagesInSections (val), fetchBonusGamePassOwnershipForPromotion (val)
        if u78 and not u79 and not u83 then
            local refreshShopItems = require(InExperienceShop.Api.refreshShopItems)
            local hydrateRobuxBonusItems = require(InExperienceShop.Api.hydrateRobuxBonusItems)
            local u19 = if not (#u85 > 0) then u6(false) else u85
            local v1 = refreshShopItems.buildRequestsFromSections(u19)

            if FFlagEnableInExperienceShop then
                hydrateRobuxBonusItems.appendBonusItemRequests(v1, u19)
            end

            local u31 = u84
            refreshShopItems.appendFailedItemRequests(v1, u31)

            if #v1 == 0 then
                return
            end

            u79 = true
            local v2 = FFlagEnablePartialDisplayInExperienceShop

            if if typeof(v2) ~= "function" then v2 else v2() then
                streamProductInfoIntoSections(
                    u19,
                    v1,
                    u31,
                    function() -- Line: 1240; upvalues: u79 (upval)
                        u79 = false
                    end
                )
                return
            end

            local v3 = if not FFlagShopUseMockData then
                multiGetProductInfo(v1)
            else
                if not FFlagShopUseMockMultiGetProductInfo then
                    multiGetProductInfo(v1)
                else
                    MockMultiGetProductInfo.multiGetProductInfo(v1, 0)
            local u73 = u82

            ;(v3:andThen(function(a1)
                -- Line: 1256
                -- upvalues: u73 (val), u82 (upval), u79 (upval), refreshShopItems (val), u19 (val)
                -- upvalues: FFlagEnableInExperienceShop (upval), hydrateRobuxBonusItems (val), u31 (val), u84 (upval)
                -- upvalues: u85 (upval), promoteBonusRobuxPackageToTopPicks (upval), u86 (upval), u7 (upval)
                -- upvalues: sortRobuxPackagesInSections (upval), fetchBonusGamePassOwnershipForPromotion (upval)
                if u73 ~= u82 then
                    u79 = false
                    return
                end

                local v1 = refreshShopItems.mergeProductInfoIntoSections(u19, a1)
                local v2, v3 = refreshShopItems.insertRecoveredItemsIntoSections(if not FFlagEnableInExperienceShop then v1 else hydrateRobuxBonusItems.mergeBonusItemDetailsIntoSections(v1, a1), a1, u31)
                u84 = v3
                u85 = promoteBonusRobuxPackageToTopPicks.withoutFeaturedPromotion(v2)
                local v4 = promoteBonusRobuxPackageToTopPicks.promoteBonusRobuxPackageToTopPicks(u85, u86)

                u7((sortRobuxPackagesInSections(v4)))
                fetchBonusGamePassOwnershipForPromotion(u85)

                u79 = false
            end)):catch(function(a1) -- Line: 1271; upvalues: u79 (upval)
                warn("[Shop] refreshShopItemInfo failed", (tostring(a1)))

                u79 = false
            end)
        end
    end

    local function onShopOpened()
        -- Line: 1285
        -- upvalues: FFlagOfferNineDotActivityIndicator (upval), FFlagOfferNotifyOnGlobalIcon (upval)
        -- upvalues: InExperienceOffers (upval), FFlagEnableShopExposureLogging (upval), Parent (upval)
        -- upvalues: FStringExperienceShopLayer1 (upval), FStringExperienceShopLayer2 (upval)
        -- upvalues: FFlagEnableShopFlagLinkedExposureLogging (upval), FStringExperienceShopFlagLinkedLayer (upval)
        -- upvalues: FFlagLuaAppEnableGamePassFreeTrials (upval), u58 (ref), u78 (ref), u57 (ref)
        -- upvalues: hydrateGamePassTrialAvailabilities (ref), u68 (ref), u80 (ref), runShopFetch (val)
        -- upvalues: fetchAllShopData (upval), MockFetchAllShopData (upval)
        -- upvalues: FFlagEnablePartialDisplayInExperienceShop (upval), runPartialDisplayShopFetch (val)
        -- upvalues: fetchShopWidgetsOnly (upval), refreshShopItemInfo (val)
        if FFlagOfferNineDotActivityIndicator or FFlagOfferNotifyOnGlobalIcon then
            InExperienceOffers.getOffersStore(false).markInExperienceShopOpened()
        end

        if FFlagEnableShopExposureLogging then
            local IXPServiceWrapper = require(Parent.IxpServiceWrapper).IXPServiceWrapper

            for i, j in {FStringExperienceShopLayer1, FStringExperienceShopLayer2} do
                if j ~= "" then
                    IXPServiceWrapper:LogUserLayerExposure(j)
                end
            end
        end

        if FFlagEnableShopFlagLinkedExposureLogging and FStringExperienceShopFlagLinkedLayer ~= "" then
            (require(Parent.IxpServiceWrapper)).IXPServiceWrapper:LogFlagLinkedUserLayerExposure(FStringExperienceShopFlagLinkedLayer)
        end

        if FFlagLuaAppEnableGamePassFreeTrials and not u58 then
            if not u78 or u57 then
                u68 = true
            else
                hydrateGamePassTrialAvailabilities()
            end
        end

        if u80 then
            runShopFetch(fetchAllShopData, MockFetchAllShopData.fetchAllShopData, "fetchAllShopData")
        elseif not u80 then
            local v1 = FFlagEnablePartialDisplayInExperienceShop

            if not (if typeof(v1) ~= "function" then v1 else v1()) then
                runShopFetch(fetchAllShopData, MockFetchAllShopData.fetchAllShopData, "fetchAllShopData")
            else
                runPartialDisplayShopFetch(fetchShopWidgetsOnly, MockFetchAllShopData.fetchShopWidgetsOnly, "fetchAllShopData")
            end
        end

        refreshShopItemInfo()
    end

    local function refreshRobuxWidgetsAfterPurchase()
        -- Line: 1322
        -- upvalues: FFlagRefetchRobuxWidgetAfterPurchase (upval), Promise (upval), u78 (ref), u80 (ref), u73 (ref)
        -- upvalues: ShopDebugLogger (upval), FFlagShopUseMockData (upval), MockFetchAllShopData (upval)
        -- upvalues: fetchRobuxWidgetsAfterPurchase (upval), mergeRobuxShopData (upval), u2 (val), u85 (ref), u3 (val)
        -- upvalues: promoteBonusRobuxPackageToTopPicks (upval), u86 (val), u7 (val), sortRobuxPackagesInSections (val)
        -- upvalues: fetchBonusGamePassOwnershipForPromotion (val)
        if not FFlagRefetchRobuxWidgetAfterPurchase then
            return Promise.resolve()
        end

        if not u78 and not u80 then
            return Promise.resolve()
        end

        if u73 then
            return Promise.resolve()
        end

        u73 = true
        ShopDebugLogger.log("refreshRobuxWidgetsAfterPurchase: start")

        return (((if not FFlagShopUseMockData then fetchRobuxWidgetsAfterPurchase.fetchRobuxWidgetsAfterPurchase() else MockFetchAllShopData.fetchRobuxWidgetsAfterPurchase(0)):andThen(function(a1)
            -- Line: 1340
            -- upvalues: ShopDebugLogger (upval), mergeRobuxShopData (upval), u2 (upval), u85 (upval), u3 (upval)
            -- upvalues: promoteBonusRobuxPackageToTopPicks (upval), u86 (upval), u7 (upval)
            -- upvalues: sortRobuxPackagesInSections (upval), fetchBonusGamePassOwnershipForPromotion (upval)
            local v1
            local v2 = false

            if type(a1) == "table" then
                v2 = false

                if type(a1.categories) == "table" then
                    v2 = type(a1.sections) == "table"
                end
            end

            if not v2 then
                ShopDebugLogger.log("refreshRobuxWidgetsAfterPurchase: skip, invalid payload")
                return
            end

            v2, v1 = mergeRobuxShopData(u2(false), u85, a1)
            u3(v2)

            u85 = promoteBonusRobuxPackageToTopPicks.withoutFeaturedPromotion(v1)
            local v3 = promoteBonusRobuxPackageToTopPicks.promoteBonusRobuxPackageToTopPicks(u85, u86)

            u7((sortRobuxPackagesInSections(v3)))
            fetchBonusGamePassOwnershipForPromotion(u85)
        end)):catch(function(a1) -- Line: 1350; upvalues: ShopDebugLogger (upval)
            ShopDebugLogger.logLazy(function() -- Line: 1351; upvalues: a1 (val)
                return "refreshRobuxWidgetsAfterPurchase: failed err=" .. tostring(a1)
            end)
        end)):finally(function() -- Line: 1355; upvalues: u73 (upval)
            u73 = false
        end)
    end

    local function markWidgetDataStale() -- Line: 1360; upvalues: u81 (ref), u78 (ref), u80 (ref)
        u81 = u81 + 1

        if u78 then
            u78 = false
            u80 = true
        end
    end

    function pollOwnershipUntilTrue(a1, a2, a3, a4)
        -- Line: 1375
        -- upvalues: Promise (upval), pollOwnershipUntilTrue (val), Constants (upval)
        -- types: a1: function, a2: number, a3: number, a4: number
        return ((a1(a2)):andThen(function(a1_2)
            -- Line: 1382
            -- upvalues: a3 (val), Promise (upval), a4 (val), pollOwnershipUntilTrue (upval), a1 (val), a2 (val)
            -- upvalues: Constants (upval)
            -- types: a1_2: boolean
            if a1_2 then
                return true
            end

            if a3 <= 1 then
                return false
            end

            local v1 = a4

            return (Promise.delay(v1)):andThen(function()
                -- Line: 1389
                -- upvalues: pollOwnershipUntilTrue (upval), a1 (upval), a2 (upval), a3 (upval), a4 (upval)
                -- upvalues: Constants (upval)
                return pollOwnershipUntilTrue(a1, a2, a3 - 1, a4 * Constants.POLL_BACKOFF_MULTIPLIER)
            end)
        end)):catch(function(a1_2)
            -- Line: 1398
            -- upvalues: a3 (val), a2 (val), Promise (upval), a4 (val), pollOwnershipUntilTrue (upval), a1 (val)
            -- upvalues: Constants (upval)
            if a3 <= 1 then
                warn("[Shop] pollOwnershipUntilTrue exhausted with engine error", a2, (tostring(a1_2)))
                return nil
            end

            local v1 = a4

            return (Promise.delay(v1)):andThen(function()
                -- Line: 1403
                -- upvalues: pollOwnershipUntilTrue (upval), a1 (upval), a2 (upval), a3 (upval), a4 (upval)
                -- upvalues: Constants (upval)
                return pollOwnershipUntilTrue(a1, a2, a3 - 1, a4 * Constants.POLL_BACKOFF_MULTIPLIER)
            end)
        end)
    end

    local function pollGamePassOwnershipAfterPurchase(a1, a2, a3, a4, a5)
        -- Line: 1419
        -- upvalues: u72 (val), ShopDebugLogger (upval), pollOwnershipUntilTrue (val), Constants (upval)
        -- upvalues: writeOwnership (val), FFlagRefetchTrialsAfterGamePassPurchase (upval), u42 (val)
        -- upvalues: reconcileTrials (val), u41 (val), u58 (ref), hydrateGamePassTrialAvailabilities (ref)
        -- upvalues: FFlagRefetchShopWidgetsAfterPassPurchase (upval), u81 (ref), u78 (ref), u80 (ref), Players (upval)
        -- upvalues: MarketplaceService (upval), Promise (upval)
        -- types: a1: string, a2: number, a3: function, a4: boolean?, a5: function?
        if u72[a1] then
            ShopDebugLogger.logLazy(function() -- Line: 1427; upvalues: a1 (val)
                return "pollGamePassOwnership: already in flight itemId=" .. a1
            end)
            return
        end

        local u13 = tonumber(a1)

        if u13 == nil then
            ShopDebugLogger.logLazy(function() -- Line: 1434; upvalues: a1 (val)
                return "pollGamePassOwnership: skip invalid itemId=" .. a1
            end)
            return
        end

        u72[a1] = true
        ShopDebugLogger.logLazy(function() -- Line: 1441; upvalues: a1 (val), a2 (val), a4 (val)
            return "pollGamePassOwnership: start itemId="
                .. a1
                    .. " maxAttempts="
                        .. (tostring(a2)) .. " signalOnSuccess=" .. tostring(a4 == true)
        end)

        Promise.delay(Constants.POLL_INITIAL_DELAY_SECONDS):andThen(function()
            -- Line: 1450
            -- upvalues: pollOwnershipUntilTrue (upval), a3 (val), u13 (val), a2 (val), Constants (upval)
            -- upvalues: ShopDebugLogger (upval), a1 (val), writeOwnership (upval)
            -- upvalues: FFlagRefetchTrialsAfterGamePassPurchase (upval), u42 (upval), reconcileTrials (upval)
            -- upvalues: u41 (upval), u58 (upval), hydrateGamePassTrialAvailabilities (upval)
            -- upvalues: FFlagRefetchShopWidgetsAfterPassPurchase (upval), u81 (upval), u78 (upval), u80 (upval)
            -- upvalues: a5 (val), a4 (val), Players (upval), MarketplaceService (upval), u72 (upval)
            ((pollOwnershipUntilTrue(a3, u13, a2, Constants.POLL_INITIAL_DELAY_SECONDS)):andThen(function(a1_2)
                -- Line: 1452
                -- upvalues: ShopDebugLogger (upval), a1 (upval), writeOwnership (upval)
                -- upvalues: FFlagRefetchTrialsAfterGamePassPurchase (upval), u42 (upval), reconcileTrials (upval)
                -- upvalues: u41 (upval), u58 (upval), hydrateGamePassTrialAvailabilities (upval)
                -- upvalues: FFlagRefetchShopWidgetsAfterPassPurchase (upval), u81 (upval), u78 (upval), u80 (upval)
                -- upvalues: a5 (upval), a4 (upval), Players (upval), MarketplaceService (upval), u13 (upval)
                -- types: a1_2: boolean?
                ShopDebugLogger.logLazy(function() -- Line: 1453; upvalues: a1 (upval), a1_2 (val)
                    return "pollGamePassOwnership: result itemId=" .. a1 .. " owned=" .. tostring(a1_2)
                end)

                if a1_2 ~= true then
                    return
                end

                writeOwnership(a1, a1_2)

                if FFlagRefetchTrialsAfterGamePassPurchase then
                    u42((reconcileTrials(u41(false))))

                    u58 = false
                    hydrateGamePassTrialAvailabilities()
                end

                if FFlagRefetchShopWidgetsAfterPassPurchase then
                    u81 = u81 + 1

                    if u78 then
                        u78 = false
                        u80 = true
                    end
                end

                if a5 ~= nil then
                    a5(a1)
                end

                if a4 then
                    local LocalPlayer = Players.LocalPlayer

                    if LocalPlayer ~= nil then
                        ShopDebugLogger.logLazy(function() -- Line: 1476; upvalues: a1 (upval)
                            return "pollGamePassOwnership: SignalPromptGamePassPurchaseFinished itemId=" .. a1
                        end)

                        MarketplaceService:SignalPromptGamePassPurchaseFinished(LocalPlayer, u13, true)
                    end
                end
            end)):finally(function() -- Line: 1483; upvalues: u72 (upval), a1 (upval)
                u72[a1] = nil
            end)
        end)
    end

    MarketplaceService.PromptGamePassPurchaseFinished:Connect(function(a1, a2, a3)
        -- Line: 1501
        -- upvalues: Players (upval), FFlagEnableFreeTrialTopBarChip (upval), u138 (val)
        -- upvalues: pollGamePassOwnershipAfterPurchase (val), FIntShopOwnershipFetchMaxAttempts (upval)
        -- upvalues: fetchOwnedGamePass (val)
        -- types: a1: userdata, a2: number, a3: boolean
        if not a3 then
            return
        end

        local LocalPlayer = Players.LocalPlayer

        if LocalPlayer ~= nil and a1.UserId == LocalPlayer.UserId then
            local v1 = nil

            if FFlagEnableFreeTrialTopBarChip then
                function v1(a1) -- Line: 1513; upvalues: u138 (upval); types: a1: string
                    u138({gamePassId = a1})
                end
            end

            pollGamePassOwnershipAfterPurchase(tostring(a2), FIntShopOwnershipFetchMaxAttempts, fetchOwnedGamePass, nil, v1)
        end
    end)

    if FFlagEnableInExperienceShop then
        local function pollBonusOwnershipAfterNativeRobuxPurchase(a1, a2, a3)
            -- Line: 1532
            -- upvalues: Players (upval), ShopDebugLogger (upval), u69 (ref), u70 (ref), u71 (ref)
            -- upvalues: FFlagRefetchRobuxWidgetAfterPurchase (upval), FFlagShopRobuxPurchaseCompletionModal (upval)
            -- upvalues: u55 (val), FFlagShopUseMockUserOwnsGamePass (upval), MockUserOwnsGamePass (upval)
            -- upvalues: userOwnsGamePassHttp (upval), pollGamePassOwnershipAfterPurchase (val)
            -- upvalues: FIntShopOwnershipFetchMaxAttempts (upval), FFlagSkipPaymentSessionForPlainRobux (upval)
            -- upvalues: refreshRobuxWidgetsAfterPurchase (val)
            -- types: a1: boolean, a3: userdata?
            local u11, u12, v1

            if a3 == nil then
                u11 = u69
                u12 = u70
                v1 = u71

                if u12 ~= nil then
                    if not FFlagRefetchRobuxWidgetAfterPurchase and u11 == nil then
                        if FFlagShopRobuxPurchaseCompletionModal and v1 ~= nil then
                            if tostring(a2) ~= u12 then
                                ShopDebugLogger.logLazy(function() -- Line: 1559; upvalues: a2 (val), u12 (val)
                                    return "NativePurchaseFinished: skip, sku mismatch productId="
                                        .. (tostring(a2)) .. " pendingStoreSku=" .. u12
                                end)
                                return
                            end

                            u69 = nil
                            u70 = nil
                            u71 = nil

                            if not a1 then
                                ShopDebugLogger.logLazy(function() -- Line: 1571; upvalues: u11 (val)
                                    return "NativePurchaseFinished: skip, not purchased bonusGamePassId="
                                        .. tostring(u11)
                                end)
                                return
                            end

                            if FFlagShopRobuxPurchaseCompletionModal and v1 ~= nil then
                                u55(v1)
                            end

                            if u11 ~= nil then
                                ShopDebugLogger.logLazy(function() -- Line: 1580; upvalues: u11 (val)
                                    return "NativePurchaseFinished: polling bonusGamePassId=" .. u11
                                end)

                                pollGamePassOwnershipAfterPurchase(u11, FIntShopOwnershipFetchMaxAttempts, if not FFlagShopUseMockUserOwnsGamePass then userOwnsGamePassHttp else MockUserOwnsGamePass, true)
                            end

                            if FFlagRefetchRobuxWidgetAfterPurchase then
                                if u11 ~= nil or not FFlagSkipPaymentSessionForPlainRobux then
                                    refreshRobuxWidgetsAfterPurchase()
                                end
                            end

                            return
                        end

                        ShopDebugLogger.log("NativePurchaseFinished: skip, no pending shop Robux purchase")

                        return
                    end

                    if tostring(a2) ~= u12 then
                        ShopDebugLogger.logLazy(function() -- Line: 1559; upvalues: a2 (val), u12 (val)
                            return "NativePurchaseFinished: skip, sku mismatch productId="
                                .. (tostring(a2)) .. " pendingStoreSku=" .. u12
                        end)
                        return
                    end

                    u69 = nil
                    u70 = nil
                    u71 = nil

                    if not a1 then
                        ShopDebugLogger.logLazy(function() -- Line: 1571; upvalues: u11 (val)
                            return "NativePurchaseFinished: skip, not purchased bonusGamePassId="
                                .. tostring(u11)
                        end)
                        return
                    end

                    if FFlagShopRobuxPurchaseCompletionModal and v1 ~= nil then
                        u55(v1)
                    end

                    if u11 ~= nil then
                        ShopDebugLogger.logLazy(function() -- Line: 1580; upvalues: u11 (val)
                            return "NativePurchaseFinished: polling bonusGamePassId=" .. u11
                        end)

                        pollGamePassOwnershipAfterPurchase(u11, FIntShopOwnershipFetchMaxAttempts, if not FFlagShopUseMockUserOwnsGamePass then userOwnsGamePassHttp else MockUserOwnsGamePass, true)
                    end

                    if FFlagRefetchRobuxWidgetAfterPurchase then
                        if u11 ~= nil or not FFlagSkipPaymentSessionForPlainRobux then
                            refreshRobuxWidgetsAfterPurchase()
                        end
                    end

                    return
                end

                ShopDebugLogger.log("NativePurchaseFinished: skip, no pending shop Robux purchase")

                return
            end

            local LocalPlayer = Players.LocalPlayer

            if LocalPlayer ~= nil and a3.UserId == LocalPlayer.UserId then
                u11 = u69
                u12 = u70
                v1 = u71

                if u12 == nil then
                    ShopDebugLogger.log("NativePurchaseFinished: skip, no pending shop Robux purchase")
                    return
                end

                if not FFlagRefetchRobuxWidgetAfterPurchase and u11 == nil then
                    if FFlagShopRobuxPurchaseCompletionModal and v1 ~= nil then
                        if tostring(a2) ~= u12 then
                            ShopDebugLogger.logLazy(function() -- Line: 1559; upvalues: a2 (val), u12 (val)
                                return "NativePurchaseFinished: skip, sku mismatch productId="
                                    .. (tostring(a2)) .. " pendingStoreSku=" .. u12
                            end)
                            return
                        end

                        u69 = nil
                        u70 = nil
                        u71 = nil

                        if not a1 then
                            ShopDebugLogger.logLazy(function() -- Line: 1571; upvalues: u11 (val)
                                return "NativePurchaseFinished: skip, not purchased bonusGamePassId="
                                    .. tostring(u11)
                            end)
                            return
                        end

                        if FFlagShopRobuxPurchaseCompletionModal and v1 ~= nil then
                            u55(v1)
                        end

                        if u11 ~= nil then
                            ShopDebugLogger.logLazy(function() -- Line: 1580; upvalues: u11 (val)
                                return "NativePurchaseFinished: polling bonusGamePassId=" .. u11
                            end)

                            pollGamePassOwnershipAfterPurchase(u11, FIntShopOwnershipFetchMaxAttempts, if not FFlagShopUseMockUserOwnsGamePass then userOwnsGamePassHttp else MockUserOwnsGamePass, true)
                        end

                        if FFlagRefetchRobuxWidgetAfterPurchase then
                            if u11 ~= nil or not FFlagSkipPaymentSessionForPlainRobux then
                                refreshRobuxWidgetsAfterPurchase()
                            end
                        end

                        return
                    end

                    ShopDebugLogger.log("NativePurchaseFinished: skip, no pending shop Robux purchase")

                    return
                end

                if tostring(a2) ~= u12 then
                    ShopDebugLogger.logLazy(function() -- Line: 1559; upvalues: a2 (val), u12 (val)
                        return "NativePurchaseFinished: skip, sku mismatch productId="
                            .. (tostring(a2)) .. " pendingStoreSku=" .. u12
                    end)
                    return
                end

                u69 = nil
                u70 = nil
                u71 = nil

                if not a1 then
                    ShopDebugLogger.logLazy(function() -- Line: 1571; upvalues: u11 (val)
                        return "NativePurchaseFinished: skip, not purchased bonusGamePassId=" .. tostring(u11)
                    end)
                    return
                end

                if FFlagShopRobuxPurchaseCompletionModal and v1 ~= nil then
                    u55(v1)
                end

                if u11 ~= nil then
                    ShopDebugLogger.logLazy(function() -- Line: 1580; upvalues: u11 (val)
                        return "NativePurchaseFinished: polling bonusGamePassId=" .. u11
                    end)

                    pollGamePassOwnershipAfterPurchase(u11, FIntShopOwnershipFetchMaxAttempts, if not FFlagShopUseMockUserOwnsGamePass then userOwnsGamePassHttp else MockUserOwnsGamePass, true)
                end

                if FFlagRefetchRobuxWidgetAfterPurchase then
                    if u11 ~= nil or not FFlagSkipPaymentSessionForPlainRobux then
                        refreshRobuxWidgetsAfterPurchase()
                    end
                end

                return
            end

            ShopDebugLogger.log("NativePurchaseFinished: ignored, not local player")
        end

        local function onNativePurchaseFinished(a1, a2, a3, a4)
            -- Line: 1605
            -- upvalues: ShopDebugLogger (upval), pollBonusOwnershipAfterNativeRobuxPurchase (val)
            -- types: a1: userdata, a3: boolean, a4: string?
            ShopDebugLogger.logLazy(function() -- Line: 1611; upvalues: a2 (val), a3 (val), a4 (val)
                return "NativePurchaseFinished: productId="
                    .. (tostring(a2))
                        .. " wasPurchased=" .. (tostring(a3)) .. " checkoutSessionId=" .. tostring(a4)
            end)

            pollBonusOwnershipAfterNativeRobuxPurchase(a3, a2, a1)
        end

        local function onNativePurchaseFinishedWithLocalPlayer(a1, a2, a3)
            -- Line: 1622
            -- upvalues: ShopDebugLogger (upval), pollBonusOwnershipAfterNativeRobuxPurchase (val)
            -- types: a2: boolean, a3: string?
            ShopDebugLogger.logLazy(function() -- Line: 1627; upvalues: a1 (val), a2 (val), a3 (val)
                return "NativePurchaseFinishedWithLocalPlayer: productId="
                    .. (tostring(a1))
                        .. " wasPurchased=" .. (tostring(a2)) .. " checkoutSessionId=" .. tostring(a3)
            end)

            pollBonusOwnershipAfterNativeRobuxPurchase(a2, a1, nil)
        end

        local function connectIfAvailable(a1, a2) -- Line: 1639; types: a2: function
            if typeof(a1) == "RBXScriptSignal" or type(a1) == "table" and a1.Connect ~= nil then
                a1:Connect(a2)
            end
        end

        local v18 = MarketplaceService
        local EngineFeature = game:GetEngineFeature("NativePurchaseWithLocalPlayer")

        ShopDebugLogger.logLazy(function()
            -- Line: 1647
            -- upvalues: FFlagLuaAppEnableNativePurchaseFinishedV2Signals (upval), EngineFeature (val)
            return "NativePurchaseFinished: connecting v2="
                .. (tostring(FFlagLuaAppEnableNativePurchaseFinishedV2Signals))
                    .. " localPlayerFeature=" .. tostring(EngineFeature)
        end)

        local NativePurchaseFinished = v18.NativePurchaseFinished

        if typeof(NativePurchaseFinished) == "RBXScriptSignal"
            or type(NativePurchaseFinished) == "table" and NativePurchaseFinished.Connect ~= nil then
            NativePurchaseFinished:Connect(onNativePurchaseFinished)
        end

        if FFlagLuaAppEnableNativePurchaseFinishedV2Signals then
            local NativePurchaseFinishedV2 = v18.NativePurchaseFinishedV2

            if typeof(NativePurchaseFinishedV2) == "RBXScriptSignal"
                or type(NativePurchaseFinishedV2) == "table" and NativePurchaseFinishedV2.Connect ~= nil then
                NativePurchaseFinishedV2:Connect(onNativePurchaseFinished)
            end
        end

        if EngineFeature then
            local NativePurchaseFinishedWithLocalPlayer = v18.NativePurchaseFinishedWithLocalPlayer

            if typeof(NativePurchaseFinishedWithLocalPlayer) == "RBXScriptSignal"
                or type(NativePurchaseFinishedWithLocalPlayer) == "table"
                    and NativePurchaseFinishedWithLocalPlayer.Connect ~= nil then
                NativePurchaseFinishedWithLocalPlayer:Connect(onNativePurchaseFinishedWithLocalPlayer)
            end

            if FFlagLuaAppEnableNativePurchaseFinishedV2Signals then
                local NativePurchaseFinishedWithLocalPlayerV2 = v18.NativePurchaseFinishedWithLocalPlayerV2

                if typeof(NativePurchaseFinishedWithLocalPlayerV2) == "RBXScriptSignal"
                    or type(NativePurchaseFinishedWithLocalPlayerV2) == "table"
                        and NativePurchaseFinishedWithLocalPlayerV2.Connect ~= nil then
                    NativePurchaseFinishedWithLocalPlayerV2:Connect(onNativePurchaseFinishedWithLocalPlayer)
                end
            end
        end
    end

    return {
        getCategories = u2,
        getSections = u6,
        getLoading = v1,
        getError = v2,
        getOwnership = u34,
        getTrialAvailabilities = u41,
        getTrialAvailabilityPhase = v10,
        getTrialRedemptionInFlight = u129,
        getTrialRedeemSuccessCount = u141,
        getTrialRedemptionError = v17,
        getTrialRedeemThumbnail = v15,
        dismissTrialRedemptionError = function() -- Line: 1684; upvalues: u148 (val)
            u148(nil)
        end,
        getBonusPromotionEligibility = v7,
        getItemsPerRow = v8,
        getMetadata = v3,
        getGlobalIconBackendEnabled = v4,
        getGlobalIconHasNewOffers = v5,
        getNotificationFreeTrialTopBarChip = v6,
        getPurchasedOwnedGamePass = v16,
        getShouldOpenToRobuxTab = v11,
        getOpenedFromBuyRobux = v13,
        getPurchasedRobuxAmount = v9,
        dismissRobuxPurchaseSuccess = function() -- Line: 1680; upvalues: u55 (val)
            u55(nil)
        end,
        onShopOpened = onShopOpened,
        fetchAllShopData = fetchAllShopData_2,
        prefetchWidgetsOnly = prefetchWidgetsOnly,
        refreshShopItemInfo = refreshShopItemInfo,
        refreshRobuxWidgetsAfterPurchase = refreshRobuxWidgetsAfterPurchase,
        fetchGamePassOwnership = fetchGamePassOwnership,
        currentlyOwnsGamePass = currentlyOwnsGamePass,
        redeemGamePassTrial = redeemGamePassTrial_2,
        pollGamePassOwnership = pollGamePassOwnershipAfterPurchase,
        bonusGamePassIdForNativePurchase = bonusGamePassIdForNativePurchase,
        setItemsPerRow = function(a1) -- Line: 1676; upvalues: u51 (val); types: a1: number
            u51(a1)
        end,
        setShouldOpenToRobuxTab = v12,
        setOpenedFromBuyRobux = v14,
    }
end