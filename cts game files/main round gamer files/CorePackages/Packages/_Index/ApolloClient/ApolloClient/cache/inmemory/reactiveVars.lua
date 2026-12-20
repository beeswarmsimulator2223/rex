-- Script path: game:GetService("CorePackages").Packages._Index.ApolloClient.ApolloClient.cache.inmemory.reactiveVars
-- Decompile time: 5.53 ms

local Parent_2 = script.Parent.Parent.Parent
local Parent = Parent_2.Parent
local v1 = {}
local dep = (require(Parent_2.optimism)).dep
local Slot = (require(Parent_2.wry.context)).Slot

require(script.Parent.Parent.core.cache)

local LuauPolyfill = require(Parent.LuauPolyfill)
local Array = LuauPolyfill.Array
local Set = LuauPolyfill.Set
local WeakMap = LuauPolyfill.WeakMap
local broadcast = nil
local u30 = Slot.new()
v1.cacheSlot = u30
local u32 = WeakMap.new()

local function getCacheInfo(a1) -- Line: 57; upvalues: u32 (val), Set (val), dep (val)
    local v1 = u32:get(a1)

    if not v1 then
        u32:set(
            a1,
            {vars = Set.new(), dep = dep()}
        )
    end

    return v1
end

function v1.forgetCache(a1) -- Line: 73; upvalues: getCacheInfo (val)
    (getCacheInfo(a1)).vars:forEach(function(a1_2) -- Line: 74; upvalues: a1 (val)
        return a1_2:forgetCache(a1)
    end)
end

function v1.recallCache(a1) -- Line: 88; upvalues: getCacheInfo (val)
    (getCacheInfo(a1)).vars:forEach(function(a1_2) -- Line: 89; upvalues: a1 (val)
        return a1_2:attachCache(a1)
    end)
end

function v1.makeVar(a1) -- Line: 95; upvalues: Set (val), getCacheInfo (val), broadcast (ref), Array (val), u30 (val)
    local u3 = Set.new()
    local u6 = Set.new()
    local u7 = nil
    local u8 = nil
    local v1 = {
        __call = function(a1_2, ...)
            -- Line: 104
            -- upvalues: a1 (ref), u3 (val), getCacheInfo (upval), u7 (ref), broadcast (upval), Array (upval), u6 (val)
            -- upvalues: u30 (upval), u8 (ref)
            local v1 = select("#", ...)

            if not (v1 >= 1) then
                v1 = u30:getValue()

                if v1 then
                    u8(v1)
                    getCacheInfo(v1).dep(u7)
                end
            else
                v1 = {...}
                local v2 = v1[1]

                if a1 ~= v2 then
                    a1 = v2
                    u3:forEach(function(a1)
                        -- Line: 110
                        -- upvalues: getCacheInfo (upval), u7 (upval), broadcast (upval)
                        (getCacheInfo(a1)).dep:dirty(u7)
                        broadcast(a1)
                    end)

                    local v3 = Array.from(u6)
                    u6:clear()

                    Array.forEach(
                        v3,
                        function(a1_2) -- Line: 122; upvalues: a1 (upval)
                            a1_2(a1)
                        end
                    )
                end
            end

            return a1
        end,
    }
    u7 = setmetatable(
        {},
        v1
    )

    function u7.onNextChange(a1, a2) -- Line: 142; upvalues: u6 (val)
        u6:add(a2)
        return function() -- Line: 144; upvalues: u6 (upval), a2 (val)
            u6:delete(a2)
        end
    end

    function u8(a1) -- Line: 150; upvalues: u3 (val), getCacheInfo (upval), u7 (ref)
        u3:add(a1)
        ;(getCacheInfo(a1)).vars:add(u7)

        return u7
    end

    function u7.attachCache(a1, a2) -- Line: 155; upvalues: u8 (ref)
        return u8(a2)
    end

    function u7.forgetCache(a1, a2) -- Line: 160; upvalues: u3 (val)
        return u3:delete(a2)
    end

    return u7
end

function broadcast(a1) -- Line: 174
    if a1.broadcastWatches ~= nil then
        a1:broadcastWatches()
    end
end

return v1