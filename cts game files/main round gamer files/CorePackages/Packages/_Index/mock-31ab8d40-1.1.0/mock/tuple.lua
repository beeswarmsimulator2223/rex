-- Script path: game:GetService("CorePackages").Packages._Index["mock-31ab8d40-1.1.0"].mock.tuple
-- Decompile time: 1.05 ms

local symbols = require(script.Parent.symbols)
return function(...) -- Line: 3; upvalues: symbols (val)
    local u0 = {}
    u0[1] = ...

    assert(#u0 > 1, "Mock Error: tuple only accepts more than 1 value.")

    return (setmetatable(
        {[symbols.isTuple] = true, ["values"] = u0},
        {
            __tostring = function(a1) -- Line: 11; upvalues: u0 (val)
                local v1 = {}

                for i, v in ipairs(u0) do
                    table.insert(v1, (tostring(v)))
                end

                return "<Tuple values=[" .. (table.concat(v1, ", ")) .. "]>"
            end,
        }
    ))
end