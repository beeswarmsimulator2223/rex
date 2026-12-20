-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Services.Network
-- Decompile time: 82.86 ms

local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")
local Parent = PurchasePrompt.Parent
local HttpService = game:GetService("HttpService")
local ContentProvider = game:GetService("ContentProvider")
local MarketplaceService = game:GetService("MarketplaceService")
local InsertService = game:GetService("InsertService")
local Players = game:GetService("Players")
local CreatorStoreService = game:GetService("CreatorStoreService")
local UrlBuilder = require(Parent.PurchasePromptDeps).UrlBuilder.UrlBuilder
local Promise = require(PurchasePrompt.Promise)

require(PurchasePrompt.types)

local debugLog = require(PurchasePrompt.Utils.debugLog)
local serializeTable = require(PurchasePrompt.Utils.serializeTable)
local isGenericChallengeResponse = require(PurchasePrompt.Utils.isGenericChallengeResponse)
local isGetPassOwnershipApiEnabled = require(PurchasePrompt.Utils.isGetPassOwnershipApiEnabled)
local EngineFeature = game:GetEngineFeature("EnablePlayerOwnsBundleApi")
local EngineFeature_2 = game:GetEngineFeature("EnableDevSubscriptionPurchaseWithRobux")
local GetFFlagEnablePromptPurchaseRequestedV2 = require(PurchasePrompt.Flags.GetFFlagEnablePromptPurchaseRequestedV2)
local GetFFlagEnablePromptPurchaseRequestedV2Take2 = require(PurchasePrompt.Flags.GetFFlagEnablePromptPurchaseRequestedV2Take2)
local GetFFlagEnableCreatorStorePurchasingCutover = require(PurchasePrompt.Flags.GetFFlagEnableCreatorStorePurchasingCutover)
local FFlagEnableUnifiedPurchaseFlowForDevSubs = require(Parent.SharedFlags).FFlagEnableUnifiedPurchaseFlowForDevSubs
local FFlagUnifiedPurchaseSupportRefetchingLooksAfterUpsell = require(PurchasePrompt.Flags.FFlagUnifiedPurchaseSupportRefetchingLooksAfterUpsell)
local FFlagEnableRequestLocationTypeForSduiPurchase = require(PurchasePrompt.Flags.FFlagEnableRequestLocationTypeForSduiPurchase)
local SharedFlags = require(Parent.SharedFlags)
local FFlagUseGetGamePassOwnershipApi = SharedFlags.FFlagUseGetGamePassOwnershipApi
local FFlagAXSupportRentalPurchaseInUnifiedProductPurchaseFlow = SharedFlags.FFlagAXSupportRentalPurchaseInUnifiedProductPurchaseFlow
local EngineFeatureEnablePurchasePayload = SharedFlags.EngineFeatureEnablePurchasePayload
local FFlagEnableMarketplacePurchaseDeepLinkAttribution = SharedFlags.FFlagEnableMarketplacePurchaseDeepLinkAttribution
local FFlagRefreshPriceOnRetryAfterUpsell = require(PurchasePrompt.Flags.FFlagRefreshPriceOnRetryAfterUpsell)
local FFlagPurchasePromptFetchCartPricingForLooks = SharedFlags.FFlagPurchasePromptFetchCartPricingForLooks
local FFlagLuaAppsEnablePromptVIPServerPurchase = SharedFlags.FFlagLuaAppsEnablePromptVIPServerPurchase
local FFlagPurchasePromptHandleEngineGcsChallenges = require(PurchasePrompt.Flags.FFlagPurchasePromptHandleEngineGcsChallenges)
local withEngineGcsChallengeHandling = if not FFlagPurchasePromptHandleEngineGcsChallenges then
    nil
else
    require(PurchasePrompt.Utils.withEngineGcsChallengeHandling)
local v1 = string.gsub(string.gsub(ContentProvider.BaseUrl:lower(), "/m.", "/www."), "http:", "https:")

string.gsub(v1, "https://www", "https://api")

local u143 = string.gsub(v1, "https://www", "https://apis")
local u148 = string.gsub(v1, "https://www", "https://games")
local u153 = string.gsub(v1, "https://www", "https://abtesting")
local u158 = string.gsub(v1, "https://www.", "https://catalog.")
local u163 = string.gsub(v1, "https://www.", "https://economy.")
local u168 = string.gsub(v1, "https://www", "https://users")

