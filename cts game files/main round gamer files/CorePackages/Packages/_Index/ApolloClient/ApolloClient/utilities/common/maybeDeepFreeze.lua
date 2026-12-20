-- Script path: game:GetService("CorePackages").Packages._Index.ApolloClient.ApolloClient.utilities.common.maybeDeepFreeze
-- Decompile time: 2.70 ms

local v1 = {}
local Parent = script.Parent.Parent.Parent.Parent
local LuauPolyfill = require(Parent.LuauPolyfill)
local Object = LuauPolyfill.Object
local Set = LuauPolyfill.Set
local Array = LuauPolyfill.Array

require(script.Parent.Parent.globals)

local isNonNullObject = (require(script.Parent.objects)).isNonNullObject

local function deepFreeze(a1) -- Line: 22; upvalues: Set (val), isNonNullObject (val), Object (val), Array (val)
    local u5 = Set.new({a1})
    local v1 = nil
    local v2 = nil

    for i, j in u5, v1, v2 do
        if isNonNullObject(j) then
            if not table.isfrozen(j) then
                Object.freeze(j)
            end

            Array.forEach(
                Object.keys(j),
                function(a1) -- Line: 30; upvalues: isNonNullObject (upval), j (val), u5 (val)
                    if isNonNullObject(j[a1]) then
                        u5:add(j[a1])
                    end
                end
            )
        end
    end

    return a1
end

function v1.maybeDeepFreeze(a1) -- Line: 41; upvalues: deepFreeze (val)
    if _G.__DEV__ then
        deepFreeze(a1)
    end

    return a1
end

return v1