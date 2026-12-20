-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceOffers.InExperienceOffers.Stores.GetOffersStore.createOffersStore
-- Decompile time: 36.22 ms

local InExperienceOffers = script:FindFirstAncestor("InExperienceOffers")
local Parent = InExperienceOffers.Parent

require(Parent.Promise)

local SharedFlags = require(Parent.SharedFlags)
local Signals = require(Parent.Signals)
local createSessionScopedSignal = (require(Parent.SignalsUtils)).createSessionScopedSignal
local getAllUserOffers = require(InExperienceOffers.Api.getAllUserOffers)
local OffersDebugLogger = require(InExperienceOffers.Internal.OffersDebugLogger)

require(InExperienceOffers.Types)

local MockGetAllUserOffers = require(InExperienceOffers.Mocks.MockGetAllUserOffers)
local getSecondsUntilNextExpiration = require(InExperienceOffers.Utils.getSecondsUntilNextExpiration)
local getSecondsUntilAnyKeyEmpties = require(InExperienceOffers.Utils.getSecondsUntilAnyKeyEmpties)
local isNotificationEligible = require(InExperienceOffers.Utils.isNotificationEligible)
local FeatureKey = require(InExperienceOffers.Enums.FeatureKey)
local NotificationLocation = require(InExperienceOffers.Enums.NotificationLocation)
local FFlagHideOfferNotificationsWhenShopEmpty = SharedFlags.FFlagHideOfferNotificationsWhenShopEmpty
local FFlagOffersMergeStoreResults = require(InExperienceOffers.Flags.FFlagOffersMergeStoreResults)
local FFlagUseMockUserOffers = require(InExperienceOffers.Flags.FFlagUseMockUserOffers)
local FIntOfferExpirationRefetchBufferSeconds = require(InExperienceOffers.Flags.FIntOfferExpirationRefetchBufferSeconds)
local FIntOfferExpirationRefetchJitterSeconds = require(InExperienceOffers.Flags.FIntOfferExpirationRefetchJitterSeconds)
local FIntOfferExpirationRefetchMaxCount = require(InExperienceOffers.Flags.FIntOfferExpirationRefetchMaxCount)
local FFlagOffersPerKeyExpiryRefetch = require(InExperienceOffers.Flags.FFlagOffersPerKeyExpiryRefetch)
local FFlagOffersShopScopedNotification = require(InExperienceOffers.Flags.FFlagOffersShopScopedNotification)

local function normalizePresentationData(a1) -- Line: 101; types: a1: table?
    if a1 == nil then
        return nil
    end

    local v1 = {}
    local v2 = nil
    local v3 = nil

    for i, j in a1, v2, v3 do
        if j.banner ~= nil then
            v1.banner = j.banner
        end

        if j.menuBadge ~= nil then
            v1.menuBadge = j.menuBadge
        end

        if j.tooltip ~= nil then
            v1.tooltip = j.tooltip
        end
    end

    return v1
end

local function normalizeOffer(a1) -- Line: 120; upvalues: normalizePresentationData (val)
    return {
        offerId = a1.offerId,
        offerStatus = a1.offerStatus,
        featureKeys = a1.featureKeys,
        expirationTimeInUTC = a1.expirationTimeInUTC,
        presentationData = normalizePresentationData(a1.presentationData),
    }
end

local function bucketResponse(a1) -- Line: 133; upvalues: normalizePresentationData (val)
    local v1, v2, v3, v4
    local v5 = {}
    local v6 = nil
    local v7 = nil

    for i, j in a1.offers, v6, v7 do
        v3 = {
            offerId = j.offerId,
            offerStatus = j.offerStatus,
            featureKeys = j.featureKeys,
            expirationTimeInUTC = j.expirationTimeInUTC,
            presentationData = normalizePresentationData(j.presentationData),
        }
        v4 = nil
        v1 = nil

        for k, n in v3.featureKeys, v4, v1 do
            v2 = v5[n]

            if v2 == nil then
                v5[n] = {}
            end

            table.insert(v2, v3)
        end
    end

    return v5
end

local function mergeRequestedKeys(a1, a2, a3) -- Line: 153; types: a3: table
    local v1 = if a1 == nil then {} else table.clone(a1)

    for i, j in a3 do
        v1[j] = a2[j]
    end

    return v1
end

