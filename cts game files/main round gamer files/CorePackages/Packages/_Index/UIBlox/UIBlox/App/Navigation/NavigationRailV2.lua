-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.Navigation.NavigationRailV2
-- Decompile time: 8.34 ms

local Parent = script.Parent.Parent
local Parent_2 = Parent.Parent
local Parent_3 = Parent_2.Parent
local Cryo = require(Parent_3.Cryo)
local React = require(Parent_3.React)
local ReactOtter = require(Parent_3.ReactOtter)

require(Parent.Style.StyleTypes)

local useStyle = require(Parent_2.Core.Style.useStyle)
local NavigationRailAlignment = require(Parent.Navigation.Enum.NavigationRailAlignment)
local u28 = {
    visible = true,
    isVisible = true,
    zIndex = 1,
    animated = false,
    animationConfig = {dampingRatio = 1, frequency = 3},
}

return function(a1)
    -- Line: 64
    -- upvalues: Cryo (val), u28 (val), useStyle (val), NavigationRailAlignment (val), React (val), ReactOtter (val)
    -- types: a1: table
    local v1, v2
    assert(#a1.items > 0, "At least one item should be present!")

    local u343 = Cryo.Dictionary.join(u28, a1)
    local v3 = useStyle()
    local Top = if not u343.paddings then
        v3.Tokens.Size.Size_150
    else
        if not u343.paddings.Top then
            v3.Tokens.Size.Size_150
        else
            u343.paddings.Top
    local Bottom = if not u343.paddings then
        v3.Tokens.Size.Size_150
    else
        if not u343.paddings.Bottom then
            v3.Tokens.Size.Size_150
        else
            u343.paddings.Bottom
    local Left = if not u343.paddings then
        v3.Tokens.Size.Size_150
    else
        if not u343.paddings.Left then
            v3.Tokens.Size.Size_150
        else
            u343.paddings.Left
    local Right = if not u343.paddings then
        v3.Tokens.Size.Size_150
    else
        if not u343.paddings.Right then
            v3.Tokens.Size.Size_150
        else
            u343.paddings.Right
    local Top_2 = nil

    if u343.alignment == NavigationRailAlignment.Justified then
        Top_2 = Enum.VerticalAlignment.Top
    elseif u343.alignment ~= NavigationRailAlignment.Centered then
        error("NavigationRail alignment type is incorrect!")
    else
        Top_2 = Enum.VerticalAlignment.Center
    end

    local u88, u89 = React.useState(if not u343.size then 0 else u343.size.X.Offset)
    local useCallback = React.useCallback
    local v4 = {u343.animated}
    local v5 = useCallback(
        function(a1) -- Line: 88; upvalues: u343 (val), u89 (val); types: a1: userdata
            if u343.animated then
                u89(a1.AbsoluteSize.X)
            end
        end,
        v4
    )
    local v6, u107 = ReactOtter.useAnimatedBinding(if not u343.animated then 0 else if u343.isVisible then 0 else -u88)
    local useEffect = React.useEffect
    local v7 = {u343.animated, u343.isVisible, u88, u343.animationConfig}

    useEffect(
        function() -- Line: 95; upvalues: u343 (val), u107 (val), ReactOtter (upval), u88 (val)
            if u343.animated then
                if not u343.isVisible then
                    u107(ReactOtter.spring(-u88, u343.animationConfig))
                else
                    u107(ReactOtter.spring(0, u343.animationConfig))
                end
            end

            return nil
        end,
        v7
    )

    local v8 = {
        UIListLayout = React.createElement(
            "UIListLayout",
            {
                FillDirection = Enum.FillDirection.Vertical,
                HorizontalAlignment = Enum.HorizontalAlignment.Center,
                Padding = u343.spacing,
                SortOrder = Enum.SortOrder.Name,
            }
        ),
    }
    local v9 = {
        UIListLayout = React.createElement(
            "UIListLayout",
            {
                FillDirection = Enum.FillDirection.Vertical,
                HorizontalAlignment = Enum.HorizontalAlignment.Center,
                VerticalAlignment = Enum.VerticalAlignment.Bottom,
                Padding = u343.spacing,
                SortOrder = Enum.SortOrder.Name,
            }
        ),
    }
    v7 = false

    for i, v in ipairs(u343.items) do
        v1 = i == u343.selection

        if not v.isSecondary then
            v2 = tostring(i)
            v8[v2] = (u343.renderItem(v, v1))
        else
            v7 = true
            v2 = tostring(i)
            v9[v2] = (u343.renderItem(v, v1))
        end
    end

    local v10 = v6:map(function(a1) -- Line: 134; types: a1: number
        return UDim2.new(0, math.floor(a1 + 0.5), 0, 0)
    end)

    if u343.leadingComponent then
        v8["0"] = u343.leadingComponent
    end

    if u343.trailingComponent then
        v8[":"] = u343.trailingComponent
    end

    local createElement_3 = React.createElement
    local v11 = {
        BackgroundTransparency = 1,
        ClipsDescendants = u343.clipsDescendants,
        Size = u343.size,
        Position = u343.position,
        Visible = u343.visible,
        ZIndex = u343.zIndex,
        [React.Change.AbsoluteSize] = v5,
    }
    local v12 = {}
    local createElement_4 = React.createElement
    local v13 = {BorderSizePixel = 0, Position = v10, Size = UDim2.fromScale(1, 1)}
    local Color = if not u343.backgroundColor then
        v3.Theme.NavigationBar.Color
    else
        u343.backgroundColor.Color
    v13.BackgroundColor3 = Color
    local Transparency = if not u343.backgroundColor then
        v3.Theme.NavigationBar.Transparency
    else
        u343.backgroundColor.Transparency
    v13.BackgroundTransparency = Transparency
    local v14 = {
        UIPadding = React.createElement(
            "UIPadding",
            {
                PaddingTop = UDim.new(0, Top),
                PaddingBottom = UDim.new(0, Bottom),
                PaddingLeft = UDim.new(0, Left),
                PaddingRight = UDim.new(0, Right),
            }
        ),
    }
    local createElement_6 = React.createElement
    local v15 = {BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1)}
    local v16 = {
        UIListLayout = React.createElement(
            "UIListLayout",
            {
                FillDirection = Enum.FillDirection.Vertical,
                SortOrder = Enum.SortOrder.LayoutOrder,
                HorizontalAlignment = Enum.HorizontalAlignment.Center,
                VerticalAlignment = Top_2,
                Padding = UDim.new(0, v3.Tokens.Size.Size_400),
            }
        ),
    }
    v16.PrimaryItems = React.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            LayoutOrder = 1,
            Size = UDim2.fromScale(1, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
        },
        v8
    )
    v16.CenteredSecondaryItems = if not v7
        or u343.alignment ~= NavigationRailAlignment.Centered then
        nil
    else
        React.createElement(
            "Frame",
            {
                BackgroundTransparency = 1,
                LayoutOrder = 2,
                Size = UDim2.fromScale(1, 0),
                AutomaticSize = Enum.AutomaticSize.Y,
            },
            v9
        )
    v14.MainFrame = createElement_6("Frame", v15, v16)
    v14.JustifiedSecondaryItems = if not v7
        or u343.alignment ~= NavigationRailAlignment.Justified then
        nil
    else
        React.createElement(
            "Frame",
            {BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1)},
            v9
        )
    v12.AnimatedFrame = createElement_4("Frame", v13, v14)

    return createElement_3("Frame", v11, v12)
end