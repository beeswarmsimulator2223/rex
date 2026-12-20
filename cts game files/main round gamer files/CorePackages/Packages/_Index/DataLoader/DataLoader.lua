-- Script path: game:GetService("CorePackages").Packages._Index.DataLoader.DataLoader
-- Decompile time: 17.67 ms

local Parent = script.Parent
local LuauPolyfill = require(Parent.LuauPolyfill)
local Array = LuauPolyfill.Array
local Boolean = LuauPolyfill.Boolean
local Map = LuauPolyfill.Map
local instanceof = LuauPolyfill.instanceof
local setTimeout = LuauPolyfill.setTimeout
local Error = LuauPolyfill.Error
local Error_2 = LuauPolyfill.Error
local Promise = require(Parent.Promise)
local v1 = {}
local getCurrentBatch = nil
local getValidMaxBatchSize = nil
local dispatchBatch = nil
local failedDispatch = nil
local resolveCacheHits = nil
local getValidBatchScheduleFn = nil
local getValidCacheKeyFn = nil
local getValidCacheMap = nil
local getValidName = nil
local isArrayLike = nil
local u26 = {}
u26.__index = u26

function u26.new(a1, a2)
    -- Line: 142
    -- upvalues: u26 (val), Error (val), getValidMaxBatchSize (ref), getValidBatchScheduleFn (ref)
    -- upvalues: getValidCacheKeyFn (ref), getValidCacheMap (ref), getValidName (ref)
    -- types: a1: function, a2: table?
    local v1 = setmetatable(
        {},
        u26
    )

    if typeof(a1) ~= "function" then
        error(Error.new("DataLoader must be constructed with a function which accepts " .. ("Array<key> and returns Promise<Array<value>>, but got: %s."):format((tostring(a1)))))
    end

    v1._batchLoadFn = a1
    v1._maxBatchSize = getValidMaxBatchSize(a2)
    v1._batchScheduleFn = getValidBatchScheduleFn(a2)
    v1._cacheKeyFn = getValidCacheKeyFn(a2)
    v1._cacheMap = getValidCacheMap(a2)
    v1._batch = nil
    v1.name = getValidName(a2)

    return v1
end

function u26:load(a2) -- Line: 162; upvalues: Error (val), getCurrentBatch (ref), Boolean (val), Promise (val)
    if a2 == nil then
        error(Error.new("The loader.load() function must be called with a value, " .. ("but got: %s."):format((tostring(a2)))))
    end

    local u19 = getCurrentBatch(self)
    local _cacheMap = self._cacheMap
    local v1 = self._cacheKeyFn(a2)

    if Boolean.toJSBoolean(_cacheMap) then
        local u32 = _cacheMap:get(v1)

        if Boolean.toJSBoolean(u32) then
            local cacheHits

            if not Boolean.toJSBoolean(u19.cacheHits) then
                u19.cacheHits = {}
                cacheHits = u19.cacheHits
            else
                cacheHits = u19.cacheHits

                if not cacheHits then
                    u19.cacheHits = {}
                    cacheHits = u19.cacheHits
                end
            end

            return Promise.new(function(a1) -- Line: 182; upvalues: cacheHits (val), u32 (val)
                table.insert(
                    cacheHits,
                    function() -- Line: 183; upvalues: a1 (val), u32 (upval)
                        a1(u32)
                    end
                )
            end)
        end
    end

    table.insert(u19.keys, a2)

    local v2 = Promise.new(function(a1, a2) -- Line: 192; upvalues: u19 (val)
        table.insert(
            u19.callbacks,
            {resolve = a1, reject = a2}
        )
    end)

    if Boolean.toJSBoolean(_cacheMap) then
        _cacheMap:set(v1, v2)
    end

    return v2
end

function u26.loadMany(a1, a2) -- Line: 202; upvalues: Boolean (val), isArrayLike (ref), Error (val), Promise (val)
    if not Boolean.toJSBoolean(isArrayLike(a2)) then
        error(Error.new("The loader.loadMany() function must be called with Array<key> " .. ("but got: %s."):format((tostring(a2)))))
    end

    local v1 = {}
    local v2 = 0

    while v2 < #a2 do
        table.insert(
            v1,
            ((a1:load(a2[v2 + 1])):catch(function(a1) -- Line: 219
                return a1
            end))
        )

        v2 = v2 + 1
    end

    return Promise.all(v1)
end

