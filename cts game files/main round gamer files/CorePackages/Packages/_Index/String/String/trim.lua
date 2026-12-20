-- Script path: game:GetService("CorePackages").Packages._Index.String.String.trim
-- Decompile time: 0.38 ms

local trimStart = require(script.Parent.trimStart)
local trimEnd = require(script.Parent.trimEnd)

return function(a1) -- Line: 20; upvalues: trimStart (val), trimEnd (val); types: a1: string
    return trimStart(trimEnd(a1))
end