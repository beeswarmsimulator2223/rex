-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceCatalog.AvatarExperienceCatalog.Sdui.Utils.collectDedupedHydrationContent
-- Decompile time: 1.43 ms

local AvatarExperienceCatalog = script:FindFirstAncestor("AvatarExperienceCatalog")
require(AvatarExperienceCatalog.Components.ResultsList.WidgetListInfoViewModel)

local u10 = {Asset = true, Bundle = true, Look = true}

return function(a1, a2, a3, a4)
    -- Line: 22
    -- upvalues: u10 (val)
    -- types: a1: table, a2: table, a3: table, a4: number?
    local v1, v2, v3, v4
    local v5 = if not a4 then #a1 else math.min(a4, #a1)
    local v6, v7, v8 = a1, a3, a2

    for i = 1, v5 do
        v3 = v6[i]
        v4 = tostring(v3.type)
        v1 = tostring(v3.id)

        if u10[v4] then
            v2 = v7[v4] or {}

            if not v2[v1] then
                v2[v1] = true
                v7[v4] = v2

                table.insert(v8, v3)
            end
        end
    end
end