-- Script path: game:GetService("CorePackages").Packages._Index.Rodux.Rodux.makeActionCreator
-- Decompile time: 0.65 ms

return function(a1, a2) -- Line: 4
    assert(type(a1) == "string", "Bad argument #1: Expected a string name for the action creator")
    assert(type(a2) == "function", "Bad argument #2: Expected a function that creates action objects")

    return (setmetatable(
        {name = a1},
        {
            __call = function(a1_2, ...) -- Line: 12; upvalues: a2 (val), a1 (val)
                local v1 = a2(...)
                assert(type(v1) == "table", "Invalid action: An action creator must return a table")

                v1.type = a1

                return v1
            end,
        }
    ))
end