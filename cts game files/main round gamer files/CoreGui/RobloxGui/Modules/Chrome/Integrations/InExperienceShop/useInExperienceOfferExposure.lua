-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Chrome.Integrations.InExperienceShop.useInExperienceOfferExposure
-- Decompile time: 6.10 ms

local v1
local Chrome = script:FindFirstAncestor("Chrome")
local CorePackages = game:GetService("CorePackages")
local React = require(CorePackages.Packages.React)
local Signals = require(CorePackages.Packages.Signals)
local InExperienceOffers = require(CorePackages.Workspace.Packages.InExperienceOffers)
local SharedFlags = require(CorePackages.Workspace.Packages.SharedFlags)
local LocalStore = require(Chrome.ChromeShared.Service.LocalStore)
local FFlagOfferNotifyOnGlobalIcon = SharedFlags.FFlagOfferNotifyOnGlobalIcon
local getOffersStore = InExperienceOffers.getOffersStore
local isNotificationEligible = InExperienceOffers.Utils.isNotificationEligible
local NotificationLocation = InExperienceOffers.NotificationLocation
local u43 = game:DefineFastString("InExperienceOfferExposureStorageKey", "InExperienceOfferExposure")
local u49 = game:DefineFastInt("InExperienceOfferExposureMaxStoredOffers", 50)
local u50 = {}

local function loadPersistedTally() -- Line: 36; upvalues: LocalStore (val), u43 (val)
    local v1
    local v2 = LocalStore.loadForLocalPlayer(u43)
    local v3 = {}

    if type(v2) ~= "table" then
        return v3
    end

    for i, j in v2 do
        if type(i) == "string"
            and type(j) == "table"
            and type(j.exposureCount) == "number"
            and type(j.lastExposureUTCTime) == "string" then
            v1 = {exposureCount = j.exposureCount, lastExposureUTCTime = j.lastExposureUTCTime}
            v3[i] = v1
        end
    end

    return v3
end

local function withOldestEvicted(a1) -- Line: 61; upvalues: u49 (val)
    local v1
    local v2 = {}

    for i in a1 do
        table.insert(v2, i)
    end

    if #v2 <= u49 then
        return a1
    end

    table.sort(
        v2,
        function(a1_2, a2) -- Line: 70; upvalues: a1 (val)
            local lastExposureUTCTime = a1[a1_2].lastExposureUTCTime
            return a1[a2].lastExposureUTCTime < lastExposureUTCTime
        end
    )

    local v3 = {}

    for j = 1, u49 do
        v1 = v2[j]
        v3[v1] = a1[v1]
    end

    return v3
end

local function tallyExposures(a1, a2)
    -- Line: 84
    -- upvalues: u50 (val), isNotificationEligible (val), loadPersistedTally (val), withOldestEvicted (val)
    -- upvalues: LocalStore (val), u43 (val)
    if a1 ~= nil and a2 ~= nil then
        local v1, v2
        local v3 = {}
        local v4 = nil
        local v5 = nil

        for i, j in a1, v4, v5 do
            for k, n in j do
                if not u50[n.offerId] and isNotificationEligible(n, v6) then
                    u50[n.offerId] = true
                    table.insert(v3, n.offerId)
                end
            end
        end

        if #v3 == 0 then
            return
        end

        local v7 = loadPersistedTally()
        v4 = DateTime.now():ToIsoDate()
        local v8 = nil
        local v9 = nil

        for m, i5 in v3, v8, v9 do
            v1 = v7[i5]
            v2 = {
                exposureCount = if v1 == nil then 1 else v1.exposureCount + 1,
                lastExposureUTCTime = v4,
            }
            v7[i5] = v2
        end

        v7 = withOldestEvicted(v7)
        LocalStore.storeForLocalPlayer(u43, v7)
    end
end

return function()
    -- Line: 118
    -- upvalues: React (val), getOffersStore (val), loadPersistedTally (val), Signals (val)
    -- upvalues: FFlagOfferNotifyOnGlobalIcon (val), NotificationLocation (val), tallyExposures (val)
    React.useEffect(
        function()
            -- Line: 119
            -- upvalues: getOffersStore (upval), loadPersistedTally (upval), Signals (upval)
            -- upvalues: FFlagOfferNotifyOnGlobalIcon (upval), NotificationLocation (upval), tallyExposures (upval)
            local u2 = getOffersStore(false)
            u2.hydrateOfferExposureSnapshot((loadPersistedTally()))

            return Signals.createEffect(function(a1)
                -- Line: 128
                -- upvalues: FFlagOfferNotifyOnGlobalIcon (upval), u2 (val), NotificationLocation (upval)
                -- upvalues: tallyExposures (upval)
                if FFlagOfferNotifyOnGlobalIcon then
                    if (u2.getOfferNotificationShownWithEnum(a1)) == NotificationLocation.None then
                        return
                    end

                    tallyExposures(u2.getOffers(a1), u2.getOfferExposureSnapshot(a1))

                    return
                end

                if not u2.getIsShopAvailable(a1) then
                    return
                end

                tallyExposures(u2.getOffers(a1), u2.getOfferExposureSnapshot(a1))
            end)
        end,
        {}
    )
end