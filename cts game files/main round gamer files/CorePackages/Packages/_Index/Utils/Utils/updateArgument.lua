-- Script path: game:GetService("CorePackages").Packages._Index.Utils.Utils.updateArgument
-- Decompile time: 1.82 ms

local Parent = script.Parent.Parent
local LuauPolyfill = require(Parent.LuauPolyfill)
local Array = LuauPolyfill.Array
local Object = LuauPolyfill.Object
local v1 = {}
local Kind = (require(Parent.GraphQL)).Kind
local astFromType = (require(script.Parent.astFromType)).astFromType

function v1.updateArgument(a1, a2, a3, a4, a5, a6, a7)
    -- Line: 22
    -- upvalues: Kind (val), astFromType (val), Array (val), Object (val)
    -- types: a1: table, a2: table, a3: table, a4: string, a5: string
    local v1 = tostring(a4)
    a1[v1] = {
        kind = Kind.ARGUMENT,
        name = {kind = Kind.NAME, value = a4},
        value = {kind = Kind.VARIABLE, name = {kind = Kind.NAME, value = a5}},
    }
    v1 = tostring(a5)
    a2[v1] = {
        kind = Kind.VARIABLE_DEFINITION,
        variable = {kind = Kind.VARIABLE, name = {kind = Kind.NAME, value = a5}},
        type = astFromType(a6),
    }

    if a7 ~= nil then
        a3[tostring(a5)] = a7
        return
    end

    if Array.indexOf(Object.keys(a3), (tostring(a5))) ~= -1 then
        a3[(tostring(a5))] = nil
    end
end

function v1.createVariableNameGenerator(a1) -- Line: 55; upvalues: Array (val), Object (val); types: a1: table
    local u1 = 0
    return function(a1_2)
        -- Line: 59
        -- upvalues: u1 (ref), Array (upval), Object (upval), a1 (val)
        -- types: a1_2: string
        local v1

        repeat
            v1 = ("_v%s_%s"):format(tostring(u1), a1_2)
            u1 = u1 + 1
        until Array.indexOf(Object.keys(a1), (tostring(v1))) == -1

        return v1
    end
end

return v1