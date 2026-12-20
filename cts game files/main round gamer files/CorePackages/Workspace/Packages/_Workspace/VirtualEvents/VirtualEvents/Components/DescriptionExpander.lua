-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VirtualEvents.VirtualEvents.Components.DescriptionExpander
-- Decompile time: 11.38 ms

local VirtualEvents = script:FindFirstAncestor("VirtualEvents")
local React = require(VirtualEvents.Parent.React)
local Foundation = require(VirtualEvents.Parent.Foundation)
local GetTextSize = require(VirtualEvents.Parent.Style).GetTextSize
local useAnimation = require(VirtualEvents.Hooks.useAnimation)
local Text = Foundation.Text
local useTokens = Foundation.Hooks.useTokens

return function(a1)
    -- Line: 22
    -- upvalues: useTokens (val), React (val), GetTextSize (val), useAnimation (val), Text (val)
    -- types: a1: table
    local v1 = useTokens()
    local BodyLarge = v1.Typography.BodyLarge
    local v2, u9 = React.useState(0)

    local function updateDescriptionHeight(a1, a2)
        -- Line: 27
        -- upvalues: GetTextSize (upval), BodyLarge (val), u9 (val)
        u9(GetTextSize(a2, BodyLarge.FontSize, BodyLarge.Font, Vector2.new(a1, (1 / 0))).Y)
    end

    local useCallback = React.useCallback
    local v3 = {a1.description}
    local u16 = useCallback(
        function(a1_2) -- Line: 32; upvalues: a1 (val), GetTextSize (upval), BodyLarge (val), u9 (val)
            local X = a1_2.AbsoluteSize.X
            local description = a1.description

            u9(GetTextSize(description, BodyLarge.FontSize, BodyLarge.Font, Vector2.new(X, (1 / 0))).Y)
        end,
        v3
    )
    local useEffect = React.useEffect
    local v4 = {a1.description, a1.width}

    useEffect(
        function() -- Line: 36; upvalues: a1 (val), GetTextSize (upval), BodyLarge (val), u9 (val)
            local width = a1.width
            local description = a1.description

            u9(GetTextSize(description, BodyLarge.FontSize, BodyLarge.Font, Vector2.new(width, (1 / 0))).Y)
        end,
        v4
    )

    local v5 = a1.isExpanded and math.min(v2, a1.maxHeight) or math.min(v2, 40)
    v3, v4 = React.useState(v5)

    useAnimation({
        duration = 0.1,
        easingStyle = "quadratic",
        startOffset = v3,
        endOffset = v5,
        setAnimationOffset = v4,
    })

    local v6 = React.createElement(
        "ScrollingFrame",
        {
            ZIndex = 2,
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            ScrollBarThickness = 0,
            Size = UDim2.new(1, 0, 0, v5),
            CanvasSize = UDim2.new(0, 0, 0, v2 + 2),
            AutomaticCanvasSize = Enum.AutomaticSize.Y,
            ScrollingDirection = Enum.ScrollingDirection.Y,
            ScrollingEnabled = a1.maxHeight + 10 < v2,
        },
        {
            Text = React.createElement(
                Text,
                {
                    RichText = true,
                    TextWrapped = true,
                    Size = UDim2.new(1, 0, 0, 0),
                    AutomaticSize = Enum.AutomaticSize.Y,
                    Text = a1.description,
                    TextTruncate = Enum.TextTruncate.None,
                    textStyle = v1.Color.Content.Emphasis,
                    fontStyle = {LineHeight = 1, Font = BodyLarge.Font, FontSize = BodyLarge.FontSize},
                    TextXAlignment = Enum.TextXAlignment.Left,
                }
            ),
        }
    )
    local createElement_3 = React.createElement
    local v7 = {
        ZIndex = 2,
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 0, v5),
        Position = UDim2.fromScale(0, 0),
        Text = "",
        Active = v2 > 50,
        AutoButtonColor = false,
        AutomaticSize = Enum.AutomaticSize.None,
    }

    v7[React.Event.Activated] = function() -- Line: 89; upvalues: a1 (val)
        a1.setIsExpanded(true)
    end

    local v8 = createElement_3(
        "TextButton",
        v7,
        {
            Text = React.createElement(
                Text,
                {
                    BackgroundTransparency = 1,
                    RichText = true,
                    TextWrapped = true,
                    Size = UDim2.new(1, 0, 0, 0),
                    AutomaticSize = Enum.AutomaticSize.Y,
                    Text = a1.description,
                    TextTruncate = Enum.TextTruncate.AtEnd,
                    textStyle = v1.Color.Content.Emphasis,
                    fontStyle = {LineHeight = 1, Font = BodyLarge.Font, FontSize = BodyLarge.FontSize},
                    TextXAlignment = Enum.TextXAlignment.Left,
                }
            ),
        }
    )
    local createElement_5 = React.createElement
    local v9 = {
        LayoutOrder = a1.layoutOrder,
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 0, v3),
    }

    v9[React.Change.AbsoluteSize] = function(a1) -- Line: 115; upvalues: u16 (val)
        u16(a1)
    end

    return createElement_5(
        "Frame",
        v9,
        {Description = if not a1.isExpanded then v8 else v6}
    )
end