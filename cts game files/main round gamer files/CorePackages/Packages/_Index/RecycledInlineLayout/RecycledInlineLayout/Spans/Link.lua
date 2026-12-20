-- Script path: game:GetService("CorePackages").Packages._Index.RecycledInlineLayout.RecycledInlineLayout.Spans.Link
-- Decompile time: 4.30 ms

local RecycledInlineLayout = script:FindFirstAncestor("RecycledInlineLayout")
local Parent = RecycledInlineLayout.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local Toolkit = require(RecycledInlineLayout.Toolkit)
local v1 = Toolkit.defineDecoration({
    name = "LinkDecoration",
    view = React.memo(function(a1) -- Line: 12; upvalues: Foundation (val), React (val), Toolkit (val)
        local createElement, v1, v2, v3
        local setSpanState = a1.setSpanState
        local Hover = Foundation.Hooks.useTokens().Color.State.Hover
        local u12 = React.useRef(0)
        local v4 = {setSpanState}
        local v5 = React.useCallback(
            function() -- Line: 19; upvalues: u12 (val), setSpanState (val)
                u12.current = u12.current + 1
                setSpanState("hovered", true)
            end,
            v4
        )
        local v6 = {setSpanState}
        local v7 = React.useCallback(
            function() -- Line: 23; upvalues: u12 (val), setSpanState (val)
                u12.current = math.max(u12.current - 1, 0)
                setSpanState("hovered", 0 < u12.current)
            end,
            v6
        )
        local current = React.useRef({}).current

        for i = #current + 1, a1.rowCapacity or 1 do
            current[i] = (React.createRef())
        end

        Toolkit.Utils.useTestId(
            a1.testId,
            current,
            a1.rows:map(function(a1) -- Line: 37; types: a1: table?
                if a1 then
                    return #a1
                end

                return 0
            end)
        )

        v6 = a1.spanState.hovered:map(function(a1) -- Line: 42; upvalues: Hover (val)
            if a1 then
                return Hover.Transparency
            end

            return 1
        end)
        local v8 = {}

        for j = 1, a1.rowCapacity or 1 do
            v1 = a1.rows:map(function(a1) -- Line: 47; upvalues: j (val); types: a1: table?
                return a1 and a1[j]
            end)
            v2 = ("Row%*"):format(j)
            createElement = React.createElement
            v3 = {
                ref = current[j],
                Text = "",
                AutoButtonColor = false,
                BorderSizePixel = 0,
                BackgroundColor3 = Hover.Color3,
                BackgroundTransparency = v6,
                Visible = v1:map(function(a1) -- Line: 57
                    return a1 ~= nil
                end),
                Position = v1:map(function(a1) -- Line: 60
                    if a1 then
                        return (UDim2.fromOffset(a1.position.X, a1.position.Y))
                    end

                    return (UDim2.new())
                end),
                Size = v1:map(function(a1) -- Line: 63
                    if a1 then
                        return (UDim2.fromOffset(a1.size.X, a1.size.Y))
                    end

                    return (UDim2.new())
                end),
            }
            v3[React.Event.Activated] = a1.onActivated
            v3[React.Event.MouseEnter] = v5
            v3[React.Event.MouseLeave] = v7
            v8[v2] = (createElement("TextButton", v3))
        end

        return React.createElement(
            "Frame",
            {BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1)},
            v8
        )
    end),
})
local v2, v3 = Toolkit.defineSpan({
    name = "Link",
    props = {
        onActivated = {layout = "none", delivery = "callback"},
        textStyle = {layout = "none", delivery = "binding"},
    },
    inherit = {"textStyle"},
    state = {hovered = false},
    decoration = v1,
})

return {Link = v2, LinkDecoration = v1, definition = v3}