local function request(a1, a2, a3) -- Line: 59; upvalues: debugLog (val), serializeTable (val), HttpService (val)
    debugLog(function() -- Line: 60; upvalues: a1 (val), serializeTable (upval)
        return "Request " .. a1.Url .. "\n" .. serializeTable(a1)
    end)
    return (HttpService:RequestInternal(a1)):Start(function(a1_2, a2_2)
        -- Line: 63
        -- upvalues: debugLog (upval), a1 (val), serializeTable (upval), HttpService (upval), a2 (val), a3 (val)
        debugLog(function() -- Line: 64; upvalues: a1 (upval), serializeTable (upval), a2_2 (val)
            return "Response " .. a1.Url .. "\n" .. serializeTable(a2_2)
        end)

        if not a1_2 then
            a3((tostring(a2_2.StatusMessage)))
            return
        end

        local success, err = pcall(HttpService.JSONDecode, HttpService, a2_2.Body)

        if success then
            a2(err)
            return
        end

        a3("Could not parse JSON.")
    end)
end

local function getABTestGroup(a1, a2)
    -- Line: 84
    -- upvalues: Promise (val), request (val), u153 (val), HttpService (val)
    local u2 = {{SubjectType = 1, ExperimentName = a2, SubjectTargetId = a1}}
    return Promise.new(function(a1, a2)
        -- Line: 93
        -- upvalues: request (upval), u153 (upval), HttpService (upval), u2 (val)
        return request(
            {
                Method = "POST",
                Url = u153 .. "v1/get-enrollments",
                Body = HttpService:JSONEncode(u2),
                Headers = {["Content-Type"] = "application/json", Accept = "application/json"},
            },
            a1,
            a2
        )
    end)
end

local function getProductInfo(a1, a2) -- Line: 106; upvalues: MarketplaceService (val)
    return MarketplaceService:GetProductInfoAsync(a1, a2)
end

local function getSubscriptionProductInfo(a1) -- Line: 110; upvalues: MarketplaceService (val)
    return MarketplaceService:GetSubscriptionProductInfoAsync(a1)
end

local function getPlayerOwns(a1, a2, a3)
    -- Line: 114
    -- upvalues: MarketplaceService (val), EngineFeature (val), FFlagUseGetGamePassOwnershipApi (val)
    -- upvalues: isGetPassOwnershipApiEnabled (val)
    if a3 == Enum.InfoType.Asset then
        return MarketplaceService:PlayerOwnsAssetAsync(a1, a2)
    end

    if EngineFeature and a3 == Enum.InfoType.Bundle then
        return MarketplaceService:PlayerOwnsBundleAsync(a1, a2)
    end

    if a3 ~= Enum.InfoType.GamePass then
        if a3 == Enum.InfoType.Subscription then
            return MarketplaceService:IsPlayerSubscribed(a1, a2)
        end

        return false
    end

    if FFlagUseGetGamePassOwnershipApi then
        local success, err = pcall(function() -- Line: 122; upvalues: MarketplaceService (upval), a1 (val), a2 (val)
            return MarketplaceService:GetPassOwnershipAsync(a1, a2)
        end)

        if success then
            local v1 = false

            if typeof(err) == "table" then
                v1 = err.Owned == true
            end

            return v1
        end

        if isGetPassOwnershipApiEnabled() then
            error(err, 0)
        end
    end

    return MarketplaceService:UserOwnsGamePassAsync(a1.UserId, a2)
end

local function performPurchase(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12)
    -- Line: 142
    -- upvalues: FFlagEnableMarketplacePurchaseDeepLinkAttribution (val)
    -- upvalues: FFlagPurchasePromptHandleEngineGcsChallenges (val), GetFFlagEnablePromptPurchaseRequestedV2 (val)
    -- upvalues: GetFFlagEnablePromptPurchaseRequestedV2Take2 (val)
    -- upvalues: FFlagAXSupportRentalPurchaseInUnifiedProductPurchaseFlow (val), MarketplaceService (val)
    -- upvalues: EngineFeatureEnablePurchasePayload (val), isGenericChallengeResponse (val)
    local u14 = if FFlagEnableMarketplacePurchaseDeepLinkAttribution then
        a12
    else
        if not FFlagPurchasePromptHandleEngineGcsChallenges then nil else a12
    local success, err = pcall(function()
        -- Line: 161
        -- upvalues: GetFFlagEnablePromptPurchaseRequestedV2 (upval)
        -- upvalues: GetFFlagEnablePromptPurchaseRequestedV2Take2 (upval)
        -- upvalues: FFlagAXSupportRentalPurchaseInUnifiedProductPurchaseFlow (upval), MarketplaceService (upval)
        -- upvalues: a1 (val), a2 (val), a3 (val), a4 (val), a5 (val), a6 (val), a7 (val), a8 (val), a9 (val), a10 (val)
        -- upvalues: EngineFeatureEnablePurchasePayload (upval), a11 (val), a12 (val), u14 (val)
        if not GetFFlagEnablePromptPurchaseRequestedV2()
            and not GetFFlagEnablePromptPurchaseRequestedV2Take2() then
            return MarketplaceService:PerformPurchase(a1, a2, a3, a4, a5, a6, a7, a8)
        end

        if FFlagAXSupportRentalPurchaseInUnifiedProductPurchaseFlow then
            return MarketplaceService:PerformPurchase(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, if not EngineFeatureEnablePurchasePayload then nil else a11, a12)
        end

        if EngineFeatureEnablePurchasePayload then
            return MarketplaceService:PerformPurchase(a1, a2, a3, a4, a5, a6, a7, a8, a9, nil, a11, u14)
        end

        return MarketplaceService:PerformPurchase(a1, a2, a3, a4, a5, a6, a7, a8, a9, nil, nil, u14)
    end)

    if success or isGenericChallengeResponse(err) then
        return err
    end

    error((tostring(err)))
