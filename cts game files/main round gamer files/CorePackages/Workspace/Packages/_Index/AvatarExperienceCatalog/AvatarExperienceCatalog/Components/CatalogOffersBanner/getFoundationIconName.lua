-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceCatalog.AvatarExperienceCatalog.Components.CatalogOffersBanner.getFoundationIconName
-- Decompile time: 0.49 ms

local Parent = (script:FindFirstAncestor("AvatarExperienceCatalog")).Parent
local IconName = require(Parent.Foundation).Enums.IconName

return function(a1) -- Line: 8; upvalues: IconName (val); types: a1: string?
    if a1 then
        local v1 = IconName[a1]

        if v1 then
            return v1
        end
    end

    return nil
end