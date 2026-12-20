-- Script path: game:GetService("CorePackages").Packages._Index.RecycledInlineLayout.RecycledInlineLayout.Layout.measureNaturalWidth
-- Decompile time: 1.14 ms

local RecycledInlineLayout = script:FindFirstAncestor("RecycledInlineLayout")
local Reactive = require(RecycledInlineLayout.Utils.Reactive)

require(RecycledInlineLayout.Types)

local flatten = require(RecycledInlineLayout.Layout.flatten)
local layout = require(RecycledInlineLayout.Layout.layout)
local measureText = require(RecycledInlineLayout.Measure.measureText)

return function(a1, a2)
    -- Line: 12
    -- upvalues: flatten (val), Reactive (val), layout (val), measureText (val)
    -- types: a1: table
    return (math.ceil(
        (layout(
            flatten(a1, Reactive.peek),
            (1 / 0),
            {},
            a2 or {measureText = measureText}
        )).naturalWidth
    ))
end