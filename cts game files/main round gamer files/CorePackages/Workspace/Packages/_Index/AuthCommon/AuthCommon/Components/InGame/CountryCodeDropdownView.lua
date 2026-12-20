-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AuthCommon.AuthCommon.Components.InGame.CountryCodeDropdownView
-- Decompile time: 4.12 ms

local AuthCommon = script:FindFirstAncestor("AuthCommon")
local Parent = AuthCommon.Parent
local UIBlox = require(Parent.UIBlox)
local React = require(Parent.React)
local Colors = (require(Parent.Style)).Colors
local FunctionalCountryCodeSelectorButton = require(AuthCommon.Components.FunctionalCountryCodeSelectorButton)

require(AuthCommon.Common.Types)

local useStyle = require(Parent.UIBlox).Core.Style.useStyle
local GetImageData = (require(Parent.RobloxAppAssets)).GetImageData
local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel
local Graphite = Colors.Graphite

return function(a1)
    -- Line: 28
    -- upvalues: useStyle (val), React (val), FunctionalCountryCodeSelectorButton (val), Graphite (val)
    -- upvalues: ImageSetLabel (val), GetImageData (val)
    -- types: a1: table
    local dropdownVisible = a1.dropdownVisible
    local countryCodeList = a1.countryCodeList
    local onCountryCodeSelected = a1.onCountryCodeSelected
    local position = a1.position
    local maxHeight = a1.maxHeight
    local v1 = useStyle()
    local Color = v1.Theme.UIDefault.Color
    local Transparency = v1.Theme.UIDefault.Transparency
    local v2 = (function(a1)
        -- Line: 38
        -- upvalues: React (upval), FunctionalCountryCodeSelectorButton (upval), onCountryCodeSelected (val)
        -- upvalues: Graphite (upval)
        local v1 = {
            React.createElement(
                "UIListLayout",
                {SortOrder = Enum.SortOrder.LayoutOrder}
            ),
            (React.createElement(
                "UIPadding",
                {PaddingLeft = UDim.new(0, 8)}
            )),
        }
        local v2 = 1

        for i, v in ipairs(a1) do
            table.insert(
                v1,
                (React.createElement(
                    FunctionalCountryCodeSelectorButton,
                    {
                        BoldPrefixEnabled = true,
                        CountryCode = v,
                        Size = UDim2.new(1, 0, 0, 48),
                        LayoutOrder = v2,
                        ListButtonProps = {TextSize = 14, SelectionCallback = onCountryCodeSelected},
                    }
                ))
            )

            v2 = v2 + 1
            table.insert(
                v1,
                (React.createElement(
                    "Frame",
                    {
                        BorderSizePixel = 0,
                        Size = UDim2.new(1, 0, 0, 1),
                        BackgroundColor3 = Graphite,
                        LayoutOrder = v2,
                    }
                ))
            )

            v2 = v2 + 1
        end

        return v1
    end)(countryCodeList)
    local v3 = #countryCodeList

    if not dropdownVisible then
        return nil
    end

    local createElement = React.createElement
    local v4 = {ZIndex = 2, BackgroundTransparency = 1, ImageTransparency = 0}
    local size = a1.size or UDim2.new(1, 0, 0, maxHeight)
    v4.Size = size
    v4.Position = position
    v4.ScaleType = Enum.ScaleType.Slice
    v4.SliceCenter = Rect.new(9, 9, 9, 9)
    v4.Image = GetImageData("LuaApp/buttons/buttonFill")
    v4.ImageColor3 = v1.Theme.BackgroundUIDefault.Color

    return (createElement(
        ImageSetLabel,
        v4,
        {
            Boundary = React.createElement(
                ImageSetLabel,
                {
                    ZIndex = 2,
                    BackgroundTransparency = 1,
                    Size = UDim2.new(1, 0, 1, 0),
                    ScaleType = Enum.ScaleType.Slice,
                    SliceCenter = Rect.new(9, 9, 9, 9),
                    Image = GetImageData("LuaApp/buttons/buttonStroke"),
                    ImageColor3 = Color,
                    ImageTransparency = Transparency,
                }
            ),
            ScrollingFrame = React.createElement(
                "ScrollingFrame",
                {
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    Position = UDim2.new(0, 0, 0, 0),
                    Size = UDim2.new(1, 0, 1, 0),
                    ScrollBarImageColor3 = Graphite,
                    ScrollingDirection = Enum.ScrollingDirection.Y,
                    CanvasSize = UDim2.new(1, 0, 0, v3 * 49),
                },
                {
                    ListHolder = React.createElement(
                        "Frame",
                        {BackgroundTransparency = 1, Size = UDim2.new(1, -8, 1, maxHeight)},
                        v2
                    ),
                }
            ),
        }
    ))
end