end

local function performPurchaseV2(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11)
    -- Line: 237
    -- upvalues: MarketplaceService (val), isGenericChallengeResponse (val)
    local success, err = pcall(function()
        -- Line: 250
        -- upvalues: a6 (val), a7 (val), a8 (val), a9 (val), a10 (val), a11 (val), MarketplaceService (upval), a1 (val)
        -- upvalues: a2 (val), a3 (val), a4 (val), a5 (val)
        return MarketplaceService:PerformPurchaseV2(
            a1,
            a2,
            a3,
            a4,
            a5,
            {
                CollectibleItemId = a6,
                CollectibleProductId = a7,
                IdempotencyKey = a8,
                PurchaseAuthToken = a9,
                CollectibleItemInstanceId = a10,
                PurchaseOptions = a11,
            }
        )
    end)

    if success or isGenericChallengeResponse(err) then
        return err
    end

    error((tostring(err)))
end

local function performPurchaseWithGcs(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12)
    -- Line: 287
    -- upvalues: withEngineGcsChallengeHandling (val), performPurchase (val)
    -- types: a2: number, a3: number, a4: string, a5: boolean, a6: string?, a7: string?, a8: string?, a9: string?
    -- types: a10: number?, a11: string?
    return withEngineGcsChallengeHandling(
        a12,
        function(a1_2)
            -- Line: 301
            -- upvalues: performPurchase (upval), a1 (val), a2 (val), a3 (val), a4 (val), a5 (val), a6 (val), a7 (val)
            -- upvalues: a8 (val), a9 (val), a10 (val), a11 (val)
            return performPurchase(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a1_2)
        end
    )
end

local function performPurchaseV2WithGcs(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11)
    -- Line: 319
    -- upvalues: withEngineGcsChallengeHandling (val), performPurchaseV2 (val)
    -- types: a2: number, a3: number, a4: string, a5: boolean, a6: string?, a7: string?, a8: string?, a9: string?
    -- types: a10: string?
    return withEngineGcsChallengeHandling(
        a11,
        function(a1_2)
            -- Line: 332
            -- upvalues: performPurchaseV2 (upval), a1 (val), a2 (val), a3 (val), a4 (val), a5 (val), a6 (val), a7 (val)
            -- upvalues: a8 (val), a9 (val), a10 (val)
            return performPurchaseV2(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a1_2)
        end
    )
end

local function performCreatorStorePurchase(a1, a2)
    -- Line: 349
    -- upvalues: CreatorStoreService (val), isGenericChallengeResponse (val)
    local success, err = pcall(function() -- Line: 350; upvalues: CreatorStoreService (upval), a1 (val), a2 (val)
        return CreatorStoreService:PerformCreatorStorePurchase(a1, a2)
    end)

    if success or isGenericChallengeResponse(err) then
        return err
    end

    error((tostring(err)))
end

local function getAssetInfo(a1) -- Line: 369; upvalues: CreatorStoreService (val); types: a1: number
    return CreatorStoreService:GetAssetInfoAsync(a1)
end

local function getCreatorStoreProductInfo(a1, a2)
    -- Line: 373
    -- upvalues: CreatorStoreService (val)
    -- types: a1: number, a2: string
    return CreatorStoreService:GetCreatorStoreProductInfoAsync(a1, a2)
end

local function loadAssetForEquip(a1) -- Line: 377; upvalues: InsertService (val)
    return InsertService:LoadAsset(a1)
end

