-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceCatalog.AvatarExperienceCatalog.Utils.getWidgetItemIdsFromWidgetInfo
-- Decompile time: 1.12 ms

local AvatarExperienceCatalog = script:FindFirstAncestor("AvatarExperienceCatalog")
require(AvatarExperienceCatalog.Components.ResultsList.WidgetListInfoViewModel)

return function(a1, a2) -- Line: 17; types: a2: number
    local v1 = {}

    if a1 and a1.content then
        local v2
        local content = a1.content

        for i = 1, (math.min(#content, a2)) do
            v2 = content[i]

            if v2 ~= nil and v2.id ~= nil then
                table.insert(v1, (tostring(v2.id)))
            end
        end

        return v1
    end

    return v1
end