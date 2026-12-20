-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.Tile.SplitTile.VerticalTile.VerticalTile
-- Decompile time: 7.58 ms

local Parent = script.Parent.Parent.Parent
local Parent_2 = Parent.Parent
local Parent_3 = Parent_2.Parent
local Core = Parent_3.Core
local Parent_4 = Parent_3.Parent
local Cryo = require(Parent_4.Cryo)
local React = require(Parent_4.React)
local useDebouncedState = (require(Parent_4.ReactUtils)).useDebouncedState
local useStyle = require(Core.Style.useStyle)
local ImageSetComponent = require(Core.ImageSet.ImageSetComponent)
local Images = require(Parent_2.ImageSet.Images)
local TileOverlay = require(Parent.SplitTile.TileOverlay)

require(Parent_2.Style.StyleTypes)

local u41 = UDim.new(0, 8)

local function useIsHoveredState(a1, a2)
    -- Line: 65
    -- upvalues: useDebouncedState (val), React (val)
    -- types: a1: number?, a2: function?
    local u5, v1 = useDebouncedState(false, a1)
    local v2 = {a2, u5}

    React.useLayoutEffect(
        function() -- Line: 68; upvalues: a2 (val), u5 (val)
            if a2 ~= nil then
                a2(u5)
            end
        end,
        v2
    )

    return u5, v1
end

return function(a1)
    -- Line: 77
    -- upvalues: useStyle (val), Cryo (val), u41 (val), useIsHoveredState (val), React (val), TileOverlay (val)
    -- upvalues: ImageSetComponent (val), Images (val)
    -- types: a1: table
    local v1
    local Theme = useStyle().Theme
    local v2 = Cryo.Dictionary.join(
        {
            hasBackground = true,
            hasOutline = true,
            isHoverEnabled = true,
            isOverlayVisible = true,
            isActive = true,
            backgroundColor = {
                Color = Theme.BackgroundUIDefault.Color,
                Transparency = Theme.BackgroundUIDefault.Transparency,
            },
            border = {
                Width = 1,
                BorderColor = {
                    Color = Theme.Divider.Color,
                    Transparency = Theme.Divider.Transparency,
                },
                CornerRadius = u41,
            },
            dropShadow = {
                ImageAssetName = "component_assets/dropshadow_24_6",
                Position = UDim2.new(0.5, 0, 0.5, 2),
                AnchorPoint = Vector2.new(0.5, 0.5),
                Size = UDim2.new(1, 10, 1, 12),
                ImageColor = {
                    Color = Theme.DropShadow.Color,
                    Transparency = Theme.DropShadow.Transparency,
                },
                SliceCenter = Rect.new(18, 18, 18, 18),
            },
        },
        a1
    )
    local hasBackground = v2.hasBackground
    local isHoverEnabled = v2.isHoverEnabled
    local v3, u56 = useIsHoveredState(v2.hoverDelay, v2.onHoverChanged)
    local v4 = React.useCallback(
        function(a1) -- Line: 113; upvalues: u56 (val); types: a1: boolean
            return function() -- Line: 114; upvalues: u56 (upval), a1 (val)
                u56(a1)
            end
        end,
        {}
    )
    local v5 = v3 and isHoverEnabled
    local Color = if not hasBackground then nil else v2.backgroundColor.Color
    local Transparency = if not hasBackground then 1 else v2.backgroundColor.Transparency
    local createElement = React.createElement
    local v6 = {BackgroundTransparency = 1, Size = UDim2.new(1, 0, 1, 0)}
    local v7 = {
        UISizeConstraint = if not v2.minTileSize then
            nil
        else
            React.createElement(
                "UISizeConstraint",
                {MinSize = v2.minTileSize}
            ),
    }
    local createElement_3 = React.createElement
    local v8 = {
        Size = UDim2.new(1, 0, 1, 0),
        BackgroundColor3 = Color,
        BackgroundTransparency = Transparency,
    }
    local MouseEnter = React.Event.MouseEnter
    v8[MouseEnter] = if not isHoverEnabled then nil else v4(true)
    local MouseLeave = React.Event.MouseLeave
    v8[MouseLeave] = if not isHoverEnabled then nil else v4(false)
    v8.ClipsDescendants = false
    v8.ZIndex = 1
    local v9 = {
        UICorner = React.createElement(
            "UICorner",
            {CornerRadius = v2.border.CornerRadius}
        ),
        Panel = React.createElement(
            "Frame",
            {BackgroundTransparency = 1, ZIndex = 2, Size = UDim2.new(1, 0, 1, 0)},
            {
                UIListLayout = React.createElement(
                    "UIListLayout",
                    {
                        FillDirection = Enum.FillDirection.Vertical,
                        SortOrder = Enum.SortOrder.Name,
                    }
                ),
                Content1 = if not v2.renderTopContent then nil else v2.renderTopContent(v5),
                Content2 = if not v2.renderBottomContent then nil else v2.renderBottomContent(v5),
            }
        ),
        FooterRow = if not v2.renderFooterRow then nil else v2.renderFooterRow(v5),
        Overlay = React.createElement(
            TileOverlay,
            {
                zIndex = 3,
                reservedBottomHeight = v2.reservedBottomHeight,
                isVisible = v2.isOverlayVisible,
                isActive = v2.isActive,
                onActivated = v2.onActivated,
            }
        ),
    }
    v7.TileContent = createElement_3("Frame", v8, v9)

    if not v2.hasOutline then
        v1 = nil
    else
        local createElement_8 = React.createElement
        v8 = {
            BackgroundTransparency = 1,
            ZIndex = 4,
            Size = UDim2.new(1, -2 * v2.border.Width, 1, -2 * v2.border.Width),
            AnchorPoint = if not hasBackground then nil else Vector2.new(0.5, 0.5),
        }
        v9 = if not hasBackground then
            UDim2.fromOffset(v2.border.Width, v2.border.Width)
        else
            UDim2.fromScale(0.5, 0.5)
        v8.Position = v9
        v8.SizeConstraint = if hasBackground then nil else Enum.SizeConstraint.RelativeXX
        v1 = createElement_8(
            "Frame",
            v8,
            {
                UIStroke = React.createElement(
                    "UIStroke",
                    {
                        Color = v2.border.BorderColor.Color,
                        Transparency = v2.border.BorderColor.Transparency,
                        Thickness = v2.border.Width,
                    }
                ),
                UICorner = React.createElement(
                    "UICorner",
                    {CornerRadius = v2.border.CornerRadius}
                ),
            }
        )
    end

    v7.BorderFrame = v1
    v7.HoverShadow = if not v5 or not hasBackground then
        nil
    else
        React.createElement(
            ImageSetComponent.Label,
            {
                ZIndex = 0,
                BackgroundTransparency = 1,
                Position = v2.dropShadow.Position,
                AnchorPoint = v2.dropShadow.AnchorPoint,
                Size = v2.dropShadow.Size,
                Image = Images[v2.dropShadow.ImageAssetName],
                ImageColor3 = v2.dropShadow.ImageColor.Color,
                ImageTransparency = v2.dropShadow.ImageColor.Transparency,
                ScaleType = Enum.ScaleType.Slice,
                SliceCenter = v2.dropShadow.SliceCenter,
            }
        )

    return createElement("Frame", v6, v7)
end