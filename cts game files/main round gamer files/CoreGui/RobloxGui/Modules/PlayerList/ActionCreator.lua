-- Script path: game:GetService("CoreGui").RobloxGui.Modules.PlayerList.ActionCreator
-- Decompile time: 0.81 ms

return function(a1, a2) -- Line: 3
    assert(type(a1) == "string", "A name must be provided to create an Action")
    assert(type(a2) == "function", "A function must be provided to create an Action")

    return (setmetatable(
        {name = a1},
        {
            __call = function(a1_2, ...) -- Line: 10; upvalues: a2 (val), a1 (val)
                local v1 = a2(...)
                assert(type(v1) == "table", "An action must return a table")

                v1.type = a1

                return v1
            end,
        }
    ))
end