-- Script path: game:GetService("CorePackages").Packages._Index["mock-31ab8d40-1.1.0"].mock.predicate
-- Decompile time: 0.43 ms

local symbols = require(script.Parent.symbols)
return function(a1) -- Line: 3; upvalues: symbols (val)
    assert(type(a1) == "function", "Mock Error: Mock.predicate must be given a function")
    return (setmetatable(
        {[symbols.isPredicate] = true, ["predicate"] = a1},
        {
            __tostring = function() -- Line: 10
                return "<Predicate>"
            end,
        }
    ))
end