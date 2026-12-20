-- Script path: game:GetService("CorePackages").Packages._Index.Graphing.Graphing.Components.Point.Point
-- Decompile time: 2.80 ms

local Graphing = script:FindFirstAncestor("Graphing")
local Parent = Graphing.Parent
local React = require(Parent.React)

require(Graphing.Types)

local Positioner = require(Graphing.Components.Positioner)
local StyleUtil = require(Graphing.Util.StyleUtil)

function Point(a1) -- Line: 36; upvalues: StyleUtil (val), React (val), Positioner (val); types: a1: table
    local Size = a1.Size or StyleUtil.POINT_HANDLE_SIZE
    local OutlineThickness = a1.OutlineThickness or StyleUtil.POINT_HANDLE_OUTLINE_THICKNESS
    local Color3 = a1.Color3 or StyleUtil.POINT_HANDLE_COLOR3
    local OutlineColor3 = a1.OutlineColor3 or StyleUtil.POINT_HANDLE_OUTLINE_COLOR3
    local createElement = React.createElement
    local v1 = {Position = a1.Position, ZIndex = a1.ZIndex, ref = a1.positionerRef}
    local v2 = {}
    local createElement_2 = React.createElement
    local v3 = {
        AnchorPoint = Vector2.new(0.5, 0.5),
        Size = UDim2.fromOffset(Size + 2 * OutlineThickness, Size + 2 * OutlineThickness),
    }
    local Image = a1.Image or StyleUtil.POINT_HANDLE_IMAGE
    v3.Image = Image
    v3.ImageColor3 = if OutlineThickness ~= 0 then OutlineColor3 else Color3
    v3.ImageTransparency = a1.Transparency
    v3.BackgroundTransparency = 1
    v3.ZIndex = 1
    v3[React.Tag] = a1.Tag
    v2.Outer = createElement_2("ImageButton", v3, a1.children)
    local v4 = false

    if OutlineThickness > 0 then
        local createElement_3 = React.createElement
        v3 = {
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            Size = UDim2.fromOffset(Size, Size),
            Interactable = false,
            Selectable = false,
        }
        local Image_2 = a1.Image or StyleUtil.POINT_HANDLE_IMAGE
        v3.Image = Image_2
        v3.ImageColor3 = Color3
        v3.ImageTransparency = a1.Transparency
        v3.BackgroundTransparency = 1
        v3.ZIndex = 2
        v3[React.Tag] = a1.Tag
        v4 = createElement_3("ImageButton", v3)
    end

    v2.Inner = v4

    return createElement(Positioner, v1, v2)
end

return Point