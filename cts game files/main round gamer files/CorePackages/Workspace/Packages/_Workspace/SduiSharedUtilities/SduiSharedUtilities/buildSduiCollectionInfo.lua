-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedUtilities.SduiSharedUtilities.buildSduiCollectionInfo
-- Decompile time: 9.16 ms

local SduiSharedUtilities = script:FindFirstAncestor("SduiSharedUtilities")
local Parent = SduiSharedUtilities.Parent
local CollectionViews = require(Parent.CollectionViews)
local Display = require(Parent.Display)
local SharedFlags = require(Parent.SharedFlags)
local getPreferredTextSizeLineBudget = require(SduiSharedUtilities.getPreferredTextSizeLineBudget)
local FIntLuaAppSduiCarouselPlaceholderHeaderHeightPx = SharedFlags.FIntLuaAppSduiCarouselPlaceholderHeaderHeightPx
local FFlagSduiPreferredTextSizeLineBudgets = SharedFlags.FFlagSduiPreferredTextSizeLineBudgets

return function(a1, a2, a3)
    -- Line: 30
    -- upvalues: Display (val), CollectionViews (val), FFlagSduiPreferredTextSizeLineBudgets (val), Parent (val)
    -- upvalues: getPreferredTextSizeLineBudget (val), FIntLuaAppSduiCarouselPlaceholderHeaderHeightPx (val)
    -- types: a1: string, a2: Vector2, a3: number?
    local v1 = Display.GetDisplayStore(false)
    local v2 = CollectionViews.getMainCollectionLayoutStore(false)
    local v3 = v1.getViewportSize(false)
    local v4 = v1.getTopBarHeight(false)
    local v5 = v1.getPlatformScale(false)
    local v6 = if not v5 then 1 else if not (v5 > 0) then 1 else v5
    local v7 = v2.getDesignSpaceContainerWidth(false)
    local v8 = v2.getNumItemsForAllCategories(false)
    local v9 = (v3.Y - v4) / v6
    local v10 = v7 / math.max(1, v8[a1] or 1) * a2.Scale + a2.Offset

    if FFlagSduiPreferredTextSizeLineBudgets then
        local v11 = math.max(a3 or 0, 0)

        if v11 > 0 then
            v10 = v10
                + getPreferredTextSizeLineBudget(require(Parent.TextSize).getTextSizeStore(false).getTextSizeOffset(false) or 0, v11)
                    / v6
        end
    end

    local v12 = FIntLuaAppSduiCarouselPlaceholderHeaderHeightPx + 12 + v10 + 16

    return {
        items_per_row = v8,
        rows_above_fold = if not (v12 > 0) then 1 else math.max(1, (math.floor(v9 / v12))) + 1,
    }
end