local function getAccountInfo() -- Line: 381; upvalues: Promise (val), request (val), u168 (val)
    return Promise.new(function(a1, a2) -- Line: 382; upvalues: request (upval), u168 (upval)
        request(
            {Method = "GET", Url = u168 .. "v1/users/authenticated/app-launch-info"},
            a1,
            a2
        )
    end)
end

local function getBalanceInfo() -- Line: 390; upvalues: Promise (val), request (val), u163 (val)
    return Promise.new(function(a1, a2) -- Line: 391; upvalues: request (upval), u163 (upval)
        request(
            {Method = "GET", Url = u163 .. "v1/user/currency"},
            a1,
            a2
        )
    end)
end

local function getBundleDetails(a1) -- Line: 399; upvalues: u158 (val), Promise (val), request (val)
    local u8 = {Method = "GET", Url = u158 .. "v1/bundles/" .. (tostring(a1)) .. "/details"}
    return Promise.new(function(a1, a2) -- Line: 406; upvalues: request (upval), u8 (val)
        spawn(function() -- Line: 407; upvalues: request (upval), u8 (upval), a1 (val), a2 (val)
            request(u8, a1, a2)
        end)
    end)
end

local function getProductPurchasableDetails(a1) -- Line: 413; upvalues: u163 (val), Promise (val), request (val)
    local u8 = {
        Method = "GET",
        Url = u163 .. "v1/products/" .. (tostring(a1)) .. "?showPurchasable=true",
    }
    return Promise.new(function(a1, a2) -- Line: 420; upvalues: request (upval), u8 (val)
        spawn(function() -- Line: 421; upvalues: request (upval), u8 (upval), a1 (val), a2 (val)
            request(u8, a1, a2)
        end)
    end)
end

local function getCatalogItemDetails(a1, a2)
    -- Line: 427
    -- upvalues: u158 (val), Promise (val), request (val)
    -- types: a1: number, a2: string
    local u2 = {Method = "GET"}
    u2.Url = string.format("%sv1/catalog/items/%d/details?itemType=%s", u158, a1, a2)

    return Promise.new(function(a1, a2) -- Line: 433; upvalues: request (upval), u2 (val)
        spawn(function() -- Line: 434; upvalues: request (upval), u2 (upval), a1 (val), a2 (val)
            request(u2, a1, a2)
        end)
    end)
end

local function getResellers(a1, a2)
    -- Line: 440
    -- upvalues: u143 (val), Promise (val), request (val)
    -- types: a1: string, a2: number?
    local u3 = {Method = "GET"}
    u3.Url = string.format("%smarketplace-sales/v1/item/%s/resellers?cursor=&limit=%d", u143, a1, a2 or 10)

    return Promise.new(function(a1, a2) -- Line: 452; upvalues: request (upval), u3 (val)
        spawn(function() -- Line: 453; upvalues: request (upval), u3 (upval), a1 (val), a2 (val)
            request(u3, a1, a2)
        end)
    end)
end

local function postCartPricing(a1) -- Line: 459; upvalues: u143 (val), HttpService (val), Promise (val), request (val)
    local u4 = {Method = "POST"}
    u4.Url = u143 .. "marketplace-sales/v1/cart-pricing"
    u4.Body = HttpService:JSONEncode(a1)
    u4.Headers = {["Content-Type"] = "application/json", Accept = "application/json"}

    return Promise.new(function(a1, a2) -- Line: 472; upvalues: request (upval), u4 (val)
        spawn(function() -- Line: 473; upvalues: request (upval), u4 (upval), a1 (val), a2 (val)
            request(
                u4,
                function(a1_2) -- Line: 474; upvalues: a1 (upval)
                    a1(a1_2)
                end,
                function(a1) -- Line: 476; upvalues: a2 (upval)
                    a2(a1)
                end
            )
        end)
    end)
end

local function postInGameItemCartPricing(a1)
    -- Line: 484
    -- upvalues: u143 (val), HttpService (val), Promise (val), request (val)
    local u1 = {Method = "POST"}
    u1.Url = u143 .. "checkout/v1/cart-pricing"
    u1.Body = HttpService:JSONEncode(a1)
    u1.Headers = {["Content-Type"] = "application/json", Accept = "application/json"}

    return Promise.new(function(a1, a2) -- Line: 495; upvalues: request (upval), u1 (val)
        request(u1, a1, a2)
    end)
end

local function getSubscriptionPurchaseInfo(a1) -- Line: 500; upvalues: MarketplaceService (val)
    return MarketplaceService:GetSubscriptionPurchaseInfoAsync(a1)
end

