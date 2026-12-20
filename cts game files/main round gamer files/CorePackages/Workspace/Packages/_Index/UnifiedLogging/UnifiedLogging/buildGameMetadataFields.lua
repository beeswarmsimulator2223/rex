-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.UnifiedLogging.UnifiedLogging.buildGameMetadataFields
-- Decompile time: 1.76 ms

local UnifiedLogging = script:FindFirstAncestor("UnifiedLogging")
local Parent = UnifiedLogging.Parent
local gameEntryUtils = require(UnifiedLogging.gameEntryUtils)
local flaggedMutedError = (require(Parent.Loggers)).flaggedMutedError

return function(a1, a2, a3) -- Line: 8; upvalues: gameEntryUtils (val), flaggedMutedError (val)
    local v1, v2
    local v3 = {}
    local v4 = {}

    for i, j in a1 do
        v1 = a2[j]

        if v1 == nil then
            flaggedMutedError("BuildGameMetadataFields", (("Entry at index %* was nil when building game metadata fields for collection %*"):format(j, a3)))
        else
            v2 = gameEntryUtils.extractFieldsFromGameEntry(v1)
            table.insert(v3, v2.universeId or "")
            table.insert(v4, v2.placeId or "")
        end
    end

    return {universeId_arr = table.concat(v3, ","), placeId_arr = table.concat(v4, ",")}
end