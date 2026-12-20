-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.UnifiedLogging.UnifiedLogging.buildItemMetadataFields
-- Decompile time: 3.93 ms

local Parent = script:FindFirstAncestor("UnifiedLogging").Parent
local DiscoveryEventErrorLogger = require(Parent.DiscoveryUtils).DiscoveryEventErrorLogger
local FFlagUnifiedLoggingCoerceMetadataFieldValues = (require(Parent.SharedFlags)).FFlagUnifiedLoggingCoerceMetadataFieldValues
local u14 = {
    collectionId = true,
    collectionPosition = true,
    contentType = true,
    id = true,
    itemPosition = true,
    itemsPerRow = true,
    rowNumber = true,
    totalNumberOfItems = true,
}

local function shouldIgnoreKey(a1) -- Line: 20; upvalues: u14 (val); types: a1: string
    return u14[a1]
end

return function(a1, a2, a3)
    -- Line: 24
    -- upvalues: u14 (val), FFlagUnifiedLoggingCoerceMetadataFieldValues (val), DiscoveryEventErrorLogger (val)
    -- types: a1: table, a2: table
    local v1, v2, v3, v4, v5
    local v6 = {}
    local v7 = nil
    local v8 = nil
    local v9, v10, v11 = a1, a2, a3

    for i, j in a1, v7, v8 do
        v5 = v10 and v10[j] or nil

        if v5 == nil then
            DiscoveryEventErrorLogger.reportError(
                "buildMetadataFields",
                "Entry was nil when building item metadataFields for collection",
                {entryIndex = j, collectionId = v11}
            )
        else
            v2 = nil
            v3 = nil

            for k, n in v5, v2, v3 do
                if not u14[k] then
                    if v6[k] == nil then
                        v6[k] = {}
                    end

                    v4 = v6[k]

                    if not FFlagUnifiedLoggingCoerceMetadataFieldValues then
                        v4[i] = n
                    else
                        v4[i] = (tostring(n))
                    end
                end
            end
        end
    end

    v7 = nil
    v8 = nil

    for m, i5 in v6, v7, v8 do
        v5 = #v9

        for i6 = 1, v5 do
            if v6[m][i6] == nil then
                v6[m][i6] = ""
            end
        end
    end

    local v12 = {}

    for i7, i8 in v6 do
        v1 = ("%*_arr"):format(i7)
        v12[v1] = (table.concat(i8, ","))
    end

    return v12
end