local function performSubscriptionPurchase(a1, a2) -- Line: 504; upvalues: MarketplaceService (val)
    return MarketplaceService:PerformSubscriptionPurchaseV2(a1, a2)
end

local function getPurchaseWarning(a1, a2, a3)
    -- Line: 508
    -- upvalues: UrlBuilder (val), Promise (val), request (val)
    -- types: a1: string?, a2: number?, a3: boolean
    local u11 = {
        Method = "GET",
        Url = UrlBuilder.economy.purchaseWarning.getPurchaseWarning(a1, a2, not a3),
    }
    return Promise.new(function(a1, a2) -- Line: 514; upvalues: request (upval), u11 (val)
        spawn(function() -- Line: 515; upvalues: request (upval), u11 (upval), a1 (val), a2 (val)
            request(u11, a1, a2)
        end)
    end)
end

local function postPurchaseWarningAcknowledge(a1)
    -- Line: 521
    -- upvalues: UrlBuilder (val), HttpService (val), Promise (val)
    local u6 = {Method = "POST"}
    u6.Url = UrlBuilder.economy.purchaseWarning.ackPurchaseWarning()
    u6.Body = HttpService:JSONEncode({acknowledgement = a1})
    u6.Headers = {["Content-Type"] = "application/json", Accept = "application/json"}

    return Promise.new(function(a1, a2) -- Line: 535; upvalues: HttpService (upval), u6 (val)
        spawn(function() -- Line: 536; upvalues: HttpService (upval), u6 (upval)
            return (HttpService:RequestInternal(u6)):Start(function(a1, a2) -- Line: 537
            end)
        end)
    end)
end

local function checkUserPurchaseSettings()
    -- Line: 544
    -- upvalues: UrlBuilder (val), HttpService (val), Promise (val), request (val)
    local u5 = {Method = "POST"}
    u5.Url = UrlBuilder.economy.paymentsGateway.checkUserPurchaseSettings()
    u5.Body = HttpService:JSONEncode("{}")
    u5.Headers = {["Content-Type"] = "application/json", Accept = "application/json"}

    return Promise.new(function(a1, a2) -- Line: 557; upvalues: request (upval), u5 (val)
        spawn(function() -- Line: 558; upvalues: request (upval), u5 (upval), a1 (val), a2 (val)
            request(u5, a1, a2)
        end)
    end)
end

local function getVngShopUrl() -- Line: 564; upvalues: UrlBuilder (val), Promise (val), request (val)
    local u5 = {Method = "GET"}
    u5.Url = UrlBuilder.economy.vngPayments.getVngShopUrl()

    return Promise.new(function(a1, a2) -- Line: 572; upvalues: request (upval), u5 (val)
        spawn(function() -- Line: 573; upvalues: request (upval), u5 (upval), a1 (val), a2 (val)
            request(u5, a1, a2)
        end)
    end)
end

local function performDevProductEdpPurchase(a1, a2)
    -- Line: 579
    -- upvalues: FFlagEnableRequestLocationTypeForSduiPurchase (val), u143 (val), HttpService (val), Promise (val)
    -- upvalues: request (val)
    -- types: a1: number
    local v1

    if not FFlagEnableRequestLocationTypeForSduiPurchase then
        v1 = ("%sdeveloper-products/v1/developer-products/%i/purchase?requestLocationType=ExperienceDetailPage"):format(u143, a1)
    else
        local requestLocationType = a2.requestLocationType
        v1 = if requestLocationType == nil then
            ("%sdeveloper-products/v1/developer-products/%i/purchase"):format(u143, a1)
        else
            if requestLocationType ~= "" then
                ("%sdeveloper-products/v1/developer-products/%i/purchase?requestLocationType=%s"):format(u143, a1, requestLocationType)
            else
                ("%sdeveloper-products/v1/developer-products/%i/purchase"):format(u143, a1)
    end

    local u28 = {Method = "POST", Url = v1}
    u28.Body = HttpService:JSONEncode(a2)
    u28.Headers = {["Content-Type"] = "application/json", Accept = "application/json"}

    return Promise.new(function(a1, a2) -- Line: 607; upvalues: request (upval), u28 (val)
        spawn(function() -- Line: 608; upvalues: request (upval), u28 (upval), a1 (val), a2 (val)
            request(u28, a1, a2)
        end)
    end)
end

local function getExperienceProductInfo(a1) -- Line: 614; upvalues: u148 (val), Promise (val), request (val)
    local u7 = {Method = "GET", Url = ("%sv1/games/games-product-info?universeIds=%s"):format(u148, a1)}
    return Promise.new(function(a1, a2) -- Line: 622; upvalues: request (upval), u7 (val)
        spawn(function() -- Line: 623; upvalues: request (upval), u7 (upval), a1 (val), a2 (val)
            request(u7, a1, a2)
        end)
    end)
