-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceCatalog.AvatarExperienceCatalog.State.Selectors.selectHydratedLookType
-- Decompile time: 0.76 ms

local Parent = script:FindFirstAncestor("AvatarExperienceCatalog").Parent
require(Parent.AvatarExperienceCommon)

local ItemTypeEnum = require(Parent.AvatarExperienceModel).Enums.ItemTypeEnum
local selectHydratedWidgetData = require(script.Parent.selectHydratedWidgetData)

return function(a1, a2) -- Line: 22; upvalues: selectHydratedWidgetData (val), ItemTypeEnum (val); types: a2: string
    local v1 = selectHydratedWidgetData(a1)
    local v2 = v1 and v1[ItemTypeEnum.Look]
    local v3 = v2 and v2[a2]

    return v3 and v3.lookType or nil
end