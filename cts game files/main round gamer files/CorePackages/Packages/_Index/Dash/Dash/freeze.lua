-- Script path: game:GetService("CorePackages").Packages._Index.Dash.Dash.freeze
-- Decompile time: 1.95 ms

local Parent = script.Parent
local Error = require(Parent.Error)
local format = require(Parent.format)
local u11 = Error.new("ReadonlyKey", "Attempted to write to readonly key {key:?} of frozen object {objectName:?}")
local u15 = Error.new("MissingKey", "Attempted to read missing key {key:?} of frozen object {objectName:?}")

return function(a1, a2, a3)
    -- Line: 35
    -- upvalues: u15 (val), u11 (val), format (val)
    -- types: a1: string, a3: boolean?
    local v1 = {}
    local v2 = ("Attempted to call Dash.freeze with argument #2 of type %*, but it should be table "):format((type(a2)))

    assert(type(a2) == "table", v2)

    v2 = {
        __index = function(a1_2, a2_2) -- Line: 44; upvalues: a2 (val), a3 (val), u15 (upval), a1 (val)
            local v1 = a2[a2_2]

            if v1 == nil and a3 then
                u15:throw({key = a2_2, objectName = a1})
            end

            return v1
        end,
        __newindex = function(a1_2, a2) -- Line: 55; upvalues: u11 (upval), a1 (val)
            u11:throw({key = a2, objectName = a1})
        end,
        __len = function() -- Line: 62; upvalues: a2 (val)
            return #a2
        end,
        __tostring = function() -- Line: 65; upvalues: format (upval), a1 (val)
            return format("Frozen({})", a1)
        end,
        __call = function(a1, ...) -- Line: 68; upvalues: a2 (val)
            return a2(...)
        end,
    }
    setmetatable(v1, v2)

    return v1
end