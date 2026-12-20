-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Gifting.Gifting.Hooks.useGiftEligibility
-- Decompile time: 4.73 ms

local Gifting = script:FindFirstAncestor("Gifting")
local Parent = Gifting.Parent
local DataHydration = require(Parent.DataHydration)
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local DataStatus = DataHydration.DataStatus

require(Gifting.Models.CanGiftResponseModel)
require(Gifting.Stores.createCanGiftStore)

local getCanGiftStore = require(Gifting.Stores.getCanGiftStore)
local GiftEligibility = require(Gifting.Enums.GiftEligibility)
local itemGiftabilityCacheKey = require(Gifting.Stores.itemGiftabilityCacheKey)

require(Gifting.Types)

local buildItemGiftabilityKey = itemGiftabilityCacheKey.buildItemGiftabilityKey
local u43 = {}

local function buildItemsSignature(a1) -- Line: 43; upvalues: buildItemGiftabilityKey (val); types: a1: table?
    if a1 ~= nil and #a1 ~= 0 then
        local v1 = {}

        for i, j in a1 do
            table.insert(v1, (buildItemGiftabilityKey(j)))
        end

        return table.concat(v1, ",")
    end

    return nil
end

local function createEligibilitySignal(a1, a2)
    -- Line: 55
    -- upvalues: Signals (val), GiftEligibility (val), u43 (val), DataStatus (val)
    -- types: a2: table?
    local u6 = false

    if a2 ~= nil then
        u6 = #a2 > 0
    end

    local u9 = a1.getSenderEligibility()
    local u16 = if a2 == nil then
        {}
    else
        if not (#a2 > 0) then {} else a1.getAndFetchItemGiftabilities(a2)

    return Signals.createComputed(function(a1)
        -- Line: 62
        -- upvalues: u9 (val), GiftEligibility (upval), u43 (upval), u16 (val), DataStatus (upval), u6 (val)
        local v1, v2
        local v3 = u9.status(a1)
        local v4 = u9.data(a1)
        local eligibility = if v4 == nil then GiftEligibility.Unknown else v4.eligibility
        local requiredActions = if v4 == nil then u43 else v4.requiredActions
        local v5 = false
        local v6 = false
        local v7 = false
        local v8 = nil
        local v9 = nil
        local v10 = a1

        for i, j in u16, v8, v9 do
            v1 = j.status(v10)

            if v1 == DataStatus.NotReady then
                v5 = true
            elseif v1 == DataStatus.Failed then
                v6 = true
            end

            v2 = j.data(v10)

            if v2 == nil or not v2.isGiftable then
                v7 = true
            end
        end

        local v11 = true

        if v3 ~= DataStatus.NotReady then
            v11 = v5
        end

        v8 = true

        if v3 ~= DataStatus.Failed then
            v8 = v6
        end

        local v12 = {}
        local v13 = not v11

        if v13 then
            v13 = not v8

            if v13 then
                v13 = false

                if eligibility == GiftEligibility.Eligible then
                    v13 = not v7
                end
            end
        end

        v12.canGift = v13
        v12.areItemsGiftable = u6 and not v5 and not v6 and not v7
        v12.senderEligibility = eligibility
        v12.requiredActions = requiredActions
        v12.isLoading = v11
        v12.hasFailed = v8

        return v12
    end)
end

return function(a1, a2)
    -- Line: 109
    -- upvalues: getCanGiftStore (val), buildItemsSignature (val), React (val), createEligibilitySignal (val)
    -- upvalues: SignalsReact (val)
    -- types: a1: table?, a2: table?
    local u8 = if not a2 then nil else a2.store

    if not u8 then
        u8 = getCanGiftStore(false)
    end

    local v1 = buildItemsSignature(a1)
    local u17 = React.useRef(a1)
    u17.current = a1

    return SignalsReact.useSignalState(
        (React.useMemo(
            function() -- Line: 119; upvalues: createEligibilitySignal (upval), u8 (val), u17 (val)
                return createEligibilitySignal(u8, u17.current)
            end,
            {u8, v1}
        ))
    )
end