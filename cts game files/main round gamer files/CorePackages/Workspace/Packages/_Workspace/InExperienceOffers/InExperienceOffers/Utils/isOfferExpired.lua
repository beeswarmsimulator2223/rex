-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceOffers.InExperienceOffers.Utils.isOfferExpired
-- Decompile time: 1.24 ms

local InExperienceOffers = script:FindFirstAncestor("InExperienceOffers")
local OffersDebugLogger = require(InExperienceOffers.Internal.OffersDebugLogger)

require(InExperienceOffers.Types)

return function(a1) -- Line: 12; upvalues: OffersDebugLogger (val)
    local expirationTimeInUTC = a1.expirationTimeInUTC
    local u5 = if expirationTimeInUTC == nil then nil else DateTime.fromIsoDate(expirationTimeInUTC)

    OffersDebugLogger.logLazy(function() -- Line: 15; upvalues: a1 (val), expirationTimeInUTC (val), u5 (val)
        return string.format("isOfferExpired parse offerId=%s expirationTimeInUTC=%s parsedUnixMillis=%s", tostring(a1.offerId), tostring(expirationTimeInUTC), if u5 == nil then "nil" else tostring(u5.UnixTimestampMillis))
    end)

    if u5 == nil then
        OffersDebugLogger.log("isOfferExpired return false (unparsed or missing expiry)")
        return false
    end

    local u23 = u5.UnixTimestampMillis <= DateTime.now().UnixTimestampMillis
    OffersDebugLogger.logLazy(function() -- Line: 29; upvalues: u23 (val)
        return string.format("isOfferExpired return %s", (tostring(u23)))
    end)

    return u23
end