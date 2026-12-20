-- Script path: game:GetService("CorePackages").Packages._Index.ApolloClient.ApolloClient.cache.inmemory["object-canon"]
-- Decompile time: 8.19 ms

local Parent_2 = script.Parent.Parent.Parent
local Parent = Parent_2.Parent
local LuauPolyfill = require(Parent.LuauPolyfill)
local Array = LuauPolyfill.Array
local Set = LuauPolyfill.Set
local WeakMap = LuauPolyfill.WeakMap
local Map = LuauPolyfill.Map
local Object = require(Parent_2.luaUtils.Object)
local HttpService = game:GetService("HttpService")
local v1 = {}
local Trie = (require(Parent_2.wry.trie)).Trie
local utilities = require(script.Parent.Parent.Parent.utilities)
local canUseWeakMap = utilities.canUseWeakMap
local isNonNullObject = utilities.isNonNullObject
local sortedEncode = (require(Parent_2.luaUtils.sortedEncode)).sortedEncode
local resetCanonicalStringify = nil
local u42 = nil
local u43 = nil

local function shallowCopy(a1) -- Line: 47
    return (table.clone(a1))
end

local function isArrayLike(a1) -- Line: 53
    if #a1 == 0 and not next(a1) then
        return true
    end

    if #a1 > 1 then
        return true
    end

    return false
end

local u46 = {}
u46.__index = u46

function u46.new()
    -- Line: 147
    -- upvalues: u46 (val), Set (val), Trie (val), canUseWeakMap (val), WeakMap (val), Map (val)
    local v1 = setmetatable(
        {},
        u46
    )
    v1.known = Set.new()
    v1.pool = Trie.new(canUseWeakMap)
    v1.passes = WeakMap.new()
    v1.keysByJSON = Map.new(nil)
    v1.empty = v1:admit({})

    return v1
end

function u46.isKnown(a1, a2) -- Line: 162; upvalues: isNonNullObject (val)
    return isNonNullObject(a2) and a1.known:has(a2)
end

function u46.pass(a1, a2) -- Line: 166; upvalues: isNonNullObject (val)
    if not isNonNullObject(a2) then
        return a2
    end

    local v1 = table.clone(a2)
    a1.passes:set(v1, a2)

    return v1
end

function u46:admit(a2) -- Line: 177; upvalues: isNonNullObject (val), Object (val), Array (val)
    if isNonNullObject(a2) then
        local v1 = self.passes:get(a2)

        if v1 then
            return v1
        end

        if Object.getPrototypeOf(a2) == nil then
            local v2 = if #a2 ~= 0 then
                not not (#a2 > 1)
            else
                if next(a2) then not not (#a2 > 1) else true

            if v2 then
                if self.known:has(a2) then
                    return a2
                end

                v2 = Array.map(a2, self.admit, self)
                local v3 = self.pool:lookupArray(v2)

                if not v3.array then
                    v3.array = v2
                    self.known:add(v3.array)

                    if _G.__DEV__ then
                        Object.freeze(v2)
                    end
                end

                return v3.array
            end

            if self.known:has(a2) then
                return a2
            end

            v2 = Object.getPrototypeOf(a2)
            local u67 = {v2}
            local v4 = self:sortedKeys(a2)

            table.insert(u67, v4.json)

            local u77 = #u67
            Array.forEach(
                v4.sorted,
                function(a1) -- Line: 226; upvalues: u67 (val), self (val), a2 (val)
                    table.insert(u67, (self:admit(a2[a1])))
                end
            )

            local v5 = self.pool:lookupArray(u67)

            if not v5.object then
                v5.object = Object.create(v2)
                local object = v5.object

                self.known:add(object)

                Array.forEach(
                    v4.sorted,
                    function(a1, a2) -- Line: 244; upvalues: object (val), u67 (val), u77 (val)
                        object[a1] = u67[u77 + a2]
                    end
                )

                if _G.__DEV__ then
                    Object.freeze(object)
                end
            end

            return v5.object
        end
    end

    return a2
end

function u46:sortedKeys(a2)
    -- Line: 267
    -- upvalues: Object (val), Array (val), HttpService (val)
    -- types: self: table, a2: table
    local v1 = Object.keys(a2)
    local v2 = self.pool:lookupArray(v1)

    if not v2.keys then
        Array.sort(v1)

        local v3 = HttpService:JSONEncode(v1)
        v2.keys = self.keysByJSON:get(v3)

        if not v2.keys then
            v2.keys = {sorted = v1, json = v3}
            self.keysByJSON:set(v3, v2.keys)
        end
    end

    return v2.keys
end

v1.ObjectCanon = u46
local assign = Object.assign
local v2 = {
    __call = function(a1, a2)
        -- Line: 301
        -- upvalues: isNonNullObject (val), u42 (ref), resetCanonicalStringify (ref), u43 (ref), sortedEncode (val)
        -- upvalues: HttpService (val)
        if not isNonNullObject(a2) then
            return HttpService:JSONEncode(a2)
        end

        if u42 == nil then
            resetCanonicalStringify()
        end

        local v1 = u42:admit(a2)
        local v2 = u43:get(v1)

        if v2 == nil then
            u43:set(v1, (sortedEncode(v1)))
        end

        return v2
    end,
}
v1.canonicalStringify = assign(
    setmetatable(
        {},
        v2
    ),
    {
        reset = function(a1) -- Line: 323; upvalues: resetCanonicalStringify (ref)
            return resetCanonicalStringify()
        end,
    }
)

function resetCanonicalStringify() -- Line: 330; upvalues: u42 (ref), u46 (val), u43 (ref), WeakMap (val)
    u42 = u46.new()
    u43 = WeakMap.new()
end

return v1