-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceCommon.AvatarExperienceCommon.Utils.getBackendLayerNamesForCatalog
-- Decompile time: 1.08 ms

local Parent = (script:FindFirstAncestor("AvatarExperienceCommon")).Parent
local FStringAXBackendDrivenCatalogLayersNames = require(Parent.AvatarExperienceFlags).FStringAXBackendDrivenCatalogLayersNames

return function() -- Line: 6; upvalues: FStringAXBackendDrivenCatalogLayersNames (val)
    local v1 = FStringAXBackendDrivenCatalogLayersNames()

    if v1 and v1 ~= "" then
        local v2
        local v3 = {}

        for i, j in (string.split(v1, ",")) do
            v2 = string.gsub(j, "^%s*(.-)%s*$", "%1")

            if v2 ~= "" and (string.len(v2)) <= 200 then
                table.insert(v3, v2)
            end
        end

        return #v3 > 0 and v3 or nil
    end

    return nil
end