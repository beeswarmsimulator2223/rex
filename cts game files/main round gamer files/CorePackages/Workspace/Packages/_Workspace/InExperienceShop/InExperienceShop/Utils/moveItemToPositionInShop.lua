-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceShop.InExperienceShop.Utils.moveItemToPositionInShop
-- Decompile time: 1.89 ms

local InExperienceShop = script:FindFirstAncestor("InExperienceShop")
require(InExperienceShop.Types)

return function(a1, a2, a3, a4, a5) -- Line: 14; types: a1: table, a2: number, a3: string, a5: number
    local v1 = a1[a2]

    if v1 == nil then
        return a1
    end

    local v2 = nil

    for i, j in v1.items do
        if j.itemType == a4 and j.id == a3 then
            v2 = i
            break
        end
    end

    if v2 == nil then
        return a1
    end

    local v3 = math.clamp(a5, 1, #v1.items)

    if v2 == v3 then
        return a1
    end

    local v4 = v1.items[v2]
    local v5 = table.clone(v1.items)

    table.remove(v5, v2)
    table.insert(v5, v3, v4)

    local v6 = table.clone(v1)
    v6.items = v5
    local v7 = table.clone(a1)
    v7[a2] = v6

    return v7
end