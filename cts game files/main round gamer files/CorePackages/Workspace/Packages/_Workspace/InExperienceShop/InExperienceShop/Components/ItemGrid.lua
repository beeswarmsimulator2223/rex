-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceShop.InExperienceShop.Components.ItemGrid
-- Decompile time: 3.05 ms

local InExperienceShop = script:FindFirstAncestor("InExperienceShop")
local Parent = InExperienceShop.Parent
local React = require(Parent.React)
local View = (require(Parent.Foundation)).View
local ItemRow = require(InExperienceShop.Components.ItemRow)
local buildItemGridRows = (require(InExperienceShop.Components.buildItemGridRows)).buildItemGridRows

require(InExperienceShop.Types)

return function(a1)
    -- Line: 32
    -- upvalues: React (val), buildItemGridRows (val), ItemRow (val), View (val)
    -- types: a1: table
    local itemsPerRow = a1.itemsPerRow
    local v1 = a1.gap or "gap-medium"
    local useMemo = React.useMemo
    local v2 = {a1.items, itemsPerRow, a1.isFeaturedDoubleWidthRobux}
    local u11 = useMemo(
        function() -- Line: 36; upvalues: buildItemGridRows (upval), a1 (val), itemsPerRow (val)
            return buildItemGridRows(a1.items, itemsPerRow, a1.isFeaturedDoubleWidthRobux)
        end,
        v2
    )

    return React.createElement(
        View,
        {
            tag = ("col size-full-0 auto-y %*"):format(v1),
            LayoutOrder = a1.LayoutOrder,
            ref = a1.gridRef,
            onAbsoluteSizeChanged = if a1.onGridLayoutChange == nil then
                nil
            else
                (React.useCallback(
                    function() -- Line: 67; upvalues: a1 (val)
                        if a1.onGridLayoutChange then
                            a1.onGridLayoutChange()
                        end
                    end,
                    {a1.onGridLayoutChange}
                )),
        },
        (React.useMemo(
            function() -- Line: 41; upvalues: u11 (val), React (upval), ItemRow (upval), itemsPerRow (val), a1 (val)
                local v1
                local v2 = {}

                for i, j in u11 do
                    v1 = "Row" .. i
                    v2[v1] = (React.createElement(
                        ItemRow,
                        {
                            items = j,
                            columnCount = itemsPerRow,
                            sectionId = a1.sectionId,
                            rowIndex = i,
                            onItemActivated = a1.onItemActivated,
                            renderTile = a1.renderTile,
                            isFeaturedDoubleWidthRobux = a1.isFeaturedDoubleWidthRobux,
                            LayoutOrder = i,
                        }
                    ))
                end

                return v2
            end,
            {
                u11,
                itemsPerRow,
                a1.sectionId,
                a1.onItemActivated,
                a1.renderTile,
                a1.isFeaturedDoubleWidthRobux,
            }
        ))
    )
end