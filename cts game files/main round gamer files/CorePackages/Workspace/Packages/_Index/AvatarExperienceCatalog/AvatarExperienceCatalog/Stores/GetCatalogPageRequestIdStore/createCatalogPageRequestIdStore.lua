-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceCatalog.AvatarExperienceCatalog.Stores.GetCatalogPageRequestIdStore.createCatalogPageRequestIdStore
-- Decompile time: 9.60 ms

local HttpService = game:GetService("HttpService")
local AvatarExperienceCatalog = script:FindFirstAncestor("AvatarExperienceCatalog")
local Parent = AvatarExperienceCatalog.Parent
local Signals = require(Parent.Signals)
local normalizeScreenSizeForWire = require(Parent.AvatarExperienceCommon).Utils.normalizeScreenSizeForWire
local sendAXCounterV2 = require(Parent.AvatarExperienceAnalytics).sendAXCounterV2
local Constants = require(AvatarExperienceCatalog.Constants)
local AvatarExperienceFlags = require(Parent.AvatarExperienceFlags)
local FFlagAXSduiBracedPageRequestId = AvatarExperienceFlags.FFlagAXSduiBracedPageRequestId
local FFlagAXSduiPageVariantRequestId = AvatarExperienceFlags.FFlagAXSduiPageVariantRequestId
local FFlagAXSduiPublishRequestIdWithResponse = AvatarExperienceFlags.FFlagAXSduiPublishRequestIdWithResponse

local function getVariantKey(a1, a2)
    -- Line: 60
    -- upvalues: normalizeScreenSizeForWire (val)
    -- types: a1: string, a2: string
    return (("%*|%*"):format(a1, (normalizeScreenSizeForWire(a2))))
end