local function keysOf(a1) -- Line: 166
    local v1 = {}

    for i in a1 do
        table.insert(v1, i)
    end

    return v1
end

return function()
    -- Line: 174
    -- upvalues: createSessionScopedSignal (val), Signals (val), FFlagHideOfferNotificationsWhenShopEmpty (val)
    -- upvalues: FFlagOffersShopScopedNotification (val), FeatureKey (val), isNotificationEligible (val)
    -- upvalues: NotificationLocation (val), FFlagUseMockUserOffers (val), MockGetAllUserOffers (val)
    -- upvalues: getAllUserOffers (val), normalizePresentationData (val), bucketResponse (val), mergeRequestedKeys (val)
    -- upvalues: FFlagOffersMergeStoreResults (val), OffersDebugLogger (val), FIntOfferExpirationRefetchMaxCount (val)
    -- upvalues: FIntOfferExpirationRefetchBufferSeconds (val), FIntOfferExpirationRefetchJitterSeconds (val)
    -- upvalues: getSecondsUntilAnyKeyEmpties (val), FFlagOffersPerKeyExpiryRefetch (val)
    -- upvalues: getSecondsUntilNextExpiration (val)
    local u2, u3 = createSessionScopedSignal(nil)
    local u6, u7 = createSessionScopedSignal(nil)
    local u10, u11 = createSessionScopedSignal(false)
    local u15, v1 = Signals.createSignal(false)
    local u20, v2 = Signals.createSignal(true)
    local u25, v3 = Signals.createSignal(true)
    local v4 = Signals.createComputed(function(a1)
        -- Line: 209
        -- upvalues: u2 (val), u6 (val), u20 (val), FFlagHideOfferNotificationsWhenShopEmpty (upval), u25 (val)
        -- upvalues: FFlagOffersShopScopedNotification (upval), FeatureKey (upval), isNotificationEligible (upval)
        local v1 = u2(a1)
        local v2 = u6(a1)

        if v1 ~= nil and v2 ~= nil then
            if not u20(a1) then
                return false
            end

            if FFlagHideOfferNotificationsWhenShopEmpty and not u25(a1) then
                return false
            end

            if FFlagOffersShopScopedNotification then
                local v3 = v1[FeatureKey.RobloxShop]

                if v3 ~= nil then
                    for m, i5 in v3 do
                        if isNotificationEligible(i5, v2) then
                            return true
                        end
                    end
                end

                return false
            end

            local v4 = nil
            local v5 = nil

            for i, j in v1, v4, v5 do
                for k, n in j do
                    if isNotificationEligible(n, v2) then
                        return true
                    end
                end
            end

            return false
        end

        return false
    end)
    local v5 = Signals.createComputed(function(a1)
        -- Line: 254
        -- upvalues: u10 (val), NotificationLocation (upval), u2 (val), u6 (val)
        -- upvalues: FFlagHideOfferNotificationsWhenShopEmpty (upval), u25 (val), u15 (val), u20 (val)
        -- upvalues: FFlagOffersShopScopedNotification (upval), FeatureKey (upval), isNotificationEligible (upval)
        if u10(a1) then
            return NotificationLocation.None
        end

        local v1 = u2(a1)
        local v2 = u6(a1)

        if v1 ~= nil and v2 ~= nil then
            if FFlagHideOfferNotificationsWhenShopEmpty and not u25(a1) then
                return NotificationLocation.None
            end

            local v3 = u15(a1)

            if not v3 and not u20(a1) then
                return NotificationLocation.None
            end

            local GlobalIcon = if not v3 then
                NotificationLocation.Hamburger
            else
                NotificationLocation.GlobalIcon

            if FFlagOffersShopScopedNotification then
                local v4 = v1[FeatureKey.RobloxShop]

                if v4 ~= nil then
                    for m, i5 in v4 do
                        if isNotificationEligible(i5, v2) then
                            return GlobalIcon
                        end
                    end
                end

                return NotificationLocation.None
            end

            local v5 = nil
            local v6 = nil

            for i, j in v1, v5, v6 do
                for k, n in j do
                    if isNotificationEligible(n, v2) then
                        return GlobalIcon
                    end
                end
            end

            return NotificationLocation.None
        end

        return NotificationLocation.None
    end)
    local u39 = if not FFlagUseMockUserOffers then getAllUserOffers else MockGetAllUserOffers
    local u40 = nil
    local u41 = nil
    local u42 = 0
    local u43 = 0
    local scheduleExpirationRefetch = nil

    local function cancelExpirationRefetch() -- Line: 343; upvalues: u41 (ref)
        if u41 ~= nil then
            pcall(task.cancel, u41)

            u41 = nil
        end
    end

    local function commitOffers(a1)
        -- Line: 359
        -- upvalues: normalizePresentationData (upval), u3 (val), scheduleExpirationRefetch (ref)
        local v1, v2, v3, v4
        local v5 = {}
        local v6 = nil
        local v7 = nil

        for i, j in a1.offers, v6, v7 do
            v3 = {
                offerId = j.offerId,
                offerStatus = j.offerStatus,
                featureKeys = j.featureKeys,
                expirationTimeInUTC = j.expirationTimeInUTC,
                presentationData = normalizePresentationData(j.presentationData),
            }
            v4 = nil
            v1 = nil

            for k, n in v3.featureKeys, v4, v1 do
                v2 = v5[n]

                if v2 == nil then
                    v5[n] = {}
                end

                table.insert(v2, v3)
            end
        end

        u3(v5)
        scheduleExpirationRefetch(v5)
    end

    local function commitMergedOffers(a1, a2)
        -- Line: 379
        -- upvalues: bucketResponse (upval), mergeRequestedKeys (upval), u2 (val), u3 (val)
        -- upvalues: scheduleExpirationRefetch (ref)
        -- types: a1: table
        local v1 = bucketResponse(a2)
        local v2 = mergeRequestedKeys(u2(false), v1, a1)

        u3(v2)
        scheduleExpirationRefetch(v2)
    end

    local function expireShopOffers() -- Line: 390; upvalues: u2 (val), FeatureKey (upval), u3 (val)
        local v1 = u2(false)

        if v1 ~= nil and v1[FeatureKey.RobloxShop] ~= nil then
            local v2 = {}

            for i, j in v1 do
                if i ~= FeatureKey.RobloxShop then
                    v2[i] = j
                end
            end

            u3(v2)
        end
    end

    local function commitOffersIfCurrent(a1, a2)
        -- Line: 404
        -- upvalues: u43 (ref), commitOffers (val)
        -- types: a1: number
        if a1 ~= u43 then
            return
        end

        commitOffers(a2)
    end

    local function commitMergedOffersIfCurrent(a1, a2, a3)
        -- Line: 411
        -- upvalues: u43 (ref), bucketResponse (upval), mergeRequestedKeys (upval), u2 (val), u3 (val)
        -- upvalues: scheduleExpirationRefetch (ref)
        -- types: a1: number, a2: table
        if a1 ~= u43 then
            return
        end

        local v1 = bucketResponse(a3)
        local v2 = mergeRequestedKeys(u2(false), v1, a2)

        u3(v2)
        scheduleExpirationRefetch(v2)
    end

    local function armExpirationRefetch(a1, a2)
        -- Line: 463
        -- upvalues: u42 (ref), FIntOfferExpirationRefetchMaxCount (upval)
        -- upvalues: FIntOfferExpirationRefetchBufferSeconds (upval), FIntOfferExpirationRefetchJitterSeconds (upval)
        -- upvalues: u41 (ref), u43 (ref), u39 (val), FFlagOffersMergeStoreResults (upval), bucketResponse (upval)
        -- upvalues: mergeRequestedKeys (upval), u2 (val), u3 (val), scheduleExpirationRefetch (ref), commitOffers (val)
        -- upvalues: OffersDebugLogger (upval)
        -- types: a1: table, a2: number
        if FIntOfferExpirationRefetchMaxCount <= u42 then
            return
        end

        local v1 = a2 + FIntOfferExpirationRefetchBufferSeconds

        if FIntOfferExpirationRefetchJitterSeconds > 0 then
            v1 = v1 + math.random() * FIntOfferExpirationRefetchJitterSeconds
        end

        u41 = task.delay(
            v1,
            function()
                -- Line: 472
                -- upvalues: u41 (upval), u42 (upval), u43 (upval), u39 (upval), a1 (val)
                -- upvalues: FFlagOffersMergeStoreResults (upval), bucketResponse (upval), mergeRequestedKeys (upval)
                -- upvalues: u2 (upval), u3 (upval), scheduleExpirationRefetch (upval), commitOffers (upval)
                -- upvalues: OffersDebugLogger (upval)
                u41 = nil
                u42 = u42 + 1
                local u3_2 = u43

                ;((u39(a1)):andThen(function(a1_2)
                    -- Line: 477
                    -- upvalues: FFlagOffersMergeStoreResults (upval), u3_2 (val), a1 (upval), u43 (upval)
                    -- upvalues: bucketResponse (upval), mergeRequestedKeys (upval), u2 (upval), u3 (upval)
                    -- upvalues: scheduleExpirationRefetch (upval), commitOffers (upval)
                    if not FFlagOffersMergeStoreResults then
                        if u3_2 ~= u43 then
                            return
                        end

                        commitOffers(a1_2)

                        return
                    end

                    local v1 = a1

                    if u3_2 ~= u43 then
                        return
                    end

                    local v2 = bucketResponse(a1_2)
                    local v3 = mergeRequestedKeys(u2(false), v2, v1)

                    u3(v3)
                    scheduleExpirationRefetch(v3)
                end)):catch(function(a1)
                    -- Line: 484
                    -- upvalues: u3_2 (val), u43 (upval), OffersDebugLogger (upval), u2 (upval)
                    -- upvalues: scheduleExpirationRefetch (upval)
                    if u3_2 ~= u43 then
                        return
                    end

                    OffersDebugLogger.log("expiration refetch failed: " .. tostring(a1))

                    local v1 = u2(false)

                    if v1 ~= nil then
                        scheduleExpirationRefetch(v1)
                    end
                end)
            end
        )
    end

    local function scheduleExpirationRefetchPerKey(a1)
        -- Line: 501
        -- upvalues: u41 (ref), getSecondsUntilAnyKeyEmpties (upval), armExpirationRefetch (val)
        if u41 ~= nil then
            pcall(task.cancel, u41)

            u41 = nil
        end

        local v1 = getSecondsUntilAnyKeyEmpties(a1)

        if v1 == nil then
            return
        end

        local v2 = {}

        for i in a1 do
            table.insert(v2, i)
        end

        armExpirationRefetch(v2, v1)
    end

    function scheduleExpirationRefetch(a1)
        -- Line: 520
        -- upvalues: FFlagOffersPerKeyExpiryRefetch (upval), u41 (ref), getSecondsUntilAnyKeyEmpties (upval)
        -- upvalues: armExpirationRefetch (val), u40 (ref), getSecondsUntilNextExpiration (upval), u42 (ref)
        -- upvalues: FIntOfferExpirationRefetchMaxCount (upval), FIntOfferExpirationRefetchBufferSeconds (upval)
        -- upvalues: FIntOfferExpirationRefetchJitterSeconds (upval), u43 (ref), u39 (val)
        -- upvalues: FFlagOffersMergeStoreResults (upval), bucketResponse (upval), mergeRequestedKeys (upval), u2 (val)
        -- upvalues: u3 (val), scheduleExpirationRefetch (ref), commitOffers (val), OffersDebugLogger (upval)
        -- upvalues: expireShopOffers (val)
        local v1

        if FFlagOffersPerKeyExpiryRefetch then
            if u41 ~= nil then
                pcall(task.cancel, u41)

                u41 = nil
            end

            local v2 = getSecondsUntilAnyKeyEmpties(a1)

            if v2 == nil then
                return
            end

            v1 = {}

            for i in a1 do
                table.insert(v1, i)
            end

            armExpirationRefetch(v1, v2)

            return
        end

        if u41 ~= nil then
            pcall(task.cancel, u41)

            u41 = nil
        end

        local u38 = u40
        local v3 = getSecondsUntilNextExpiration(a1)

        if u38 ~= nil and v3 ~= nil then
            if FIntOfferExpirationRefetchMaxCount <= u42 then
                return
            end

            v1 = v3 + FIntOfferExpirationRefetchBufferSeconds

            if FIntOfferExpirationRefetchJitterSeconds > 0 then
                v1 = v1 + math.random() * FIntOfferExpirationRefetchJitterSeconds
            end

            u41 = task.delay(
                v1,
                function()
                    -- Line: 541
                    -- upvalues: u41 (upval), u42 (upval), u43 (upval), u39 (upval), u38 (val)
                    -- upvalues: FFlagOffersMergeStoreResults (upval), bucketResponse (upval)
                    -- upvalues: mergeRequestedKeys (upval), u2 (upval), u3 (upval), scheduleExpirationRefetch (upval)
                    -- upvalues: commitOffers (upval), OffersDebugLogger (upval), expireShopOffers (upval)
                    u41 = nil
                    u42 = u42 + 1
                    local u3_2 = u43

                    ;((u39(u38)):andThen(function(a1)
                        -- Line: 548
                        -- upvalues: FFlagOffersMergeStoreResults (upval), u3_2 (val), u38 (upval), u43 (upval)
                        -- upvalues: bucketResponse (upval), mergeRequestedKeys (upval), u2 (upval), u3 (upval)
                        -- upvalues: scheduleExpirationRefetch (upval), commitOffers (upval)
                        if not FFlagOffersMergeStoreResults then
                            if u3_2 ~= u43 then
                                return
                            end

                            commitOffers(a1)

                            return
                        end

                        local v1 = u38

                        if u3_2 ~= u43 then
                            return
                        end

                        local v2 = bucketResponse(a1)
                        local v3 = mergeRequestedKeys(u2(false), v2, v1)

                        u3(v3)
                        scheduleExpirationRefetch(v3)
                    end)):catch(function(a1)
                        -- Line: 555
                        -- upvalues: u3_2 (val), u43 (upval), OffersDebugLogger (upval), expireShopOffers (upval)
                        if u3_2 ~= u43 then
                            return
                        end

                        OffersDebugLogger.log("expiration refetch failed, expiring shop offers: " .. tostring(a1))
                        expireShopOffers()
                    end)
                end
            )
        end
    end

    return {
        getOffers = u2,
        getOfferNotificationShown = v4,
        getOfferNotificationShownWithEnum = v5,
        getOfferExposureSnapshot = u6,
        getHasInExperienceShopOpened = u10,
        getIsInExperienceShopGlobalIconAvailable = u15,
        getIsShopAvailable = u20,
        getShopHasItems = u25,
        fetchOffers = function(a1)
            -- Line: 432
            -- upvalues: u40 (ref), u41 (ref), u43 (ref), u39 (val), FFlagOffersMergeStoreResults (upval)
            -- upvalues: bucketResponse (upval), mergeRequestedKeys (upval), u2 (val), u3 (val)
            -- upvalues: scheduleExpirationRefetch (ref), commitOffers (val), OffersDebugLogger (upval)
            -- types: a1: table
            u40 = a1

            if u41 ~= nil then
                pcall(task.cancel, u41)

                u41 = nil
            end

            u43 = u43 + 1
            local u9 = u43

            ;((u39(a1)):andThen(function(a1_2)
                -- Line: 438
                -- upvalues: FFlagOffersMergeStoreResults (upval), u9 (val), a1 (val), u43 (upval)
                -- upvalues: bucketResponse (upval), mergeRequestedKeys (upval), u2 (upval), u3 (upval)
                -- upvalues: scheduleExpirationRefetch (upval), commitOffers (upval)
                if not FFlagOffersMergeStoreResults then
                    if u9 ~= u43 then
                        return
                    end

                    commitOffers(a1_2)

                    return
                end

                if u9 ~= u43 then
                    return
                end

                local v1 = bucketResponse(a1_2)
                local v2 = mergeRequestedKeys(u2(false), v1, a1)

                u3(v2)
                scheduleExpirationRefetch(v2)
            end)):catch(function(a1)
                -- Line: 445
                -- upvalues: OffersDebugLogger (upval), u9 (val), u43 (upval), u2 (upval)
                -- upvalues: scheduleExpirationRefetch (upval)
                OffersDebugLogger.log("fetchOffers failed: " .. tostring(a1))

                if u9 == u43 then
                    local v1 = u2(false)

                    if v1 ~= nil then
                        scheduleExpirationRefetch(v1)
                    end
                end
            end)
        end,
        hydrateOfferExposureSnapshot = function(a1) -- Line: 313; upvalues: u6 (val), u7 (val)
            if u6(false) == nil then
                u7(a1)
            end
        end,
        markInExperienceShopOpened = function() -- Line: 319; upvalues: u11 (val)
            u11(true)
        end,
        setInExperienceShopGlobalIconAvailable = v1,
        setIsShopAvailable = v2,
        setShopHasItems = v3,
    }
end