-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceCatalog.AvatarExperienceCatalog.Stores.createCatalogOffersBannerStore
-- Decompile time: 5.85 ms

local AvatarExperienceCatalog = script:FindFirstAncestor("AvatarExperienceCatalog")
local Parent = AvatarExperienceCatalog.Parent
local Players = game:GetService("Players")
local sendAXCounterV2 = (require(Parent.AvatarExperienceAnalytics)).sendAXCounterV2
local FFlagAXCatalogOffersBannerMockApi = (require(Parent.AvatarExperienceFlags)).FFlagAXCatalogOffersBannerMockApi
local PurchasePromptLite = require(Parent.PurchasePromptLite)
local Signals = require(Parent.Signals)

require(Parent.LuauPolyfill)

local Constants = require(AvatarExperienceCatalog.Constants)
local getMarketplaceOffersBanner = (require(AvatarExperienceCatalog.Api.GetMarketplaceOffersBanner.getMarketplaceOffersBanner)).getMarketplaceOffersBanner
local mockGetOffersForUser = require(AvatarExperienceCatalog.Api.GetMarketplaceOffersBanner.mockGetOffersForUser).mockGetOffersForUser

require(AvatarExperienceCatalog.Api.GetMarketplaceOffersBanner.MarketplaceOffersBannerTypes)

local getLocalUserId = require(AvatarExperienceCatalog.Utils.getLocalUserId)

return function()
    -- Line: 53
    -- upvalues: Signals (val), FFlagAXCatalogOffersBannerMockApi (val), mockGetOffersForUser (val)
    -- upvalues: sendAXCounterV2 (val), Constants (val), getLocalUserId (val), Players (val)
    -- upvalues: getMarketplaceOffersBanner (val), PurchasePromptLite (val)
    local v1, u4 = Signals.createSignal(nil)
    local v2, v3 = Signals.createSignal(false)
    local u13, u14 = Signals.createSignal(false)
    local v4, u19 = Signals.createSignal(false)
    local u20 = nil

    local function fetchOffers(a1, a2)
        -- Line: 67
        -- upvalues: u20 (ref), u14 (val), u19 (val), FFlagAXCatalogOffersBannerMockApi (upval)
        -- upvalues: mockGetOffersForUser (upval), sendAXCounterV2 (upval), Constants (upval), u4 (val)
        -- upvalues: getLocalUserId (upval), Players (upval), getMarketplaceOffersBanner (upval)
        -- types: a1: function
        local v1, v2
        u20 = a1

        u14(true)

        local u5 = false
        local u6 = false
        local u7 = nil

        local function finishOnce(a1) -- Line: 78; upvalues: u6 (ref), u14 (upval), u19 (upval); types: a1: boolean
            if u6 then
                return
            end

            u6 = true
            u14(false)

            if not a1 then
                u19(true)
            end
        end

        local function cleanup() -- Line: 89; upvalues: u5 (ref), u7 (ref), u6 (ref), u14 (upval)
            if u5 then
                return
            end

            u5 = true

            if u7 then
                u7()
            end

            if u6 then
                return
            end

            u6 = true
            u14(false)
        end

        if FFlagAXCatalogOffersBannerMockApi then
            v1, v2 = mockGetOffersForUser()
            u7 = v2

            ;(v1:andThen(function(a1)
                -- Line: 104
                -- upvalues: u5 (ref), sendAXCounterV2 (upval), Constants (upval), u4 (upval), u6 (ref), u14 (upval)
                -- upvalues: u19 (upval)
                if not u5 and a1 then
                    sendAXCounterV2(Constants.COUNTERS.CatalogOffersBanner.fetchSucceeded)
                    u4(a1)
                end

                if u6 then
                    return
                end

                u6 = true
                u14(false)

                if not u5 then
                    u19(true)
                end
            end)):catch(function(a1)
                -- Line: 111
                -- upvalues: u5 (ref), sendAXCounterV2 (upval), Constants (upval), u6 (ref), u14 (upval), u19 (upval)
                if not u5 then
                    sendAXCounterV2(Constants.COUNTERS.CatalogOffersBanner.fetchFailed)
                    warn("[catalogOffersBannerStore] mock failed:", a1)
                end

                if u6 then
                    return
                end

                u6 = true
                u14(false)

                if not u5 then
                    u19(true)
                end
            end)

            return cleanup
        end

        v1 = getLocalUserId(Players)

        if v1 ~= nil then
            local v3
            v2, v3 = getMarketplaceOffersBanner(v1, a1, a2)
            u7 = v3

            ;(v2:andThen(function(a1)
                -- Line: 131
                -- upvalues: u5 (ref), sendAXCounterV2 (upval), Constants (upval), u4 (upval), u6 (ref), u14 (upval)
                -- upvalues: u19 (upval)
                if not u5 then
                    if a1 then
                        sendAXCounterV2(Constants.COUNTERS.CatalogOffersBanner.fetchSucceeded)
                    end

                    u4(a1)
                end

                if u6 then
                    return
                end

                u6 = true
                u14(false)

                if not u5 then
                    u19(true)
                end
            end)):catch(function(a1)
                -- Line: 140
                -- upvalues: u5 (ref), sendAXCounterV2 (upval), Constants (upval), u6 (ref), u14 (upval), u19 (upval)
                if not u5 then
                    sendAXCounterV2(Constants.COUNTERS.CatalogOffersBanner.fetchFailed)
                    warn("[catalogOffersBannerStore] fetch failed:", a1)
                end

                if u6 then
                    return
                end

                u6 = true
                u14(false)

                if not u5 then
                    u19(true)
                end
            end)

            return cleanup
        end

        warn("[catalogOffersBannerStore] no LocalPlayer; skipping offers fetch")

        if not u6 then
            u6 = true
            u14(false)
            u19(true)
        end

        return function() -- Line: 125
        end
    end

    PurchasePromptLite.Events.purchaseCompletedEvent:Connect(function()
        -- Line: 154
        -- upvalues: u20 (ref), u13 (val), fetchOffers (val)
        if not u20 or u13(false) then
            return
        end

        fetchOffers(u20, "cart")
    end)

    return {
        getPayload = v1,
        setPayload = u4,
        getDismissed = v2,
        setDismissed = v3,
        getHasCompletedOffersFetch = v4,
        getOffersFetchInProgress = u13,
        fetchOffers = fetchOffers,
        notifyPurchaseCompleted = function() -- Line: 65
        end,
    }
end