-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AppPageShell.AppPageShell.PageStickyHeader
-- Decompile time: 4.94 ms

local AppPageShell = script:FindFirstAncestor("AppPageShell")
local Parent = AppPageShell.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)

require(AppPageShell.PageTypes)

local View = Foundation.View
local useTokens = Foundation.Hooks.useTokens

return React.memo(function(a1) -- Line: 28; upvalues: useTokens (val), React (val), View (val); types: a1: table
    local topPadding = a1.topPadding
    local backgroundStyle = a1.backgroundStyle
    local slots = a1.slots
    local u5 = a1.chromeHeight or 0
    local v1 = useTokens()
    local u11, u12 = React.useBinding(0)
    local v2 = {u11, u5}
    local v3 = React.useMemo(
        function() -- Line: 40; upvalues: u11 (val), u5 (val)
            return u11:map(function(a1) -- Line: 41; upvalues: u5 (upval); types: a1: number
                return UDim2.new(1, 0, 0, a1 + u5)
            end)
        end,
        v2
    )
    local v4 = {slots}
    local v5 = React.useMemo(
        function() -- Line: 46; upvalues: slots (val)
            if slots ~= nil and next(slots) ~= nil then
                local v1 = {}

                for i, j in slots do
                    v1[("Sticky%*"):format(i)] = j
                end

                return v1
            end

            return nil
        end,
        v4
    )
    local v6 = {u11}
    v2 = React.useMemo(
        function() -- Line: 57; upvalues: u11 (val)
            return u11:map(function(a1) -- Line: 58; types: a1: number
                return UDim2.new(1, 0, 0, a1)
            end)
        end,
        v6
    )
    v4 = React.useCallback(
        function(a1) -- Line: 63; upvalues: u12 (val); types: a1: userdata
            u12(a1.AbsoluteSize.Y)
        end,
        {}
    )

    if v5 == nil then
        return nil
    end

    local createElement = React.createElement
    local v7 = {}
    local createElement_2 = React.createElement
    local v8 = {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Size = UDim2.new(1, 0, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        ClipsDescendants = false,
        [React.Change.AbsoluteSize] = v4,
    }
    local v9 = {}
    local createElement_3 = React.createElement
    local v10 = {
        BorderSizePixel = 0,
        ZIndex = 0,
        AnchorPoint = Vector2.new(0, 1),
        Position = UDim2.new(0, 0, 1, 0),
        Size = v3,
    }
    local Color3 = if not backgroundStyle then
        v1.Color.Surface.Surface_0.Color3
    else
        backgroundStyle.Color3
    v10.BackgroundColor3 = Color3
    v10.BackgroundTransparency = if not backgroundStyle then
        0
    else
        if backgroundStyle.Transparency == nil then 0 else backgroundStyle.Transparency
    v9.Background = createElement_3("Frame", v10)
    v9.Content = React.createElement(
        View,
        {tag = ("col size-full-0 auto-y %*"):format(a1.tag or "")},
        {
            TopSpacer = if not topPadding or not (topPadding > 0) then
                nil
            else
                React.createElement(
                    "Frame",
                    {
                        BackgroundTransparency = 1,
                        BorderSizePixel = 0,
                        LayoutOrder = 1,
                        Size = UDim2.new(1, 0, 0, topPadding),
                    }
                ),
            Body = React.createElement(
                View,
                {tag = "col size-full-0 auto-y", LayoutOrder = 2},
                v5
            ),
        }
    )
    v7.Translation = createElement_2("Frame", v8, v9)

    return createElement(
        View,
        {LayoutOrder = 1, ZIndex = 2, ClipsDescendants = false, Size = v2},
        v7
    )
end)