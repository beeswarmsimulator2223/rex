-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceCatalog.AvatarExperienceCatalog.Sdui.Utils.buildHydrationReduxPayload
-- Decompile time: 1.12 ms

local AvatarExperienceCatalog = script:FindFirstAncestor("AvatarExperienceCatalog")
local Parent = AvatarExperienceCatalog.Parent

require(Parent.AvatarExperienceRodux)
require(AvatarExperienceCatalog.Components.ResultsList.WidgetListInfoViewModel)

return function(a1, a2) -- Line: 18; types: a1: table, a2: table
    local type, type_2, v1, v2
    local v3 = {}
    local v4 = nil
    local v5 = nil

    for i, j in a1, v4, v5 do
        type_2 = j.type
        v2 = tostring(j.id)

        if not v3[type_2] then
            v3[type_2] = {}
        end

        v1 = table.clone(j)
        v1.id = v2
        v3[type_2][v2] = v1
    end

    v4 = nil
    v5 = nil

    for k, n in a2, v4, v5 do
        type = n.type
        v2 = tostring(n.id)

        if not v3[type] then
            v3[type] = {}
        end

        if not v3[type][v2] then
            v1 = v3[type]
            v1[v2] = {failedToHydrate = true, id = v2, type = type}
        end
    end

    return v3
end