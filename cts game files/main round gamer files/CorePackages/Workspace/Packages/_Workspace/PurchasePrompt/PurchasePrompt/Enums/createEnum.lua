-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Enums.createEnum
-- Decompile time: 1.96 ms

local Parent = script.Parent.Parent
local Symbol = require(Parent.Symbols.Symbol)
local strict = require(Parent.strict)

return function(a1, a2) -- Line: 19; upvalues: Symbol (val), strict (val); types: a1: string, a2: table
    local v1, v2
    assert(typeof(a1) == "string", "Bad argument #1, expected string")
    assert(typeof(a2) == "table", "Bad argument #2, expected list of values")

    local u82 = {}
    local v3 = a1

    for i, v in ipairs(a2) do
        assert(v ~= "isMember", "Shadowing 'isMember' function is not allowed")
        assert(typeof(v) == "string", "Only string names are supported for enum types")

        v2 = Symbol.named(v)
        local u76 = ("%s.%s"):format(v3, v)
        v1 = getmetatable(v2)

        function v1.__tostring() -- Line: 31; upvalues: u76 (val)
            return u76
        end

        u82[v] = v2
    end

    function u82.isMember(a1) -- Line: 38; upvalues: u82 (val)
        if typeof(a1) ~= "userdata" then
            return false
        end

        for k, v in pairs(u82) do
            if a1 == v then
                return true
            end
        end

        return false
    end

    local v4 = newproxy(true)
    getmetatable(v4).__index = u82

    return strict(u82, v3)
end