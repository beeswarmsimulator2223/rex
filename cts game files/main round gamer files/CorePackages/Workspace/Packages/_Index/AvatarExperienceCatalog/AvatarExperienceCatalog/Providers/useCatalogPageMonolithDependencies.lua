-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceCatalog.AvatarExperienceCatalog.Providers.useCatalogPageMonolithDependencies
-- Decompile time: 0.69 ms

local Parent = (script:FindFirstAncestor("AvatarExperienceCatalog")).Parent
local React = require(Parent.React)
local CatalogPageMonolithDependenciesContext = require(script.Parent.CatalogPageMonolithDependenciesContext)

return function() -- Line: 8; upvalues: React (val), CatalogPageMonolithDependenciesContext (val)
    local v1 = React.useContext(CatalogPageMonolithDependenciesContext)
    assert(v1, "useCatalogPageMonolithDependencies must be used within a CatalogPageMonolithDependenciesContext.Provider")

    return v1
end