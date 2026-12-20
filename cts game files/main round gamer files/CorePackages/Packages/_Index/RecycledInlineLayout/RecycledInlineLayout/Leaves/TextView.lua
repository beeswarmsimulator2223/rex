-- Script path: game:GetService("CorePackages").Packages._Index.RecycledInlineLayout.RecycledInlineLayout.Leaves.TextView
-- Decompile time: 3.27 ms

local RecycledInlineLayout = script:FindFirstAncestor("RecycledInlineLayout")
local Parent = RecycledInlineLayout.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local RichText = require(RecycledInlineLayout.Utils.RichText)
local TextBase = require(RecycledInlineLayout.Leaves.TextBase)
local useTestId = require(RecycledInlineLayout.Utils.useTestId)

return React.memo(function(a1)
    -- Line: 15
    -- upvalues: TextBase (val), Foundation (val), useTestId (val), React (val), RichText (val)
    local v1 = TextBase.foundationProps(a1, Foundation.Hooks.useTokens())
    v1.Size = UDim2.fromScale(1, 1)
    local v2 = TextBase.useLineHeight(a1.fontStyle)
    v1.ref = v2

    useTestId(
        a1.testId,
        {v2}
    )

    local v3 = React.joinBindings({text = a1.Text, tags = a1.EngineTags, markup = a1.Markup})
    v1.Text = v3:map(function(a1) -- Line: 23; upvalues: RichText (upval)
        if a1.markup ~= nil then
            return a1.markup
        end

        return RichText.format(a1.text or "", a1.tags)
    end)
    v1.RichText = v3:map(function(a1) -- Line: 29; upvalues: RichText (upval)
        local v1 = true

        if a1.markup == nil then
            v1 = RichText.hasTags(a1.tags)
        end

        return v1
    end)
    local strokeStyle = a1.strokeStyle
    v1.children = {
        Stroke = React.createElement(
            "UIStroke",
            {
                Enabled = strokeStyle:map(function(a1) -- Line: 35
                    return a1 ~= nil
                end),
                Color = strokeStyle:map(function(a1) -- Line: 38
                    if a1 and a1.Color3 then
                        return a1.Color3
                    end

                    return (Color3.new(0, 0, 0))
                end),
                Transparency = strokeStyle:map(function(a1) -- Line: 41
                    if a1 and a1.Transparency then
                        return a1.Transparency
                    end

                    return 0
                end),
                Thickness = a1.strokeThickness:map(function(a1) -- Line: 44; types: a1: number?
                    return a1 or 1
                end),
            }
        ),
    }

    return React.createElement(Foundation.Text, v1)
end)