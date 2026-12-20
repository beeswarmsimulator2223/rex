-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceOffers.InExperienceOffers.Utils.getSecondsUntilAnyKeyEmpties
-- Decompile time: 3.99 ms

local InExperienceOffers = script:FindFirstAncestor("InExperienceOffers")
local OffersDebugLogger = require(InExperienceOffers.Internal.OffersDebugLogger)
local OfferStatus = require(InExperienceOffers.Enums.OfferStatus)

require(InExperienceOffers.Types)

local function secondsUntilExpiry(a1, a2) -- Line: 11; upvalues: OfferStatus (val); types: a2: number
    local v1

    if a1.offerStatus ~= OfferStatus.Available then
        return nil
    end

    local expirationTimeInUTC = a1.expirationTimeInUTC

    if (if expirationTimeInUTC == nil then nil else DateTime.fromIsoDate(expirationTimeInUTC)) == nil then
        return nil
    end

    local v2 = (v1.UnixTimestampMillis - a2) / 1000

    if v2 > 0 then
        return v2
    end

    return nil
end

local function keyEmptiesInSeconds(a1, a2) -- Line: 26; upvalues: OfferStatus (val); types: a1: table, a2: number
    local expirationTimeInUTC, v1, v2, v3
    local v4 = nil
    local v5 = nil
    local v6 = nil

    for i, j in a1, v5, v6 do
        if j.offerStatus == OfferStatus.Available then
            expirationTimeInUTC = j.expirationTimeInUTC
            v1 = if expirationTimeInUTC == nil then nil else DateTime.fromIsoDate(expirationTimeInUTC)

            if v1 ~= nil then
                v2 = (v1.UnixTimestampMillis - a2) / 1000
                v3 = if not (v2 > 0) then nil else v2
            else
                v3 = nil
            end
        else
            v3 = nil
        end

        if v3 ~= nil then
            if v4 == nil or v4 < v3 then
                v4 = v3
            end
        end
    end

    return v4
end

return function(a1) -- Line: 41; upvalues: keyEmptiesInSeconds (val), OffersDebugLogger (val)
    local v1
    local UnixTimestampMillis = DateTime.now().UnixTimestampMillis
    local u26 = nil
    local v2 = nil
    local v3 = nil

    for i, j in a1, v2, v3 do
        v1 = keyEmptiesInSeconds(j, UnixTimestampMillis)

        if v1 ~= nil then
            if u26 == nil or v1 < u26 then
                u26 = v1
            end
        end
    end

    OffersDebugLogger.logLazy(function() -- Line: 51; upvalues: u26 (ref)
        return string.format("getSecondsUntilAnyKeyEmpties return %s", (tostring(u26)))
    end)

    return u26
end