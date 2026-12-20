-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceOffers.InExperienceOffers.prefetchOffersOnGameJoin
-- Decompile time: 4.01 ms

local InExperienceOffers = script:FindFirstAncestor("InExperienceOffers")
local Parent = InExperienceOffers.Parent
local FFlagEnableOffersPrefetch = (require(Parent.SharedFlags)).FFlagEnableOffersPrefetch
local FIntOffersPrefetchDelayMs = require(InExperienceOffers.Flags.FIntOffersPrefetchDelayMs)
local FStringOffersPrefetchFeatureKeys = require(InExperienceOffers.Flags.FStringOffersPrefetchFeatureKeys)
local GetOffersStore = require(InExperienceOffers.Stores.GetOffersStore)

require(InExperienceOffers.Enums.FeatureKey)

local whenJoinSettles = require(InExperienceOffers.JoinLifecycle.whenJoinSettles)
local schedulePrefetchDelay = require(InExperienceOffers.JoinLifecycle.schedulePrefetchDelay)
local OffersDebugLogger = require(InExperienceOffers.Internal.OffersDebugLogger)
local u41 = (function(a1) -- Line: 20; types: a1: string
    local v1
    local v2 = {}

    for i, j in string.split(a1, ",") do
        v1 = j:match("^%s*(.-)%s*$")

        if v1 and v1 ~= "" then
            table.insert(v2, v1)
        end
    end

    return v2
end)(FStringOffersPrefetchFeatureKeys)

local function triggerFetch() -- Line: 33; upvalues: u41 (val), GetOffersStore (val)
    if #u41 == 0 then
        return
    end

    GetOffersStore(false).fetchOffers(u41)
end

return function()
    -- Line: 45
    -- upvalues: FFlagEnableOffersPrefetch (val), OffersDebugLogger (val), whenJoinSettles (val)
    -- upvalues: FIntOffersPrefetchDelayMs (val), u41 (val), GetOffersStore (val), schedulePrefetchDelay (val)
    -- upvalues: triggerFetch (val)
    if not FFlagEnableOffersPrefetch then
        return
    end

    OffersDebugLogger.log("prefetchOffersOnGameJoin: waiting for join to settle")

    whenJoinSettles(function(a1)
        -- Line: 50
        -- upvalues: OffersDebugLogger (upval), FIntOffersPrefetchDelayMs (upval), u41 (upval), GetOffersStore (upval)
        -- upvalues: schedulePrefetchDelay (upval), triggerFetch (upval)
        OffersDebugLogger.logLazy(function() -- Line: 51; upvalues: a1 (val)
            return "prefetchOffersOnGameJoin: join settled path=" .. a1
        end)

        local v1 = FIntOffersPrefetchDelayMs

        if not (v1 <= 0) then
            schedulePrefetchDelay(v1 / 1000, triggerFetch)
            return
        end

        if #u41 == 0 then
            return
        end

        GetOffersStore(false).fetchOffers(u41)
    end)
end