-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceCommon.AvatarExperienceCommon.Components.FlexLayout.FlexLayout
-- Decompile time: 6.39 ms

local Parent = script:FindFirstAncestor("AvatarExperienceCommon").Parent
local React = require(Parent.React)
local Dash = require(Parent.Dash)
local useDesignTokens = require(Parent.Style).useDesignTokens

return function(a1) -- Line: 23; upvalues: useDesignTokens (val), React (val), Dash (val); types: a1: table
    local margin
    local v1 = useDesignTokens()

    if not a1.flexSlot or not a1.rigidSlot then
        margin = 0
    else
        margin = a1.margin

        if not margin then
            margin = v1.Size.Size_400
        end
    end

    local flexDirection = a1.flexDirection

    if not flexDirection then
        flexDirection = Enum.FillDirection.Horizontal
    end

    local v2 = a1.reverse or false
    local v3, u23 = React.useBinding(Vector2.new(0, 0))
    local v4 = {flexDirection, margin}
    local v5 = React.useCallback(
        function(a1) -- Line: 31; upvalues: flexDirection (val), margin (val); types: a1: userdata
            if flexDirection == Enum.FillDirection.Horizontal then
                return UDim2.new(1, -(a1.X + margin), 1, 0)
            end

            return UDim2.new(1, 0, 1, -(a1.Y + margin))
        end,
        v4
    )
    local v6 = table.clone(a1)
    v6.flexDirection = nil
    v6.reverse = nil
    v6.rigidSlot = nil
    v6.flexSlot = nil
    v6.margin = nil
    v6.padding = nil
    local createElement = React.createElement
    local join = Dash.join
    local v7 = {BackgroundTransparency = 1, BorderSizePixel = 0}
    local v8 = if flexDirection ~= Enum.FillDirection.Horizontal then
        UDim2.fromScale(0, 1)
    else
        UDim2.fromScale(1, 0)
    v7.Size = v8
    v7.AutomaticSize = if flexDirection ~= Enum.FillDirection.Horizontal then
        Enum.AutomaticSize.X
    else
        Enum.AutomaticSize.Y
    local v9 = join(v7, v6)
    v7 = {}
    local createElement_2 = React.createElement
    local v10 = {
        FillDirection = flexDirection,
        SortOrder = Enum.SortOrder.LayoutOrder,
        Padding = UDim.new(0, margin),
    }
    v7.UILayout = createElement_2("UIListLayout", v10)
    v7.Padding = if not a1.padding then
        nil
    else
        React.createElement(
            "UIPadding",
            {
                PaddingTop = UDim.new(0, a1.padding.top or 0),
                PaddingRight = UDim.new(0, a1.padding.right or 0),
                PaddingBottom = UDim.new(0, a1.padding.bottom or 0),
                PaddingLeft = UDim.new(0, a1.padding.left or 0),
            }
        )
    v7.Flex = if not a1.flexSlot then
        nil
    else
        React.createElement(
            "Frame",
            {
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                LayoutOrder = if not v2 then 0 else 1,
                Size = v3:map(v5),
            },
            a1.flexSlot
        )

    if not a1.rigidSlot then
        v8 = nil
    else
        local createElement_5 = React.createElement
        v10 = {LayoutOrder = if not v2 then 1 else 0, BackgroundTransparency = 1, BorderSizePixel = 0}
        local v11 = if flexDirection ~= Enum.FillDirection.Horizontal then
            UDim2.new(1, 0, 0, 0)
        else
            UDim2.new(0, 0, 1, 0)
        v10.Size = v11
        v10.AutomaticSize = Enum.AutomaticSize.XY

        v10[React.Change.AbsoluteSize] = function(a1) -- Line: 90; upvalues: u23 (val)
            u23(a1.AbsoluteSize)
        end

        v8 = createElement_5("Frame", v10, a1.rigidSlot)
    end

    v7.Rigid = v8

    return createElement("Frame", v9, v7)
end