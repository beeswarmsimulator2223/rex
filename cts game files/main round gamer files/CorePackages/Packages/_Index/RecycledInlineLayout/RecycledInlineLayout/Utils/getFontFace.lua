-- Script path: game:GetService("CorePackages").Packages._Index.RecycledInlineLayout.RecycledInlineLayout.Utils.getFontFace
-- Decompile time: 0.44 ms

local Parent = (script:FindFirstAncestor("RecycledInlineLayout")).Parent
local Foundation = require(Parent.Foundation)

return function(a1) -- Line: 16; upvalues: Foundation (val); types: a1: table?
    return (Foundation.Utility.normalizeFontFace(a1 and a1.Font))
end