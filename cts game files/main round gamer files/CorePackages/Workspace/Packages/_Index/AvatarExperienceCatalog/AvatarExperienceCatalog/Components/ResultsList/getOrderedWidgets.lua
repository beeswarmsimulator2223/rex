-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceCatalog.AvatarExperienceCatalog.Components.ResultsList.getOrderedWidgets
-- Decompile time: 1.45 ms

local AvatarExperienceCatalog = script:FindFirstAncestor("AvatarExperienceCatalog")
require(AvatarExperienceCatalog.Components.ResultsList.WidgetListInfoViewModel)

return function(a1) -- Line: 25; types: a1: table
    local v1, v2
    local v3 = {}

    for i in a1 do
        v1 = tonumber(i)

        if v1 then
            table.insert(v3, v1)
        end
    end

    table.sort(v3)

    local v4 = {}

    for j, k in v3 do
        v2 = a1[tostring(k)]

        if v2.content and #v2.content > 0 then
            table.insert(
                v4,
                {position = k, widget = v2}
            )
        end
    end

    return v4
end