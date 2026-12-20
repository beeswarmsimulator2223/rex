-- Script path: game:GetService("CorePackages").Packages._Index.Dash.Dash.append
-- Decompile time: 1.29 ms

local Parent = script.Parent
local None = require(Parent.None)
local forEachArgs = require(Parent.forEachArgs)
local forEach = require(Parent.forEach)
local insert = table.insert

return function(a1, ...)
    -- Line: 16
    -- upvalues: forEachArgs (val), None (val), forEach (val), insert (val)
    -- types: a1: table
    forEachArgs(
        function(a1_2)
            -- Line: 17
            -- upvalues: None (upval), forEach (upval), a1 (val), insert (upval)
            -- types: a1_2: table?
            if a1_2 ~= None and a1_2 ~= nil then
                forEach(
                    a1_2,
                    function(a1_2) -- Line: 21; upvalues: a1 (upval), insert (upval); types: a1_2: userdata
                        insert(a1, a1_2)
                    end
                )
            end
        end,
        ...
    )
    return a1
end