function u26:clear(a2) -- Line: 230; upvalues: Boolean (val)
    local _cacheMap = self._cacheMap

    if Boolean.toJSBoolean(_cacheMap) then
        _cacheMap:delete((self._cacheKeyFn(a2)))
    end

    return self
end

function u26.clearAll(a1) -- Line: 239; upvalues: Boolean (val)
    local _cacheMap = a1._cacheMap

    if Boolean.toJSBoolean(_cacheMap) then
        _cacheMap:clear()
    end

    return a1
end

function u26.prime(a1, a2, a3) -- Line: 247; upvalues: Boolean (val), instanceof (val), Error_2 (val), Promise (val)
    local _cacheMap = a1._cacheMap

    if Boolean.toJSBoolean(_cacheMap) then
        local v1 = a1._cacheKeyFn(a2)

        if _cacheMap:get(v1) == nil then
            local v2

            if not instanceof(a3, Error_2) then
                v2 = Promise.resolve(a3)
            else
                (Promise.reject(a3)):catch(function() -- Line: 260
                end)
            end

            _cacheMap:set(v1, v2)
        end
    end

    return a1
end

local function u33(a1) -- Line: 296; upvalues: setTimeout (val)
    setTimeout(a1)
end

function getCurrentBatch(a1) -- Line: 316; upvalues: Boolean (val), dispatchBatch (ref); types: a1: table
    local _batch = a1._batch

    if _batch ~= nil
        and not Boolean.toJSBoolean(_batch.hasDispatched)
        and #_batch.keys < a1._maxBatchSize then
        return _batch
    end

    local u9 = {hasDispatched = false, keys = {}, callbacks = {}}
    a1._batch = u9

    a1._batchScheduleFn(function() -- Line: 332; upvalues: dispatchBatch (upval), a1 (val), u9 (val)
        dispatchBatch(a1, u9)
    end)

    return u9
end

function dispatchBatch(a1, a2)
    -- Line: 338
    -- upvalues: resolveCacheHits (ref), failedDispatch (ref), Error (val), Boolean (val), isArrayLike (ref)
    -- upvalues: instanceof (val), Error_2 (val)
    -- types: a1: table, a2: table
    local result, v1
    a2.hasDispatched = true

    if #a2.keys == 0 then
        resolveCacheHits(a2)
        return
    end

    local u8 = nil
    _, result, v1 = xpcall(
        function() -- Line: 350; upvalues: u8 (ref), a1 (val), a2 (val)
            u8 = a1._batchLoadFn(a2.keys)
        end,
        function(a1_2) -- Line: 352; upvalues: failedDispatch (upval), a1 (val), a2 (val), Error (upval)
            return (failedDispatch(a1, a2, Error.new("DataLoader must be constructed with a function which accepts " .. "Array<key> and returns Promise<Array<value>>, but the function " .. ("errored synchronously: %s."):format((tostring(a1_2)))))),
                true
        end
    )

    if v1 then
        return result
    end

    if Boolean.toJSBoolean(u8) and typeof(u8.andThen) == "function" then
        (u8:andThen(function(a1)
            -- Line: 384
            -- upvalues: Boolean (upval), isArrayLike (upval), Error (upval), a2 (val), resolveCacheHits (upval)
            -- upvalues: instanceof (upval), Error_2 (upval)
            local v1

            if not Boolean.toJSBoolean(isArrayLike(a1)) then
                error(Error.new("DataLoader must be constructed with a function which accepts " .. "Array<key> and returns Promise<Array<value>>, but the function did " .. ("not return a Promise of an Array: %s."):format((table.concat(a1, ",")))))
            end

            if #a1 ~= #a2.keys then
                error(Error.new("DataLoader must be constructed with a function which accepts " .. "Array<key> and returns Promise<Array<value>>, but the function did " .. "not return a Promise of an Array of the same length as the Array " .. "of keys." .. (("\n\nKeys:\n%s"):format((table.concat(a2.keys, ",")))) .. ("\n\nValues:\n%s"):format((table.concat(a1, ",")))))
            end

            resolveCacheHits(a2)

            local v2 = 0

            while v2 < #a2.callbacks do
                v1 = a1[v2 + 1]

                if not instanceof(v1, Error_2) then
                    a2.callbacks[v2 + 1].resolve(v1)
                else
                    a2.callbacks[v2 + 1].reject(v1)
                end

                v2 = v2 + 1
            end
        end)):catch(function(a1_2) -- Line: 425; upvalues: failedDispatch (upval), a1 (val), a2 (val)
            failedDispatch(a1, a2, a1_2)
        end)
        return nil
    end

    return (failedDispatch(a1, a2, (Error.new("DataLoader must be constructed with a function which accepts " .. "Array<key> and returns Promise<Array<value>>, but the function did " .. (("not return a Promise: %s."):format((tostring(u8))))))))
