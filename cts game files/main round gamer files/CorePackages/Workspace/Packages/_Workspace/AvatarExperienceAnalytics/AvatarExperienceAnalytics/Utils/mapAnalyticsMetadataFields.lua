-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceAnalytics.AvatarExperienceAnalytics.Utils.mapAnalyticsMetadataFields
-- Decompile time: 2.70 ms

local Parent = script:FindFirstAncestor("AvatarExperienceAnalytics").Parent
local FFlagAXUnifiedEventStrictPayloads = require(Parent.AvatarExperienceFlags).FFlagAXUnifiedEventStrictPayloads

require(Parent.UnifiedEventEnums)

local u56 = {
    {protoKey = "sort", aliases = {"sortEnumValue"}},
    {protoKey = "filterSalesType", aliases = {"filterSalesTypeEnumValue"}},
    {protoKey = "filterCreators", aliases = {"filterCreatorsType", "filterCreatorsTypeEnumValue"}},
    {protoKey = "filterPrice", aliases = {"filterPriceEnumValue"}},
    {protoKey = "filterUnavailableItems", aliases = {"filterUnavailableItemsEnumValue"}},
}
local u57 = {}
local v1 = nil
local v2 = nil

for i, j in u56, v1, v2 do
    for k, n in j.aliases do
        u57[n] = true
    end
end

return function(a1, a2)
    -- Line: 53
    -- upvalues: FFlagAXUnifiedEventStrictPayloads (val), u57 (val), u56 (val)
    -- types: a1: table?, a2: boolean?
    local v1 = {}

    if a1 == nil then
        return v1
    end

    local v2 = nil
    local v3 = nil
    local v4, v5 = a1, a2

    for i, j in a1, v2, v3 do
        if FFlagAXUnifiedEventStrictPayloads and v5 and u57[i] then
            v1[i] = j
        end

        if not u57[i] then
            v1[i] = j
        end
    end

    v2 = nil
    v3 = nil

    for k, n in u56, v2, v3 do
        if v1[n.protoKey] == nil then
            for m, i5 in n.aliases do
                if v4[i5] ~= nil then
                    v1[n.protoKey] = v4[i5]
                    break
                end
            end
        end
    end

    return v1
end