end

local function getUniversePrivateServerSettings(a1)
    -- Line: 629
    -- upvalues: u143 (val), Promise (val), request (val)
    -- types: a1: number
    local u7 = {
        Method = "GET",
        Url = ("%sprivate-servers-api/universe-private-server-settings?universeId=%d"):format(u143, a1),
    }
    return Promise.new(function(a1, a2) -- Line: 637; upvalues: request (upval), u7 (val)
        spawn(function() -- Line: 638; upvalues: request (upval), u7 (upval), a1 (val), a2 (val)
            request(u7, a1, a2)
        end)
    end)
end

local function performExperiencePurchase(a1, a2)
    -- Line: 644
    -- upvalues: u163 (val), HttpService (val), Promise (val), request (val)
    -- types: a1: string
    local u8 = {Method = "POST", Url = ("%sv1/purchases/products/%s"):format(u163, a1)}
    u8.Body = HttpService:JSONEncode(a2)
    u8.Headers = {["Content-Type"] = "application/json", Accept = "application/json"}

    return Promise.new(function(a1, a2) -- Line: 657; upvalues: request (upval), u8 (val)
        spawn(function() -- Line: 658; upvalues: request (upval), u8 (upval), a1 (val), a2 (val)
            request(u8, a1, a2)
        end)
    end)
end

local function performVIPServerPurchase(a1, a2)
    -- Line: 664
    -- upvalues: u148 (val), HttpService (val), Promise (val), request (val)
    -- types: a1: number
    local u8 = {Method = "POST", Url = ("%sv1/games/vip-servers/%d"):format(u148, a1)}
    u8.Body = HttpService:JSONEncode(a2)
    u8.Headers = {["Content-Type"] = "application/json", Accept = "application/json"}

    return Promise.new(function(a1, a2) -- Line: 677; upvalues: request (upval), u8 (val)
        request(u8, a1, a2)
    end)
end

local function patchVIPServer(a1, a2)
    -- Line: 682
    -- upvalues: u148 (val), HttpService (val), Promise (val), request (val)
    -- types: a1: string, a2: table
    local u2 = {Method = "PATCH"}
    u2.Url = ("%sv1/vip-servers/%s"):format(u148, a1)
    u2.Body = HttpService:JSONEncode(a2)
    u2.Headers = {["Content-Type"] = "application/json", Accept = "application/json"}

    return Promise.new(function(a1, a2) -- Line: 693; upvalues: request (upval), u2 (val)
        request(u2, a1, a2)
    end)
end

local function updateVIPServer(a1, a2) -- Line: 698; upvalues: patchVIPServer (val); types: a1: number
    return patchVIPServer(("%*"):format(a1), a2)
end

local function updateVIPServerPermissions(a1, a2) -- Line: 702; upvalues: patchVIPServer (val); types: a1: number
    return patchVIPServer(("%*/permissions"):format(a1), a2)
end

local function searchUsers(a1)
    -- Line: 706
    -- upvalues: u168 (val), HttpService (val), Promise (val), request (val)
    -- types: a1: string
    local u1 = {Method = "GET"}
    u1.Url = ("%sv1/users/search?keyword=%s&limit=10"):format(u168, (HttpService:UrlEncode(a1)))

    return Promise.new(function(a1, a2) -- Line: 712; upvalues: request (upval), u1 (val)
        request(u1, a1, a2)
    end)
end

local function performLookPurchase(a1, a2)
    -- Line: 717
    -- upvalues: u143 (val), HttpService (val), Promise (val), request (val)
    -- types: a1: string
    local u8 = {Method = "POST", Url = ("%slook-api/v2/looks/%s/purchase"):format(u143, a1)}
    u8.Body = HttpService:JSONEncode(a2)
    u8.Headers = {["Content-Type"] = "application/json", Accept = "application/json"}

    return Promise.new(function(a1, a2) -- Line: 730; upvalues: request (upval), u8 (val)
        spawn(function() -- Line: 731; upvalues: request (upval), u8 (upval), a1 (val), a2 (val)
            request(u8, a1, a2)
        end)
    end)
end

