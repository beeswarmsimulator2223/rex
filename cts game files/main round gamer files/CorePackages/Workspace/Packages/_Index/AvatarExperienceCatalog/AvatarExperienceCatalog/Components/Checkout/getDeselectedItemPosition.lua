-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceCatalog.AvatarExperienceCatalog.Components.Checkout.getDeselectedItemPosition
-- Decompile time: 2.37 ms

local Parent = (script:FindFirstAncestor("AvatarExperienceCatalog")).Parent
local UnifiedEventLogConstants = require(Parent.AvatarExperienceAnalytics).UnifiedEventLogConstants

local function numberAttribute(a1, a2)
    -- Line: 16
    -- upvalues: UnifiedEventLogConstants (val)
    -- types: a1: table, a2: string
    local v1 = a1[UnifiedEventLogConstants.ATTRIBUTE_PREFIX .. a2]

    if type(v1) == "number" then
        return v1
    end

    return nil
end

return function(a1, a2, a3) -- Line: 21; upvalues: UnifiedEventLogConstants (val); types: a1: table, a2: string
    local FIELD_ELEMENT_SIZE_HEIGHT, FIELD_ELEMENT_SIZE_WIDTH, FIELD_GRID_POSITION_COLUMN, FIELD_GRID_POSITION_ROW,
        FIELD_SCREEN_SIZE_HEIGHT, FIELD_SCREEN_SIZE_WIDTH, v1, v2
    local ATTRIBUTE_PREFIX = UnifiedEventLogConstants.ATTRIBUTE_PREFIX
    local v3 = ATTRIBUTE_PREFIX .. UnifiedEventLogConstants.FIELD_ITEM_ID
    local v4 = ATTRIBUTE_PREFIX .. UnifiedEventLogConstants.FIELD_ITEM_TYPE

    for i, j in a1 do
        v1 = tostring(j[v3])

        if v1 == tostring(a2) then
            v1 = tostring(j[v4])

            if v1 == tostring(a3) then
                v1 = {}
                FIELD_GRID_POSITION_ROW = UnifiedEventLogConstants.FIELD_GRID_POSITION_ROW
                v2 = j[UnifiedEventLogConstants.ATTRIBUTE_PREFIX .. FIELD_GRID_POSITION_ROW]
                v1.gridPositionRow = if type(v2) ~= "number" then nil else v2
                FIELD_GRID_POSITION_COLUMN = UnifiedEventLogConstants.FIELD_GRID_POSITION_COLUMN
                v2 = j[UnifiedEventLogConstants.ATTRIBUTE_PREFIX .. FIELD_GRID_POSITION_COLUMN]
                v1.gridPositionColumn = if type(v2) ~= "number" then nil else v2
                FIELD_ELEMENT_SIZE_HEIGHT = UnifiedEventLogConstants.FIELD_ELEMENT_SIZE_HEIGHT
                v2 = j[UnifiedEventLogConstants.ATTRIBUTE_PREFIX .. FIELD_ELEMENT_SIZE_HEIGHT]
                v1.elementSizeHeight = if type(v2) ~= "number" then nil else v2
                FIELD_ELEMENT_SIZE_WIDTH = UnifiedEventLogConstants.FIELD_ELEMENT_SIZE_WIDTH
                v2 = j[UnifiedEventLogConstants.ATTRIBUTE_PREFIX .. FIELD_ELEMENT_SIZE_WIDTH]
                v1.elementSizeWidth = if type(v2) ~= "number" then nil else v2
                FIELD_SCREEN_SIZE_HEIGHT = UnifiedEventLogConstants.FIELD_SCREEN_SIZE_HEIGHT
                v2 = j[UnifiedEventLogConstants.ATTRIBUTE_PREFIX .. FIELD_SCREEN_SIZE_HEIGHT]
                v1.screenSizeHeight = if type(v2) ~= "number" then nil else v2
                FIELD_SCREEN_SIZE_WIDTH = UnifiedEventLogConstants.FIELD_SCREEN_SIZE_WIDTH
                v2 = j[UnifiedEventLogConstants.ATTRIBUTE_PREFIX .. FIELD_SCREEN_SIZE_WIDTH]
                v1.screenSizeWidth = if type(v2) ~= "number" then nil else v2

                return v1
            end
        end
    end

    return {}
end