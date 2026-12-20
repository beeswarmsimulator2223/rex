-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.Navigation.NavigationBar
-- Decompile time: 7.71 ms

local Parent = script.Parent.Parent
local Parent_2 = Parent.Parent
local Parent_3 = Parent_2.Parent
local Cryo = require(Parent_3.Cryo)
local React = require(Parent_3.React)
local ReactOtter = require(Parent_3.ReactOtter)

require(Parent.Style.StyleTypes)

local useStyle = require(Parent_2.Core.Style.useStyle)
local NavigationBarAlignment = require(Parent.Navigation.Enum.NavigationBarAlignment)
local u28 = {
    visible = true,
    zIndex = 1,
    animated = false,
    maxWidth = 600,
    animationConfig = {dampingRatio = 1, frequency = 3},
}

return function(a1)
    -- Line: 68
    -- upvalues: Cryo (val), u28 (val), useStyle (val), React (val), NavigationBarAlignment (val), ReactOtter (val)
    -- types: a1: table
    local v1, v2
    assert(#a1.items > 0, "At least one item should be present!")

    local u330 = Cryo.Dictionary.join(u28, a1)
    local v3 = useStyle()
    local u343, u29 = React.useState(if not u330.size then 0 else u330.size.Y.Offset)
    local Top = if not u330.paddings then
        v3.Tokens.Size.Size_150
    else
        if not u330.paddings.Top then
            v3.Tokens.Size.Size_150
        else
            u330.paddings.Top
    local Bottom = if not u330.paddings then
        v3.Tokens.Size.Size_150
    else
        if not u330.paddings.Bottom then
            v3.Tokens.Size.Size_150
        else
            u330.paddings.Bottom
    local Left = if not u330.paddings then
        v3.Tokens.Size.Size_150
    else
        if not u330.paddings.Left then
            v3.Tokens.Size.Size_150
        else
            u330.paddings.Left
    local Right = if not u330.paddings then
        v3.Tokens.Size.Size_150
    else
        if not u330.paddings.Right then
            v3.Tokens.Size.Size_150
        else
            u330.paddings.Right
    local Left_2 = nil
    local SpaceAround = nil

    if u330.alignment == NavigationBarAlignment.Left then
        Left_2 = Enum.HorizontalAlignment.Left
    elseif u330.alignment ~= NavigationBarAlignment.EvenlyDistributed then
        error("NavigationBar Alignment type is incorrect!")
    else
        SpaceAround = Enum.UIFlexAlignment.SpaceAround
        Left_2 = Enum.HorizontalAlignment.Center
    end

    local useCallback = React.useCallback
    local v4 = {u330.visibility, u330.animated}
    local v5 = useCallback(
        function(a1) -- Line: 94; upvalues: u330 (val), u29 (val); types: a1: userdata
            if u330.visibility or u330.animated then
                u29(a1.AbsoluteSize.Y)
            end
        end,
        v4
    )
    local v6, u114 = ReactOtter.useAnimatedBinding(0)
    local useEffect = React.useEffect
    local v7 = {
        u330.visibility,
        u330.animated,
        u330.isVisible,
        u343,
        u330.animationConfig,
    }

    useEffect(
        function() -- Line: 100; upvalues: u330 (val), u114 (val), ReactOtter (upval), u343 (val)
            if not u330.visibility and u330.animated then
                if not u330.isVisible then
                    u114(ReactOtter.spring(u343, u330.animationConfig))
                else
                    u114(ReactOtter.spring(0, u330.animationConfig))
                end
            end

            return nil
        end,
        v7
    )

    local v8 = {
        Constraint = if u330.maxWidth == nil then
            nil
        else
            React.createElement(
                "UISizeConstraint",
                {MaxSize = Vector2.new(u330.maxWidth, (1 / 0))}
            ),
        UIPadding = React.createElement(
            "UIPadding",
            {
                PaddingTop = UDim.new(0, Top),
                PaddingBottom = UDim.new(0, Bottom),
                PaddingLeft = UDim.new(0, Left),
                PaddingRight = UDim.new(0, Right),
            }
        ),
        Layout = React.createElement(
            "UIListLayout",
            {
                Padding = u330.spacing,
                SortOrder = Enum.SortOrder.Name,
                FillDirection = Enum.FillDirection.Horizontal,
                HorizontalFlex = SpaceAround,
                VerticalAlignment = Enum.VerticalAlignment.Center,
                HorizontalAlignment = Enum.HorizontalAlignment.Left,
            }
        ),
    }

    for i, v in ipairs(u330.items) do
        v1 = i == u330.selection
        v2 = tostring(i)
        v8[v2] = (u330.renderItem(v, v1))
    end

    local v9 = if not u330.visibility then
        v6:map(function(a1) -- Line: 142; types: a1: number
            return UDim2.new(0, 0, 0, (math.floor(a1 + 0.5)))
        end)
    else
        u330.visibility:map(function(a1) -- Line: 138; upvalues: u343 (val); types: a1: number
            return UDim2.new(0, 0, 0, (math.floor((1 - a1) * u343 + 0.5)))
        end)
    local createElement_4 = React.createElement
    local v10 = {
        BackgroundTransparency = 1,
        ClipsDescendants = u330.clipsDescendants,
        Size = u330.size,
        AutomaticSize = u330.automaticSize,
        Position = u330.position,
        Visible = u330.visible,
        [React.Change.AbsoluteSize] = v5,
    }
    local v11 = {}
    local createElement_5 = React.createElement
    local v12 = {
        BorderSizePixel = 0,
        Selectable = false,
        Active = u330.active,
        Position = v9,
        Size = UDim2.fromScale(1, 1),
        AutomaticSize = u330.automaticSize,
    }
    local Color = if not u330.backgroundColor then
        v3.Theme.NavigationBar.Color
    else
        u330.backgroundColor.Color
    v12.BackgroundColor3 = Color
    local Transparency = if not u330.backgroundColor then
        v3.Theme.NavigationBar.Transparency
    else
        u330.backgroundColor.Transparency
    v12.BackgroundTransparency = Transparency
    v12.Visible = u330.visible
    v12.ZIndex = u330.zIndex
    v11.AnimatedFrame = createElement_5(
        "Frame",
        v12,
        {
            Layout = React.createElement(
                "UIListLayout",
                {
                    FillDirection = Enum.FillDirection.Horizontal,
                    VerticalAlignment = Enum.VerticalAlignment.Top,
                    HorizontalAlignment = Left_2,
                }
            ),
            InnerFrame = React.createElement(
                "Frame",
                {
                    BackgroundTransparency = 1,
                    Size = UDim2.fromScale(1, 1),
                    AutomaticSize = u330.automaticSize,
                },
                v8
            ),
        }
    )

    return createElement_4("Frame", v10, v11)
end