local function performLookPurchaseBulkPurchase(a1, a2, a3)
    -- Line: 737
    -- upvalues: u143 (val), HttpService (val), Players (val), Promise (val), request (val)
    -- types: a1: string, a2: string, a3: table
    local u9 = {
        Method = "POST",
        Url = ("%scloud/v2/avatar-marketplace-orders?idempotencyKey.key=%s"):format(u143, a2),
    }
    u9.Body = HttpService:JSONEncode({
        purchasingUser = ("users/%*"):format(Players.LocalPlayer.UserId),
        context = {productSurface = "MARKETPLACE_UA", lookId = a1, lookContext = {lookIds = {a1}}},
        fulfillmentGroups = {{strategy = "BEST_EFFORT", lineItems = a3}},
    })
    u9.Headers = {["Content-Type"] = "application/json", Accept = "application/json"}

    return Promise.new(function(a1, a2) -- Line: 769; upvalues: request (upval), u9 (val)
        spawn(function() -- Line: 770; upvalues: request (upval), u9 (upval), a1 (val), a2 (val)
            request(u9, a1, a2)
        end)
    end)
end

local function performDeveloperSubscriptionRobuxPurchase(a1, a2)
    -- Line: 776
    -- upvalues: EngineFeature_2 (val), MarketplaceService (val)
    -- types: a1: string, a2: number
    if not EngineFeature_2 then
        error("Developer subscription Robux purchase requires engine feature to be enabled")
        return
    end

    local success, err = pcall(function() -- Line: 778; upvalues: MarketplaceService (upval), a1 (val), a2 (val)
        MarketplaceService:PerformSubscriptionPurchaseWithRobuxAsync(a1, a2)
    end)

    if not success then
        error(err)
    end
end

local function getUnifiedPurchaseFlowUserEligibility()
    -- Line: 790
    -- upvalues: u143 (val), Promise (val), request (val)
    local u5 = {Method = "GET", Url = ("%sroblox-subscriptions/v1/metadata"):format(u143)}
    return Promise.new(function(a1, a2) -- Line: 798; upvalues: request (upval), u5 (val)
        spawn(function() -- Line: 799; upvalues: request (upval), u5 (upval), a1 (val), a2 (val)
            request(u5, a1, a2)
        end)
    end)
end

local function GetLookDetailsV2ProductInfo(a1)
    -- Line: 805
    -- upvalues: u143 (val), Promise (val), request (val)
    -- types: a1: string
    local u6 = {Method = "GET", Url = string.format("%slook-api/v2/looks/%s", u143, a1)}
    return Promise.new(function(a1, a2) -- Line: 813; upvalues: request (upval), u6 (val)
        spawn(function() -- Line: 814; upvalues: request (upval), u6 (upval), a1 (val), a2 (val)
            request(u6, a1, a2)
        end)
    end)
end