return function()
    -- Line: 64
    -- upvalues: Signals (val), FFlagAXSduiBracedPageRequestId (val), HttpService (val), sendAXCounterV2 (val)
    -- upvalues: Constants (val), normalizeScreenSizeForWire (val), FFlagAXSduiPageVariantRequestId (val)
    -- upvalues: FFlagAXSduiPublishRequestIdWithResponse (val)
    local u3, u4 = Signals.createSignal({})
    local u5 = {}
    local u6 = {}
    local u7 = {}
    local u8 = {}

    local function generateRequestId()
        -- Line: 74
        -- upvalues: FFlagAXSduiBracedPageRequestId (upval), HttpService (upval)
        if FFlagAXSduiBracedPageRequestId then
            return HttpService:GenerateGUID(true)
        end

        return HttpService:GenerateGUID(false)
    end

    local function setIdentifierRequestId(a1, a2)
        -- Line: 81
        -- upvalues: u3 (val), u4 (val)
        -- types: a1: string, a2: string
        local v1 = u3(false)

        if v1[a1] == a2 then
            return
        end

        local v2 = table.clone(v1)
        v2[a1] = a2

        u4(v2)
    end

    local function recordFetchedVariant(a1, a2, a3)
        -- Line: 91
        -- upvalues: u7 (val), sendAXCounterV2 (upval), Constants (upval), normalizeScreenSizeForWire (upval)
        -- types: a1: string, a2: string, a3: string
        local v1 = u7[a1]

        if v1 == nil then
            u7[a1] = {}
        end

        if v1[a2] then
            return
        end

        if next(v1) ~= nil then
            sendAXCounterV2(
                Constants.COUNTERS.CatalogPageSecondVariantFetched,
                {identifier = a1, screenSize = normalizeScreenSizeForWire(a3)}
            )
        end

        v1[a2] = true
    end

    local function getOrCreateVariantRequestIdForKey(a1, a2, a3)
        -- Line: 109
        -- upvalues: u5 (val), recordFetchedVariant (val), u6 (val), u3 (val), FFlagAXSduiBracedPageRequestId (upval)
        -- upvalues: HttpService (upval), u4 (val)
        -- types: a1: string, a2: string, a3: string
        local v1
        local v2 = u5[a2]

        if v2 ~= nil then
            return v2
        end

        recordFetchedVariant(a1, a2, a3)

        if u6[a1] ~= nil then
            v1 = if not FFlagAXSduiBracedPageRequestId then
                HttpService:GenerateGUID(false)
            else
                HttpService:GenerateGUID(true)
        else
            u6[a1] = a2
            v1 = u3(false)[a1]
                or (if not FFlagAXSduiBracedPageRequestId then
                    HttpService:GenerateGUID(false)
                else
                    HttpService:GenerateGUID(true))
        end

        u5[a2] = v1

        if u6[a1] == a2 then
            local v3 = u3(false)

            if v3[a1] == v1 then
                return v1
            end

            local v4 = table.clone(v3)
            v4[a1] = v1

            u4(v4)
        end

        return v1
    end

    local function resetPageRequestId(a1)
        -- Line: 164
        -- upvalues: FFlagAXSduiPageVariantRequestId (upval), u6 (val), u5 (val), u3 (val), u4 (val)
        -- types: a1: string
        local v1

        if FFlagAXSduiPageVariantRequestId then
            v1 = u6[a1]

            if v1 ~= nil then
                u5[v1] = nil
            end
        end

        v1 = u3(false)

        if v1[a1] == nil then
            return
        end

        local v2 = {}

        for i, j in v1 do
            if i ~= a1 then
                v2[i] = j
            end
        end

        u4(v2)
    end

    return {
        getPageRequestIdMap = u3,
        getOrCreatePageRequestId = function(a1)
            -- Line: 134
            -- upvalues: FFlagAXSduiPageVariantRequestId (upval), u6 (val), u5 (val), u3 (val)
            -- upvalues: FFlagAXSduiBracedPageRequestId (upval), HttpService (upval), u4 (val)
            -- types: a1: string
            local v1
            local v2 = nil

            if FFlagAXSduiPageVariantRequestId then
                v2 = u6[a1]

                if v2 ~= nil then
                    v1 = u5[v2]

                    if v1 ~= nil then
                        return v1
                    end
                end
            end

            v1 = u3(false)
            local v3 = v1[a1]

            if v3 ~= nil then
                return v3
            end

            local v4 = if not FFlagAXSduiBracedPageRequestId then
                HttpService:GenerateGUID(false)
            else
                if not FFlagAXSduiBracedPageRequestId then
                    HttpService:GenerateGUID(false)
                else
                    HttpService:GenerateGUID(true)

            if FFlagAXSduiPageVariantRequestId and v2 ~= nil then
                u5[v2] = v4
            end

            local v5 = table.clone(v1)
            v5[a1] = v4

            u4(v5)

            return v4
        end,
        resetPageRequestId = resetPageRequestId,
        getOrCreatePageVariantRequestId = function(a1, a2)
            -- Line: 186
            -- upvalues: getOrCreateVariantRequestIdForKey (val), normalizeScreenSizeForWire (upval)
            -- types: a1: string, a2: string
            return (getOrCreateVariantRequestIdForKey(a1, ("%*|%*"):format(a1, (normalizeScreenSizeForWire(a2))), a2))
        end,
        activatePageVariant = function(a1, a2)
            -- Line: 190
            -- upvalues: normalizeScreenSizeForWire (upval), getOrCreateVariantRequestIdForKey (val), u6 (val), u3 (val)
            -- upvalues: u4 (val)
            -- types: a1: string, a2: string
            local v1 = ("%*|%*"):format(a1, (normalizeScreenSizeForWire(a2)))
            local v2 = getOrCreateVariantRequestIdForKey(a1, v1, a2)
            u6[a1] = v1
            local v3 = u3(false)

            if v3[a1] == v2 then
                return v2
            end

            local v4 = table.clone(v3)
            v4[a1] = v2

            u4(v4)

            return v2
        end,
        resetPageVariantRequestId = function(a1, a2)
            -- Line: 198
            -- upvalues: normalizeScreenSizeForWire (upval), u6 (val), u5 (val)
            -- upvalues: FFlagAXSduiPublishRequestIdWithResponse (upval), u8 (val), resetPageRequestId (val)
            -- types: a1: string, a2: string
            local v1 = ("%*|%*"):format(a1, (normalizeScreenSizeForWire(a2)))
            local v2 = u6[a1]
            u5[v1] = nil

            if FFlagAXSduiPublishRequestIdWithResponse then
                u8[v1] = nil
            end

            if v2 == nil or v2 == v1 then
                resetPageRequestId(a1)
            end
        end,
        beginPageVariantRefresh = function(a1, a2)
            -- Line: 211
            -- upvalues: normalizeScreenSizeForWire (upval), u5 (val), getOrCreateVariantRequestIdForKey (val)
            -- upvalues: FFlagAXSduiBracedPageRequestId (upval), HttpService (upval), u8 (val)
            -- types: a1: string, a2: string
            local v1 = ("%*|%*"):format(a1, (normalizeScreenSizeForWire(a2)))

            if u5[v1] == nil then
                return (getOrCreateVariantRequestIdForKey(a1, v1, a2))
            end

            local v2 = if not FFlagAXSduiBracedPageRequestId then
                HttpService:GenerateGUID(false)
            else
                HttpService:GenerateGUID(true)
            u8[v1] = v2

            return v2
        end,
        getPageVariantRequestIdToSend = function(a1, a2)
            -- Line: 222
            -- upvalues: normalizeScreenSizeForWire (upval), u8 (val), getOrCreateVariantRequestIdForKey (val)
            -- types: a1: string, a2: string
            local v1 = ("%*|%*"):format(a1, (normalizeScreenSizeForWire(a2)))
            return u8[v1] or getOrCreateVariantRequestIdForKey(a1, v1, a2)
        end,
        commitPageVariantRequestId = function(a1, a2, a3)
            -- Line: 228
            -- upvalues: normalizeScreenSizeForWire (upval), u8 (val), u5 (val), u6 (val), u3 (val), u4 (val)
            -- types: a1: string, a2: string, a3: string
            local v1 = ("%*|%*"):format(a1, (normalizeScreenSizeForWire(a2)))

            if u8[v1] ~= a3 then
                return
            end

            u8[v1] = nil
            u5[v1] = a3

            if u6[a1] == v1 then
                local v2 = u3(false)

                if v2[a1] == a3 then
                    return
                end

                local v3 = table.clone(v2)
                v3[a1] = a3

                u4(v3)
            end
        end,
        discardPageVariantRequestId = function(a1, a2, a3)
            -- Line: 240
            -- upvalues: normalizeScreenSizeForWire (upval), u8 (val)
            -- types: a1: string, a2: string, a3: string
            local v1 = ("%*|%*"):format(a1, (normalizeScreenSizeForWire(a2)))

            if u8[v1] == a3 then
                u8[v1] = nil
            end
        end,
        getPageVariantRequestId = function(a1, a2)
            -- Line: 247
            -- upvalues: u5 (val), normalizeScreenSizeForWire (upval)
            -- types: a1: string, a2: string
            return u5[("%*|%*"):format(a1, (normalizeScreenSizeForWire(a2)))]
        end,
    }
end