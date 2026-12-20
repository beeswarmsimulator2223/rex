-- Script path: game:GetService("CorePackages").Packages._Index.RecycledInlineLayout.RecycledInlineLayout.Definitions.defineDecoration
-- Decompile time: 0.57 ms

local RecycledInlineLayout = script:FindFirstAncestor("RecycledInlineLayout")
require(RecycledInlineLayout.Types)

return function(a1) -- Line: 11; types: a1: table
    return table.freeze({type = "DecorationDefinition", name = a1.name, view = a1.view})
end