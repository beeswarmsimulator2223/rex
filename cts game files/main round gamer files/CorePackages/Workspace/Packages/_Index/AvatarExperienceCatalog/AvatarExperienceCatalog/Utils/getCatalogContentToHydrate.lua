-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceCatalog.AvatarExperienceCatalog.Utils.getCatalogContentToHydrate
-- Decompile time: 2.71 ms

local AvatarExperienceCatalog = script:FindFirstAncestor("AvatarExperienceCatalog")
local Parent = AvatarExperienceCatalog.Parent
local ItemTypeEnum = require(Parent.AvatarExperienceModel).Enums.ItemTypeEnum
local FFlagAXMigrateAllTabToSduiDev = (require(Parent.AvatarExperienceFlags)).FFlagAXMigrateAllTabToSduiDev

require(AvatarExperienceCatalog.Components.ResultsList.WidgetListInfoViewModel)

return function(a1, a2, a3)
    -- Line: 38
    -- upvalues: ItemTypeEnum (val), FFlagAXMigrateAllTabToSduiDev (val)
    -- types: a1: table?, a3: number?
    local v1 = {}

    if a1 and #a1 ~= 0 then
        local type, v2, v3, v4, v5
        local v6 = if a3 == nil then #a1 else math.min(a3, #a1)
        local v7 = {}
        local v8, v9 = a1, a2

        for i = 1, v6 do
            v5 = v8[i]
            type = v5.type
            v2 = v7[type]

            if v2 == nil then
                v7[type] = if not v9 then false else if not v9[type] then false else v9[type]
            end

            v3 = if not v2 then nil else v2[v5.id]
            v4 = false

            if type == ItemTypeEnum.Look then
                v4 = not FFlagAXMigrateAllTabToSduiDev
            end

            if v4 or not v3 then
                table.insert(v1, v5)
            end
        end

        return v1
    end

    return v1
end