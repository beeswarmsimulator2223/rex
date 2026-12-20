-- Script path: game:GetService("CorePackages").Packages._Index.ApolloClient.ApolloClient.optimism
-- Decompile time: 8.17 ms

local Parent_2 = script.Parent
local Parent = Parent_2.Parent
local LuauPolyfill = require(Parent.LuauPolyfill)
local Array = LuauPolyfill.Array
local Set = LuauPolyfill.Set
local Boolean = LuauPolyfill.Boolean
local Object = LuauPolyfill.Object
local v1 = {}
local Trie = require(Parent_2.wry.trie).Trie
local Cache = require(script.cache).Cache
local Entry = (require(script.entry)).Entry
local parentEntrySlot = require(script.context).parentEntrySlot
local context = require(script.context)
v1.bindContext = context.bindContext
v1.noContext = context.noContext
v1.setTimeout = context.setTimeout
v1.dep = require(script.dep).dep

local function makeDefaultMakeCacheKeyFunction() -- Line: 61; upvalues: Trie (val)
    local u3 = Trie.new(true)
    return function(a1, ...) -- Line: 64; upvalues: u3 (val)
        return u3:lookupArray({...})
    end
end

local u46 = Trie.new(true)

function v1.defaultMakeCacheKey(a1, ...) -- Line: 64; upvalues: u46 (val)
    return u46:lookupArray({...})
end

v1.KeyTrie = Trie

require(script.initTypes)

local u53 = Set.new()

function v1.wrap(a1, a2, a3)
    -- Line: 104
    -- upvalues: Cache (val), Boolean (val), Trie (val), Entry (val), Array (val), u53 (val), parentEntrySlot (val)
    -- upvalues: Object (val)
    -- types: a1: function
    local makeCacheKey, u30
    local u4 = a2

    if u4 == nil then
        u4 = {}
    end

    local u18 = Cache.new(
        Boolean.toJSBoolean(u4.max) and u4.max or 65536,
        function(a1) -- Line: 115
            return a1:dispose()
        end
    )
    local keyArgs = u4.keyArgs

    if not Boolean.toJSBoolean(u4.makeCacheKey) then
        u30 = Trie.new(true)

        function makeCacheKey(a1, ...) -- Line: 64; upvalues: u30 (val)
            return u30:lookupArray({...})
        end
    else
        makeCacheKey = u4.makeCacheKey

        if not makeCacheKey then
            u30 = Trie.new(true)

            function makeCacheKey(a1, ...) -- Line: 64; upvalues: u30 (val)
                return u30:lookupArray({...})
            end
        end
    end

    if a3 ~= nil then
        local u42 = a1

        function a1(...) -- Line: 126; upvalues: u42 (val), a3 (val)
            return u42(a3, ...)
        end
    end

    local v1 = {
        __call = function(a1_2, a2, ...)
            -- Line: 134
            -- upvalues: a3 (val), makeCacheKey (val), keyArgs (val), a1 (ref), u18 (val), Entry (upval), u4 (ref)
            -- upvalues: Array (upval), u53 (upval), parentEntrySlot (upval)
            local u10 = if a3 == nil then {a2, ...} else {...}
            local u18_2 = makeCacheKey(
                nil,
                table.unpack(
                    ((function() -- Line: 147; upvalues: keyArgs (upval), u10 (ref)
                        if keyArgs then
                            return keyArgs(nil, table.unpack(u10))
                        end

                        return u10
                    end)())
                )
            )

            if u18_2 == nil then
                return (a1((table.unpack(u10))))
            end

            local v1 = u18:get(u18_2)

            if v1 == nil then
                v1 = Entry.new(a1)
                u18:set(u18_2, v1)

                v1.subscribe = u4.subscribe

                function v1.forget() -- Line: 167; upvalues: u18 (upval), u18_2 (val)
                    return u18:delete(u18_2)
                end
            end

            local v2 = u10
            local v3 = v1:recompute((Array.slice(v2)))

            u18:set(u18_2, v1)
            u53:add(u18)

            if not parentEntrySlot:hasValue() then
                u53:forEach(function(a1) -- Line: 184
                    return a1:clean()
                end)

                u53:clear()
            end

            return v3
        end,
        __index = function(a1, a2) -- Line: 193; upvalues: u18 (val)
            if a2 == "size" then
                return u18.map.size
            end

            return (rawget(a1, a2))
        end,
        __newindex = function(a1, a2, a3) -- Line: 199
            if a2 == "size" then
                error("attempt to update a read-only table", 2)
            end

            rawset(a1, a2, a3)
        end,
    }
    local v2 = setmetatable(
        {},
        v1
    )

    local function asMethod(a1) -- Line: 213; types: a1: function
        return function(a1_2, ...) -- Line: 214; upvalues: a1 (val)
            return a1(...)
        end
    end

    local function dirtyKey(a1) -- Line: 219; upvalues: u18 (val), Boolean (upval)
        local v1 = u18:get(a1)

        if Boolean.toJSBoolean(v1) then
            v1:setDirty()
        end
    end

    function v2.dirtyKey(a1, ...) -- Line: 214; upvalues: dirtyKey (val)
        return dirtyKey(...)
    end

    local function u67(...) -- Line: 228; upvalues: makeCacheKey (val), u18 (val), Boolean (upval)
        local v1 = u18:get((makeCacheKey(nil, ...)))

        if Boolean.toJSBoolean(v1) then
            v1:setDirty()
        end
    end

    function v2.dirty(a1, ...) -- Line: 214; upvalues: u67 (val)
        return u67(...)
    end

    local function peekKey(a1) -- Line: 232; upvalues: u18 (val), Boolean (upval)
        local v1 = u18:get(a1)

        if Boolean.toJSBoolean(v1) then
            return v1:peek()
        end
    end

    function v2.peekKey(a1, ...) -- Line: 214; upvalues: peekKey (val)
        return peekKey(...)
    end

    local function u71(...) -- Line: 242; upvalues: peekKey (val), makeCacheKey (val)
        return peekKey(makeCacheKey(nil, ...))
    end

    function v2.peek(a1, ...) -- Line: 214; upvalues: u71 (val)
        return u71(...)
    end

    local function forgetKey(a1) -- Line: 246; upvalues: u18 (val)
        return u18:delete(a1)
    end

    function v2.forgetKey(a1, ...) -- Line: 214; upvalues: forgetKey (val)
        return forgetKey(...)
    end

    local function u75(...) -- Line: 252; upvalues: forgetKey (val), makeCacheKey (val)
        return forgetKey(makeCacheKey(nil, ...))
    end

    function v2.forget(a1, ...) -- Line: 214; upvalues: u75 (val)
        return u75(...)
    end

    v2.makeCacheKey = makeCacheKey

    if not Boolean.toJSBoolean(keyArgs) then
        v2.getKey = makeCacheKey
    else
        local function u81(...) -- Line: 260; upvalues: makeCacheKey (val), keyArgs (val)
            return makeCacheKey(nil, table.unpack((keyArgs(...))))
        end

        function v2.getKey(a1, ...) -- Line: 214; upvalues: u81 (val)
            return u81(...)
        end
    end

    return (Object.freeze(v2))
end

return v1