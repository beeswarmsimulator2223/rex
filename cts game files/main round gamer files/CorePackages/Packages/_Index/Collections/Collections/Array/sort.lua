-- Script path: game:GetService("CorePackages").Packages._Index.Collections.Collections.Array.sort
-- Decompile time: 1.27 ms

local Parent = script.Parent.Parent
local Parent_2 = Parent.Parent
local None = require(Parent.Object.None)

require(Parent_2.ES7Types)

local function u11(a1, a2) -- Line: 23
    return (type(a1)) .. tostring(a1) < (type(a2)) .. tostring(a2)
end

return function(a1, a2) -- Line: 27; upvalues: u11 (val), None (val); types: a2: function?
    local v1 = u11

    if a2 ~= nil and a2 ~= None then
        if typeof(a2) ~= "function" then
            error("invalid argument to Array.sort: compareFunction must be a function")
        end

        function v1(a1, a2_2) -- Line: 34; upvalues: a2 (val)
            local v1 = a2(a1, a2_2)

            if typeof(v1) ~= "number" then
                error(("invalid result from compare function, expected number but got %s"):format((typeof(v1))))
            end

            return v1 < 0
        end
    end

    table.sort(a1, v1)

    return a1
end