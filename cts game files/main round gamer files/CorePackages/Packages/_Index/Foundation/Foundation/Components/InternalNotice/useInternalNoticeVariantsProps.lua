-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.InternalNotice.useInternalNoticeVariantsProps
-- Decompile time: 1.28 ms

local Foundation = script:FindFirstAncestor("Foundation")
require(Foundation.Enums.IconSize)
require(Foundation.Enums.InputSize)
require(Foundation.Components.Types)

local composeStyleVariant = require(Foundation.Utility.composeStyleVariant)
local v1 = {tag = "text-align-x-left"}
local u22 = {
    container = {tag = "col size-full-0 auto-y"},
    content = {tag = "row align-y-top size-full-0 auto-y"},
    leading = {tag = "row align-y-top fill auto-y"},
    stack = {tag = "col fill auto-y"},
    message = v1,
    link = v1,
}
local v2 = {tag = "size-full-0 auto-y"}
local u28 = {
    [false] = {message = {tag = "fill auto-y"}, link = {tag = "auto-xy"}, linkContainer = {tag = "auto-xy"}},
}
u28[true] = {message = v2, link = {tag = v2.tag, padding = {}}, linkContainer = v2}

return function(a1, a2, a3)
    -- Line: 86
    -- upvalues: composeStyleVariant (val), u22 (val), u28 (val)
    -- types: a1: table, a2: boolean, a3: boolean
    local v1 = {tag = if not a3 then "text-wrap" else "text-truncate-end"}
    local v2 = {tag = a1.leading.gap}
    local v3 = {tag = a1.stack.gap}

    return (composeStyleVariant(
        u22,
        a1,
        if not a2 then
            {content = {tag = a1.content.gap}, leading = v2, stack = v3}
        else
            {content = v2, stack = v3},
        u28[a2],
        {message = v1, link = v1}
    ))
end