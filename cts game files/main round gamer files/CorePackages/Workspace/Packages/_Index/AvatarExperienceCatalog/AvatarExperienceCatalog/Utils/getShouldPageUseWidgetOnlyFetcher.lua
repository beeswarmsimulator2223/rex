-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceCatalog.AvatarExperienceCatalog.Utils.getShouldPageUseWidgetOnlyFetcher
-- Decompile time: 0.64 ms

local Parent = script:FindFirstAncestor("AvatarExperienceCatalog").Parent
require(Parent.AvatarExperienceCommon)

local u17 = require(Parent.AvatarExperienceModel).Enums.CatalogCategories.Recommended:rawValue()

return function(a1, a2, a3) -- Line: 26; upvalues: u17 (val); types: a2: number?, a3: string?
    if not a1 or a3 or a1.Id ~= u17 then
        return false
    end

    if a2 and a2 > 0 then
        return false
    end

    return true
end