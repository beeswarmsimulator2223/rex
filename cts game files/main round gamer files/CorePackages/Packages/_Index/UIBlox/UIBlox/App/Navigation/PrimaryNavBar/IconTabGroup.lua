-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.Navigation.PrimaryNavBar.IconTabGroup
-- Decompile time: 3.10 ms

local Parent = script.Parent.Parent.Parent.Parent
local Parent_2 = Parent.Parent
local Cryo = require(Parent_2.Cryo)
local React = require(Parent_2.React)
local Object = (require(Parent_2.LuauPolyfill)).Object
local InteractableList = require(Parent.Core.Control.InteractableList)
local SelectionMode = require(Parent.Core.Control.Enum.SelectionMode)
local useCursor = require(Parent.App.SelectionCursor.useCursor)
local IconTab = require(script.Parent.IconTab)
local HorizontalContainer = require(script.Parent.HorizontalContainer)

require(script.Parent.Types)

local Constants = require(script.Parent.Constants)
local u52 = {selection = {1}, items = {}}
u52.padding = {left = Constants.ICON_TAB_PADDING, right = Constants.ICON_TAB_PADDING}
u52.itemSpacing = UDim.new(0, Constants.ICON_TAB_ITEM_SPACING)
u52.itemPadding = {
    left = Constants.ICON_TAB_ITEM_PADDING_LEFT,
    right = Constants.ICON_TAB_ITEM_PADDING_RIGHT,
}

return function(a1)
    -- Line: 43
    -- upvalues: Object (val), u52 (val), useCursor (val), HorizontalContainer (val), Constants (val), React (val)
    -- upvalues: InteractableList (val), Cryo (val), IconTab (val), SelectionMode (val)
    local u6 = Object.assign(
        {},
        u52,
        a1
    )
    local u13 = useCursor(UDim.new(0.5, 0), 0)

    return HorizontalContainer(
        {
            showRoundedBackground = false,
            size = UDim2.new(0, 0, 0, Constants.ICON_TAB_GROUP_HEIGHT),
            automaticSize = Enum.AutomaticSize.X,
            padding = u6.padding,
        },
        {
            MainTabList = React.createElement(
                InteractableList,
                {
                    size = UDim2.new(0, 0, 1, 0),
                    automaticSize = Enum.AutomaticSize.X,
                    fillDirection = Enum.FillDirection.Horizontal,
                    horizontalAlignment = Enum.HorizontalAlignment.Left,
                    sortOrder = Enum.SortOrder.LayoutOrder,
                    itemList = u6.items,
                    itemSize = UDim2.fromScale(0, 0),
                    renderItem = function(a1, a2, a3)
                        -- Line: 60
                        -- upvalues: Cryo (upval), u6 (val), u13 (val), React (upval), IconTab (upval)
                        -- types: a2: userdata, a3: boolean
                        local v1 = {
                            LayoutOrder = Cryo.List.find(u6.items, a1),
                            AutomaticSize = Enum.AutomaticSize.XY,
                            SelectionImageObject = u13,
                        }
                        return (React.createElement(
                            IconTab,
                            {
                                item = a1,
                                selected = a3,
                                controlState = a2,
                                padding = u6.itemPadding,
                            }
                        )), v1
                    end,
                    onSelectionChanged = function(a1) -- Line: 75; upvalues: u6 (val); types: a1: userdata
                        local v1 = u6.items[a1[1]]

                        if v1 ~= nil and v1.onActivated ~= nil then
                            v1.onActivated()
                        end
                    end,
                    selection = u6.selection,
                    selectionMode = SelectionMode.Single,
                    padding = u6.itemSpacing,
                }
            ),
        }
    )
end