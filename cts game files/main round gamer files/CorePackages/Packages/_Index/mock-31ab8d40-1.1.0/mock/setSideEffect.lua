-- Script path: game:GetService("CorePackages").Packages._Index["mock-31ab8d40-1.1.0"].mock.setSideEffect
-- Decompile time: 0.40 ms

local symbols = require(script.Parent.symbols)
return function(a1, a2) -- Line: 3; upvalues: symbols (val)
    local v1 = getmetatable(a1)
    local v2 = nil

    if a2 then
        v2 = {calls = 0, value = a2}
    end

    v1[symbols.SideEffect] = v2
end