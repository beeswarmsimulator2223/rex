-- Script path: game:GetService("CorePackages").Packages._Index.ApolloClient.ApolloClient.utilities.common.cloneDeep
-- Decompile time: 3.93 ms

local v1 = {}
local Parent_2 = script.Parent.Parent.Parent
local Parent = Parent_2.Parent
local LuauPolyfill = require(Parent.LuauPolyfill)
local Array = LuauPolyfill.Array
local Map = LuauPolyfill.Map
local Object = require(Parent_2.luaUtils.Object)
local instanceof = LuauPolyfill.instanceof
local NULL = (require(script.Parent.Parent.globals.null)).NULL
local cloneDeepHelper = nil

function v1.cloneDeep(a1) -- Line: 36; upvalues: cloneDeepHelper (ref)
    return cloneDeepHelper(a1)
end

local u26 = {
    LuauPolyfill.Error,
    LuauPolyfill.Map,
    LuauPolyfill.WeakMap,
    LuauPolyfill.Set,
}

function cloneDeepHelper(a1, a2)
    -- Line: 48
    -- upvalues: Array (val), Map (val), cloneDeepHelper (ref), NULL (val), u26 (val), instanceof (val), Object (val)
    if Array.isArray(a1) then
        local u12 = a2 or Map.new(nil)

        if u12:has(a1) then
            return (u12:get(a1))
        end

        local u26_2 = Array.slice(a1, 1)
        u12:set(a1, u26_2)

        Array.forEach(
            u26_2,
            function(a1, a2) -- Line: 56; upvalues: u26_2 (val), cloneDeepHelper (upval), u12 (ref)
                u26_2[a2] = (cloneDeepHelper(a1, u12))
            end
        )

        return u26_2
    end

    if typeof(a1) == "table"
        and a1 ~= NULL
        and Array.every(
            u26,
            function(a1_2) -- Line: 63; upvalues: instanceof (upval), a1 (val)
                return not instanceof(a1, a1_2)
            end
        ) then
        local u52 = a2 or Map.new(nil)

        if u52:has(a1) then
            return (u52:get(a1))
        end

        local u68 = Object.create(Object.getPrototypeOf(a1))
        u52:set(a1, u68)

        Array.forEach(
            Object.keys(a1),
            function(a1_2) -- Line: 76; upvalues: u68 (val), cloneDeepHelper (upval), a1 (val), u52 (ref)
                u68[a1_2] = (cloneDeepHelper(a1[a1_2], u52))
            end
        )

        return u68
    end

    return a1
end

return v1