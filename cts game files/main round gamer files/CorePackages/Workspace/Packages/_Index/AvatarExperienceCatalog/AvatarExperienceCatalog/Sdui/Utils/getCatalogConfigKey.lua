-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceCatalog.AvatarExperienceCatalog.Sdui.Utils.getCatalogConfigKey
-- Decompile time: 0.48 ms

local AvatarExperienceCatalog = script:FindFirstAncestor("AvatarExperienceCatalog")
local Parent = AvatarExperienceCatalog.Parent
local Constants = require(AvatarExperienceCatalog.Sdui.Constants)
local normalizeScreenSizeForWire = require(Parent.AvatarExperienceCommon).Utils.normalizeScreenSizeForWire

return function(a1, a2)
    -- Line: 11
    -- upvalues: normalizeScreenSizeForWire (val), Constants (val)
    -- types: a1: string, a2: string
    return (("%*-%*-%*"):format(Constants.CatalogSduiConfigKeyPrefix, a1, (normalizeScreenSizeForWire(a2))))
end