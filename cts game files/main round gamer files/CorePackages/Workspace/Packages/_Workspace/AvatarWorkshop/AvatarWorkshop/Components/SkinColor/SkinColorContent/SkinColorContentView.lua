-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarWorkshop.AvatarWorkshop.Components.SkinColor.SkinColorContent.SkinColorContentView
-- Decompile time: 7.89 ms

local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local Parent = AvatarWorkshop.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local ItemSlotsLayoutContext = require(AvatarWorkshop.Components.Layouts.ItemSlotsLayoutContext)
local SkinColorSlider = require(AvatarWorkshop.Components.SkinColor.SkinColorSlider)
local SkinColorSwatch = require(AvatarWorkshop.Components.SkinColor.SkinColorSwatch)
local VirtualizedGrid = require(AvatarWorkshop.Components.VirtualizedGrid.VirtualizedGrid)

require(script.Parent.SkinColorContentTypes)

local View = Foundation.View
local Divider = Foundation.Divider
local useTokens = Foundation.Hooks.useTokens

return function(a1)
    -- Line: 23
    -- upvalues: useTokens (val), React (val), ItemSlotsLayoutContext (val), SkinColorSwatch (val), View (val)
    -- upvalues: Divider (val), SkinColorSlider (val), VirtualizedGrid (val)
    local v1 = useTokens()
    local v2 = React.useContext(ItemSlotsLayoutContext)

    return React.createElement(
        View,
        {tag = "size-full", testId = "SkinColorContentView"},
        {
            SwatchList = React.createElement(
                View,
                {tag = "size-full"},
                {
                    Grid = React.createElement(
                        VirtualizedGrid,
                        {
                            data = a1.swatchItems,
                            fallbackNumColumns = a1.fallbackNumColumns,
                            minItemWidth = a1.minItemWidth,
                            minColumns = a1.minColumns,
                            lastMeasuredGridWidth = a1.lastMeasuredGridWidth,
                            onGridWidthChanged = a1.onGridWidthChanged,
                            rowGap = a1.rowGap,
                            columnGap = a1.columnGap,
                            contentPaddingTop = v1.Padding.XSmall + v2.contentInsetTop,
                            onScroll = v2.onContentScrolled,
                            renderItem = function(a1, a2)
                                -- Line: 27
                                -- upvalues: React (upval), SkinColorSwatch (upval)
                                -- types: a2: number
                                return React.createElement(
                                    SkinColorSwatch,
                                    {
                                        color = a1.color,
                                        isSelected = a1.isSelected,
                                        onActivated = a1.onActivated,
                                    }
                                )
                            end,
                            keyExtractor = function(a1) -- Line: 35
                                return a1.id
                            end,
                            ListFooterSlot = React.createElement(
                                View,
                                {
                                    tag = "col gap-medium size-full-0 auto-y padding-x-xsmall padding-top-medium",
                                },
                                {
                                    Divider = React.createElement(
                                        Divider,
                                        {LayoutOrder = 1}
                                    ),
                                    ColorSlider = React.createElement(
                                        SkinColorSlider,
                                        {
                                            LayoutOrder = 2,
                                            value = a1.sliderValue,
                                            colorSequence = a1.colorSequence,
                                            onValueChanged = a1.onSliderValueChanged,
                                            onDragEnded = a1.onSliderDragEnded,
                                        }
                                    ),
                                }
                            ),
                        }
                    ),
                }
            ),
        }
    )
end