end

function failedDispatch(a1, a2, a3) -- Line: 433; upvalues: resolveCacheHits (ref); types: a1: table, a2: table
    resolveCacheHits(a2)

    local v1 = 0

    while v1 < #a2.keys do
        a1:clear(a2.keys[v1 + 1])
        a2.callbacks[v1 + 1].reject(a3)

        v1 = v1 + 1
    end
end

function resolveCacheHits(a1) -- Line: 448; upvalues: Boolean (val); types: a1: table
    if Boolean.toJSBoolean(a1.cacheHits) then
        local v1 = 0

        while v1 < #a1.cacheHits do
            a1.cacheHits[v1 + 1]()

            v1 = v1 + 1
        end
    end
end

function getValidMaxBatchSize(a1) -- Line: 463; upvalues: Boolean (val), Error (val); types: a1: table?
    local maxBatchSize

    if not Boolean.toJSBoolean(not Boolean.toJSBoolean(a1) or a1.batch ~= false) then
        return 1
    end

    if (if not Boolean.toJSBoolean(a1) then a1 else a1.maxBatchSize) == nil then
        return (1 / 0)
    end

    if typeof(maxBatchSize) ~= "number" or maxBatchSize < 1 then
        error(Error.new(("maxBatchSize must be a positive number: %s"):format((tostring(maxBatchSize)))))
    end

    return maxBatchSize
end

function getValidBatchScheduleFn(a1)
    -- Line: 481
    -- upvalues: Boolean (val), u33 (val), Error (val)
    -- types: a1: table?
    local batchScheduleFn

    if (if not Boolean.toJSBoolean(a1) then a1 else a1.batchScheduleFn) == nil then
        return u33
    end

    if typeof(batchScheduleFn) ~= "function" then
        error(Error.new(("batchScheduleFn must be a function: %s"):format((tostring(batchScheduleFn)))))
    end

    return batchScheduleFn
end

function getValidCacheKeyFn(a1) -- Line: 495; upvalues: Boolean (val), Error (val); types: a1: table?
    local cacheKeyFn

    if (if not Boolean.toJSBoolean(a1) then a1 else a1.cacheKeyFn) == nil then
        return function(a1) -- Line: 498
            return a1
        end
    end

    if typeof(cacheKeyFn) ~= "function" then
        error(Error.new(("cacheKeyFn must be a function: %s"):format((tostring(cacheKeyFn)))))
    end

    return cacheKeyFn
end

function getValidCacheMap(a1)
    -- Line: 509
    -- upvalues: Boolean (val), Map (val), Array (val), Error (val)
    -- types: a1: table?
    local v1 = not Boolean.toJSBoolean(a1) or a1.cache ~= false

    if not Boolean.toJSBoolean(v1) then
        return nil
    end

    local cacheMap = if not Boolean.toJSBoolean(a1) then a1 else a1.cacheMap

    if cacheMap == nil then
        return Map.new()
    end

    if cacheMap ~= nil then
        local v2 = Array.filter(
            {"get", "set", "delete", "clear"},
            function(a1) -- Line: 520; upvalues: Boolean (upval), cacheMap (val)
                if Boolean.toJSBoolean(cacheMap) then
                    return typeof(cacheMap[(tostring(a1))]) ~= "function"
                end

                return cacheMap
            end
        )

        if #v2 ~= 0 then
            error(Error.new("Custom cacheMap missing methods: " .. tostring((Array.join(v2, ", ")))))
        end
    end

    return cacheMap
end

function getValidName(a1) -- Line: 530; upvalues: Boolean (val); types: a1: table?
    local toJSBoolean = Boolean.toJSBoolean

    if toJSBoolean(if not Boolean.toJSBoolean(a1) then a1 else a1.name) then
        return a1.name
    end

    return nil
end

function isArrayLike(a1) -- Line: 538
    local v1 = false

    if typeof(a1) == "table" then
        v1 = true

        if #a1 ~= 0 then
            v1 = false

            if #a1 > 0 then
                v1 = a1[#a1] ~= nil
            end
        end
    end

    return v1
end

v1.DataLoader = u26

return v1