-- Script path: game:GetService("CorePackages").Packages._Index["mock-31ab8d40-1.1.0"].mock.setReturnValue
-- Decompile time: 0.43 ms

local symbols = require(script.Parent.symbols)
return function(a1, a2) -- Line: 3; upvalues: symbols (val)
    local v1 = getmetatable(a1)
    v1[symbols.ReturnValue] = {a2}
end