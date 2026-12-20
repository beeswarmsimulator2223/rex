-- Script path: game:GetService("CorePackages").Packages._Index.GraphQL.GraphQL.jsutils.instanceOf
-- Decompile time: 1.33 ms

local isNillish = require(script.Parent.Parent.luaUtils.isNillish).isNillish

local function instanceOf(a1, a2) -- Line: 10; upvalues: isNillish (val)
    if isNillish(a1) then
        return false
    end

    if typeof(a1) == "table" and typeof(a2) == "table" then
        local __index, v1

        if a2.new ~= nil and a1.new == a2.new then
            return true
        end

        local v2 = getmetatable(a1)

        while typeof(v2) == "table" do
            if v2.__index == a2 then
                return true
            end

            v1 = v2
            __index = v2.__index
            v2 = getmetatable(__index)

            if v1 == v2 then
                return false
            end
        end

        return false
    end

    return false
end

return function(a1, a2) -- Line: 41; upvalues: instanceOf (val)
    return instanceOf(a1, a2)
end