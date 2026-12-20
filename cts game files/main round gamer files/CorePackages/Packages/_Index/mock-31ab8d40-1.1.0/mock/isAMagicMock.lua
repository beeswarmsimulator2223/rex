-- Script path: game:GetService("CorePackages").Packages._Index["mock-31ab8d40-1.1.0"].mock.isAMagicMock
-- Decompile time: 0.47 ms

local symbols = require(script.Parent.symbols)
return function(a1) -- Line: 3; upvalues: symbols (val)
    local v1 = getmetatable(a1)

    if v1 then
        return v1[symbols.isMagicMock] ~= nil
    end

    return false
end