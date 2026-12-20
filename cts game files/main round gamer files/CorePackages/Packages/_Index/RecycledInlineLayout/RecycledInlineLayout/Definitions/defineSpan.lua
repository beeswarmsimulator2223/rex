-- Script path: game:GetService("CorePackages").Packages._Index.RecycledInlineLayout.RecycledInlineLayout.Definitions.defineSpan
-- Decompile time: 1.35 ms

local RecycledInlineLayout = script:FindFirstAncestor("RecycledInlineLayout")
local PropSpec = require(RecycledInlineLayout.Definitions.PropSpec)

require(RecycledInlineLayout.Types)

local Elements = require(RecycledInlineLayout.Definitions.Elements)

return function(a1) -- Line: 20; upvalues: PropSpec (val), Elements (val); types: a1: table
    local u41 = table.freeze({
        type = "SpanDefinition",
        name = a1.name,
        props = PropSpec.normalize(
            a1.name,
            a1.props or {}
        ),
        inherit = table.freeze(
            table.clone(
                a1.inherit or {}
            )
        ),
        state = table.freeze(
            table.clone(
                a1.state or {}
            )
        ),
        decoration = a1.decoration,
    })
    return function(a1, a2) -- Line: 30; upvalues: Elements (upval), u41 (val); types: a2: table?
        return Elements.createSpanElement(u41, a1, a2)
    end, u41
end