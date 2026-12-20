-- Script path: game:GetService("CorePackages").Packages._Index["mock-31ab8d40-0.1.0"].mock.getCalls
-- Decompile time: 0.59 ms

local symbols = require(script.Parent.symbols)
local Spy = require(script.Parent.Spy)

return function(a1) -- Line: 4; upvalues: Spy (val), symbols (val)
    local v1

    if type(a1) == "function" then
        v1 = Spy.lookup(a1)

        if v1 then
            return v1[symbols.Calls]
        end

        error("Calling getCalls on a non-spy function")
    end

    local Calls = symbols.Calls
    v1 = rawget(a1, Calls)

    if v1 == nil then
        v1 = (getmetatable(a1))[symbols.Calls]
    end

    if v1 == nil then
        error("Calling getCalls on a non-mock")
    end

    return v1
end