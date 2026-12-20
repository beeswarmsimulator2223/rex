-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceOffers.InExperienceOffers.Utils.getSecondsUntilNextExpiration
-- Decompile time: 3.58 ms

local InExperienceOffers = script:FindFirstAncestor("InExperienceOffers")
local OffersDebugLogger = require(InExperienceOffers.Internal.OffersDebugLogger)
local FeatureKey = require(InExperienceOffers.Enums.FeatureKey)
local OfferStatus = require(InExperienceOffers.Enums.OfferStatus)

require(InExperienceOffers.Types)

return function(a1) -- Line: 16; upvalues: FeatureKey (val), OfferStatus (val), OffersDebugLogger (val)
    local v1
    local UnixTimestampMillis = DateTime.now().UnixTimestampMillis
    local u47 = nil
    local v2 = a1[FeatureKey.RobloxShop]

    if v2 == nil then
        return nil
    end

    local v3 = nil
    local v4 = nil

    for i, j in v2, v3, v4 do
        if j.offerStatus == OfferStatus.Available then
            local expirationTimeInUTC = j.expirationTimeInUTC

            if expirationTimeInUTC == nil then
                u31 = nil
            else
                local u31 = DateTime.fromIsoDate(expirationTimeInUTC)
            end

            OffersDebugLogger.logLazy(function() -- Line: 32; upvalues: j (val), expirationTimeInUTC (val), u31 (val)
                return string.format("getSecondsUntilNextExpiration parse offerId=%s expirationTimeInUTC=%s parsedUnixMillis=%s", tostring(j.offerId), tostring(expirationTimeInUTC), if u31 == nil then "nil" else tostring(u31.UnixTimestampMillis))
            end)

            if u31 ~= nil then
                v1 = (u31.UnixTimestampMillis - UnixTimestampMillis) / 1000

                if v1 > 0 then
                    if u47 == nil or u47 < v1 then
                        u47 = v1
                    end
                end
            end
        end
    end

    OffersDebugLogger.logLazy(function() -- Line: 50; upvalues: u47 (ref)
        return string.format("getSecondsUntilNextExpiration return %s", (tostring(u47)))
    end)

    return u47
end