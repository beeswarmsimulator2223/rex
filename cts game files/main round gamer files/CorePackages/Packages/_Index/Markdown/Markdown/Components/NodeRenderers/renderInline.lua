-- Script path: game:GetService("CorePackages").Packages._Index.Markdown.Markdown.Components.NodeRenderers.renderInline
-- Decompile time: 1.86 ms

local Markdown = script:FindFirstAncestor("Markdown")
local Parent = Markdown.Parent

require(Markdown.Types)

local React = require(Parent.React)
local Dash = require(Parent.Dash)
local InlineLayout_2 = require(Parent.InlineLayout)
local Flags = require(Parent.MarkdownCore).Flags
local InlineLayout = InlineLayout_2.Components.InlineLayout
local mergeContexts = require(Markdown.Utils.mergeContexts)
local isInlineElement = InlineLayout_2.Utils.isInlineElement

return function(a1, a2, a3)
    -- Line: 14
    -- upvalues: React (val), Flags (val), Dash (val), mergeContexts (val), InlineLayout (val), isInlineElement (val)
    local recycledInlineLayout = a2.recycledInlineLayout

    if recycledInlineLayout then
        return React.createElement(
            recycledInlineLayout.InlineLayout,
            {
                mergeText = true,
                HorizontalAlignment = if not Flags.FFlagMarkdownTables then nil else a3,
                VerticalPadding = UDim.new(0, 0),
                elements = Dash.filter(
                    a2.processChildren(
                        a1,
                        mergeContexts(
                            a2,
                            {isInline = true}
                        )
                    ),
                    recycledInlineLayout.isElement
                ),
            }
        )
    end

    return React.createElement(
        InlineLayout,
        {
            HorizontalAlignment = if not Flags.FFlagMarkdownTables then nil else a3,
            VerticalPadding = UDim.new(0, 0),
            Elements = Dash.filter(
                a2.processChildren(
                    a1,
                    mergeContexts(
                        a2,
                        {isInline = true}
                    )
                ),
                isInlineElement
            ),
        }
    )
end