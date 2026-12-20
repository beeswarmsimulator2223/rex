-- Script path: game:GetService("CorePackages").Packages._Index.ApolloClient.ApolloClient.optimism.dep
-- Decompile time: 2.65 ms

local Parent = script.Parent.Parent.Parent
local LuauPolyfill = require(Parent.LuauPolyfill)
local Set = LuauPolyfill.Set
local Array = LuauPolyfill.Array
local v1 = {}

require(script.Parent.anyEntryTypes)
require(script.Parent.initTypes)

local parentEntrySlot = require(script.Parent.context).parentEntrySlot
local helpers = require(script.Parent.helpers)
local hasOwnProperty = helpers.hasOwnProperty
local maybeUnsubscribe = helpers.maybeUnsubscribe
local toArray = helpers.toArray
local u34 = {setDirty = true, dispose = true, forget = true}

require(script.Parent.depTypes)

function v1.dep(a1)
    -- Line: 66
    -- upvalues: parentEntrySlot (val), Set (val), maybeUnsubscribe (val), hasOwnProperty (val), u34 (val), Array (val)
    -- upvalues: toArray (val)
    -- types: a1: table?
    local u1 = {}
    local subscribe = if a1 == nil then a1 else a1.subscribe
    local v1 = {
        __call = function(a1, a2)
            -- Line: 74
            -- upvalues: parentEntrySlot (upval), u1 (val), Set (upval), subscribe (val), maybeUnsubscribe (upval)
            -- types: a2: userdata
            local v1 = parentEntrySlot:getValue()

            if v1 ~= nil then
                local v2 = u1[a2]

                if not v2 then
                    u1[a2] = (Set.new())
                end

                v1:dependOn(v2)

                if type(subscribe) == "function" then
                    maybeUnsubscribe(v2)

                    v2.unsubscribe = subscribe(a2)
                end
            end
        end,
    }
    local v2 = setmetatable(
        {},
        v1
    )

    function v2.dirty(a1, a2, a3)
        -- Line: 101
        -- upvalues: u1 (val), hasOwnProperty (upval), u34 (upval), Array (upval), toArray (upval)
        -- upvalues: maybeUnsubscribe (upval)
        -- types: a2: userdata, a3: string?
        local v1 = u1[a2]

        if v1 then
            local u10 = if not a3 then
                "setDirty"
            else
                if not hasOwnProperty(u34, a3) then "setDirty" else a3
            Array.forEach(
                toArray(v1),
                function(a1) -- Line: 112; upvalues: u10 (val)
                    a1[u10](a1)
                end
            )

            u1[a2] = nil
            maybeUnsubscribe(v1)
        end
    end

    return v2
end

return v1