-- Script path: game:GetService("CorePackages").Packages._Index.Collections.Collections.Array.includes
-- Decompile time: 0.61 ms

local Parent_3 = script.Parent.Parent.Parent
require(Parent_3.ES7Types)

local indexOf = require(script.Parent.indexOf)

return function(a1, a2, a3) -- Line: 22; upvalues: indexOf (val); types: a3: number?
    return indexOf(a1, a2, a3) ~= -1
end