return {
    new = function()
        -- Line: 824
        -- upvalues: Promise (val), getABTestGroup (val), getProductInfo (val), getPlayerOwns (val)
        -- upvalues: FFlagPurchasePromptHandleEngineGcsChallenges (val), performPurchaseWithGcs (val)
        -- upvalues: performPurchase (val), performPurchaseV2WithGcs (val), performPurchaseV2 (val)
        -- upvalues: GetFFlagEnableCreatorStorePurchasingCutover (val), performCreatorStorePurchase (val)
        -- upvalues: loadAssetForEquip (val), getAccountInfo (val), getAssetInfo (val), getBalanceInfo (val)
        -- upvalues: getBundleDetails (val), getProductPurchasableDetails (val)
        -- upvalues: FFlagRefreshPriceOnRetryAfterUpsell (val), getCatalogItemDetails (val), getResellers (val)
        -- upvalues: getCreatorStoreProductInfo (val), getSubscriptionPurchaseInfo (val)
        -- upvalues: performSubscriptionPurchase (val), getPurchaseWarning (val), postPurchaseWarningAcknowledge (val)
        -- upvalues: checkUserPurchaseSettings (val), getVngShopUrl (val), performDevProductEdpPurchase (val)
        -- upvalues: getExperienceProductInfo (val), performExperiencePurchase (val)
        -- upvalues: getUniversePrivateServerSettings (val), FFlagLuaAppsEnablePromptVIPServerPurchase (val)
        -- upvalues: performVIPServerPurchase (val), updateVIPServer (val), updateVIPServerPermissions (val)
        -- upvalues: searchUsers (val), performLookPurchase (val), getUnifiedPurchaseFlowUserEligibility (val)
        -- upvalues: FFlagPurchasePromptFetchCartPricingForLooks (val), performLookPurchaseBulkPurchase (val)
        -- upvalues: FFlagEnableUnifiedPurchaseFlowForDevSubs (val), performDeveloperSubscriptionRobuxPurchase (val)
        -- upvalues: getSubscriptionProductInfo (val), FFlagUnifiedPurchaseSupportRefetchingLooksAfterUpsell (val)
        -- upvalues: GetLookDetailsV2ProductInfo (val), postCartPricing (val), postInGameItemCartPricing (val)
        local v1 = {
            getABTestGroup = Promise.promisify(getABTestGroup),
            getProductInfo = Promise.promisify(getProductInfo),
            getPlayerOwns = Promise.promisify(getPlayerOwns),
            performPurchase = if not FFlagPurchasePromptHandleEngineGcsChallenges then
                Promise.promisify(performPurchase)
            else
                performPurchaseWithGcs,
            performPurchaseV2 = if not FFlagPurchasePromptHandleEngineGcsChallenges then
                Promise.promisify(performPurchaseV2)
            else
                performPurchaseV2WithGcs,
            performCreatorStorePurchase = if not GetFFlagEnableCreatorStorePurchasingCutover() then
                nil
            else
                Promise.promisify(performCreatorStorePurchase),
            loadAssetForEquip = Promise.promisify(loadAssetForEquip),
            getAccountInfo = Promise.promisify(getAccountInfo),
            getAssetInfo = if not GetFFlagEnableCreatorStorePurchasingCutover() then
                nil
            else
                Promise.promisify(getAssetInfo),
            getBalanceInfo = Promise.promisify(getBalanceInfo),
            getBundleDetails = getBundleDetails,
            getProductPurchasableDetails = getProductPurchasableDetails,
            getCatalogItemDetails = if not FFlagRefreshPriceOnRetryAfterUpsell then nil else getCatalogItemDetails,
            getResellers = if not FFlagRefreshPriceOnRetryAfterUpsell then nil else getResellers,
            getCreatorStoreProductInfo = if not GetFFlagEnableCreatorStorePurchasingCutover() then
                nil
            else
                Promise.promisify(getCreatorStoreProductInfo),
            getSubscriptionPurchaseInfo = Promise.promisify(getSubscriptionPurchaseInfo),
            performSubscriptionPurchase = Promise.promisify(performSubscriptionPurchase),
            getPurchaseWarning = Promise.promisify(getPurchaseWarning),
            postPurchaseWarningAcknowledge = Promise.promisify(postPurchaseWarningAcknowledge),
            checkUserPurchaseSettings = Promise.promisify(checkUserPurchaseSettings),
            getVngShopUrl = Promise.promisify(getVngShopUrl),
            performDevProductEdpPurchase = Promise.promisify(performDevProductEdpPurchase),
            getExperienceProductInfo = Promise.promisify(getExperienceProductInfo),
            performExperiencePurchase = Promise.promisify(performExperiencePurchase),
            getUniversePrivateServerSettings = Promise.promisify(getUniversePrivateServerSettings),
            performVIPServerPurchase = if not FFlagLuaAppsEnablePromptVIPServerPurchase then nil else performVIPServerPurchase,
            updateVIPServer = if not FFlagLuaAppsEnablePromptVIPServerPurchase then nil else updateVIPServer,
            updateVIPServerPermissions = if not FFlagLuaAppsEnablePromptVIPServerPurchase then nil else updateVIPServerPermissions,
            searchUsers = if not FFlagLuaAppsEnablePromptVIPServerPurchase then nil else searchUsers,
            performLookPurchase = Promise.promisify(performLookPurchase),
            getUnifiedPurchaseFlowUserEligibility = Promise.promisify(getUnifiedPurchaseFlowUserEligibility),
            performLookPurchaseBulkPurchase = if not FFlagPurchasePromptFetchCartPricingForLooks then
                nil
            else
                Promise.promisify(performLookPurchaseBulkPurchase),
            performDeveloperSubscriptionRobuxPurchase = if not FFlagEnableUnifiedPurchaseFlowForDevSubs then
                nil
            else
                Promise.promisify(performDeveloperSubscriptionRobuxPurchase),
            getSubscriptionProductInfo = if not FFlagEnableUnifiedPurchaseFlowForDevSubs then
                nil
            else
                Promise.promisify(getSubscriptionProductInfo),
            GetLookDetailsV2ProductInfo = if not FFlagUnifiedPurchaseSupportRefetchingLooksAfterUpsell then
                nil
            else
                Promise.promisify(GetLookDetailsV2ProductInfo),
            postCartPricing = postCartPricing,
            postInGameItemCartPricing = postInGameItemCartPricing,
        }
        local v2 = {
            __tostring = function() -- Line: 885
                return "Service(Network)"
            end,
        }

        setmetatable(v1, v2)

        return v1
    end,
}