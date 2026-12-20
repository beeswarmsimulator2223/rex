-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarWorkshop.AvatarWorkshop.Utils.pinEquippedItems
-- Decompile time: 1.07 ms

local Parent = (script:FindFirstAncestor("AvatarWorkshop")).Parent
require(Parent.DataHydration.AvatarInventory)

return function(a1, a2) -- Line: 11; types: a1: table, a2: table
    local v1 = table.create(#a2 + #a1)
    local v2 = {}

    for i, j in a2 do
        if not v2[j] then
            v2[j] = true
            table.insert(
                v1,
                {itemType = "Asset", itemId = j}
            )
        end
    end

    local v3 = nil
    local v4 = nil

    for k, n in a1, v3, v4 do
        if n.itemType ~= "Asset" or not v2[n.itemId] then
            table.insert(v1, n)
        end
    end

    return v1
end