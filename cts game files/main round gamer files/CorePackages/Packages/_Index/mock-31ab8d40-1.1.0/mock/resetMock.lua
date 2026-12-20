-- Script path: game:GetService("CorePackages").Packages._Index["mock-31ab8d40-1.1.0"].mock.resetMock
-- Decompile time: 1.12 ms

local resetMock
local symbols = require(script.Parent.symbols)

function resetMock(a1, a2) -- Line: 3; upvalues: symbols (val), resetMock (val)
    local v1 = getmetatable(a1)
    v1[symbols.Calls] = {}

    for k, v in pairs(v1[symbols.Children]) do
        if not a2[v] then
            a2[v] = true
            resetMock(v, a2)
        end
    end
end

return function(a1) -- Line: 15; upvalues: resetMock (val)
    resetMock(
        a1,
        {}
    )
end