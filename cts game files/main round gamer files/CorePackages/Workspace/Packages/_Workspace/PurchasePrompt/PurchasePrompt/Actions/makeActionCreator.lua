-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Actions.makeActionCreator
-- Decompile time: 2.36 ms

return function(a1, ...) -- Line: 11
    local u51 = {}
    u51[1] = ...

    assert(type(a1) == "string", "Bad argument #1 to makeActionCreator, expected string")

    for i = 1, (select("#", ...)) do
        assert(typeof((select(i, ...))) == "string", "Bad argument to makeActionCreator, all arguments must be of type string")
    end

    return (setmetatable(
        {name = a1},
        {
            __call = function(a1_2, ...) -- Line: 26; upvalues: a1 (val), u51 (val)
                local v1 = {type = a1}
                assert((select("#", ...)) == #u51, "Incorrect number of arguments provided to action creator " .. a1)

                for i, v in ipairs(u51) do
                    v1[v] = (select(i, ...))
                end

                return v1
            end,
        }
    ))
end