-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.Icon.migrateIconName
-- Decompile time: 0.60 ms

local Parent = (script:FindFirstAncestor("Foundation")).Parent
local Migration = require(Parent.BuilderIcons).Migration

return function(a1) -- Line: 7; upvalues: Migration (val); types: a1: string
    return Migration.uiblox[a1]
end