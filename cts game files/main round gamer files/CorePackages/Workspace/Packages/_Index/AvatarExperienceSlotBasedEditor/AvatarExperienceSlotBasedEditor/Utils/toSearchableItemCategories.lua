-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceSlotBasedEditor.AvatarExperienceSlotBasedEditor.Utils.toSearchableItemCategories
-- Decompile time: 0.71 ms

local AvatarExperienceSlotBasedEditor = script:FindFirstAncestor("AvatarExperienceSlotBasedEditor")
local InventorySearchConstants = require(AvatarExperienceSlotBasedEditor.InventorySearchConstants)

require(AvatarExperienceSlotBasedEditor.Enums.InventorySearchItemType)
require(AvatarExperienceSlotBasedEditor.Types)

local SearchableSubtypesByItemType = InventorySearchConstants.SearchableSubtypesByItemType

return function(a1) -- Line: 19; upvalues: SearchableSubtypesByItemType (val); types: a1: table
    local v1, v2
    local v3 = {}

    for i, j in a1 do
        v1 = string.lower(j.itemType)
        v2 = SearchableSubtypesByItemType[v1]

        if v2 and v2[j.itemSubType] then
            table.insert(
                v3,
                {itemType = v1, itemSubType = j.itemSubType}
            )
        end
    end

    return v3
end