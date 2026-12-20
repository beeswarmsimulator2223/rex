-- Script path: game:GetService("CorePackages").Packages._Index.Utils.Utils.mapAsyncIterator
-- Decompile time: 3.31 ms

local Parent = script.Parent.Parent
local Boolean = (require(Parent.LuauPolyfill)).Boolean
local Promise = require(Parent.Promise)
local asyncMapValue = nil
local iteratorResult = nil
local v1 = {
    mapAsyncIterator = function(a1, a2, a3)
        -- Line: 25
        -- upvalues: Promise (val), Boolean (val), asyncMapValue (ref), iteratorResult (ref)
        -- types: a1: table, a2: function
        local u8 = nil
        local u9 = nil

        if typeof(a1["return"]) == "function" then
            u8 = a1["return"]

            function u9(a1_2) -- Line: 35; upvalues: Promise (upval), u8 (ref), a1 (val)
                local function rethrow() -- Line: 36; upvalues: Promise (upval), a1_2 (val)
                    return Promise.reject(a1_2)
                end

                return u8(a1):andThen(rethrow, rethrow)
            end
        end

        local function mapResult(a1)
            -- Line: 47
            -- upvalues: Boolean (upval), asyncMapValue (upval), a2 (val), iteratorResult (upval), u9 (ref)
            if Boolean.toJSBoolean(a1.done) then
                return a1
            end

            return ((asyncMapValue(a1.value, a2)):andThen(iteratorResult, u9))
        end

        local u15 = nil

        if a3 then
            function u15(a1) -- Line: 62; upvalues: asyncMapValue (upval), a3 (val), iteratorResult (upval), u9 (ref)
                return (asyncMapValue(a1, a3)):andThen(iteratorResult, u9)
            end
        end

        return {
            next = function(a1_2) -- Line: 70; upvalues: a1 (val), mapResult (val), u15 (ref)
                return (a1:next()):andThen(mapResult, u15)
            end,
            ["return"] = function(a1_2)
                -- Line: 76
                -- upvalues: Boolean (upval), u8 (ref), a1 (val), mapResult (val), u15 (ref), Promise (upval)
                if Boolean.toJSBoolean(u8) then
                    return ((u8(a1)):andThen(mapResult, u15))
                end

                return (Promise.resolve({done = true}))
            end,
            throw = function(a1_2, a2) -- Line: 88; upvalues: a1 (val), mapResult (val), u15 (ref), Promise (upval), u9 (ref)
                if typeof(a1.throw) == "function" then
                    return (a1.throw(a1, a2)):andThen(mapResult, u15)
                end

                return (Promise.reject(a2)):catch(u9)
            end,
        }
    end,
}

function asyncMapValue(a1, a2) -- Line: 108; upvalues: Promise (val); types: a2: function
    return Promise.new(function(a1_2) -- Line: 110; upvalues: a2 (val), a1 (val)
        return a1_2(a2(a1))
    end)
end

function iteratorResult(a1) -- Line: 116
    return {done = false, value = a1}
end

return v1