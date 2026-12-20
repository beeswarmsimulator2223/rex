-- Script path: game:GetService("CorePackages").Packages._Index.Dash.Dash.joinDeep
-- Decompile time: 1.35 ms

local joinDeep
local Parent = script.Parent
local None = require(Parent.None)

require(Parent.Types)

local forEach = require(Parent.forEach)

function joinDeep(a1, a2)
    -- Line: 21
    -- upvalues: forEach (val), joinDeep (val), None (val)
    -- types: a1: table, a2: table
    local u4 = table.clone(a1)
    forEach(
        a2,
        function(a1_2, a2) -- Line: 24; upvalues: a1 (val), u4 (val), joinDeep (upval), None (upval)
            if typeof(a1[a2]) == "table" and typeof(a1_2) == "table" then
                u4[a2] = (joinDeep(a1[a2], a1_2))
                return
            end

            if a1_2 == None then
                u4[a2] = nil
                return
            end

            u4[a2] = a1_2
        end
    )

    return u4
end

return joinDeep