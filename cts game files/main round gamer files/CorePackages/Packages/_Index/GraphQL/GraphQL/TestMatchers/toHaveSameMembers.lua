-- Script path: game:GetService("CorePackages").Packages._Index.GraphQL.GraphQL.TestMatchers.toHaveSameMembers
-- Decompile time: 1.13 ms

local Parent = script.Parent.Parent.Parent
local inspect = require(Parent.LuauPolyfill).util.inspect
local arrayContains = require(script.Parent.Parent.luaUtils.arrayContains)

return function(a1, a2, a3) -- Line: 20; upvalues: arrayContains (val), inspect (val)
    if not (#a1 == #a2) then
        return {
            pass = false,
            message = ("Received array length %s / expected length %s"):format(tostring(#a1), (tostring(#a2))),
        }
    end

    for i, v in ipairs(a2) do
        if not arrayContains(a1, v, a3) then
            return {
                pass = false,
                message = ("Expected item %s to be in Array %s"):format(inspect(v), (inspect(a1))),
            }
        end
    end

    return {pass = true, message = ""}
end