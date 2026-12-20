-- Script path: game:GetService("CorePackages").Packages._Index.Utils.Utils.withCancel
-- Decompile time: 2.77 ms

local Boolean = (require((nil).LuauPolyfill)).Boolean
local Promise = require((nil).Promise)
local v1 = {}
local expect = require((nil).Dev.JestGlobals).expect
local memoize2 = (require(script.Parent["memoize.js"])).memoize2

local function defaultAsyncIteratorReturn(a1) -- Line: 14; upvalues: Promise (val)
    return (Promise.resolve()):andThen(function() -- Line: 15; upvalues: a1 (val)
        return {done = true, value = a1}
    end)
end

local u25 = memoize2(function(a1, a2) -- Line: 19; types: a1: userdata, a2: userdata
    return function(...) -- Line: 20; upvalues: a2 (val), a1 (val)
        local v1 = {...}
        return Reflect:apply(a2, a1, v1)
    end
end)

local function getAsyncIteratorWithCancel(a1, a2)
    -- Line: 29
    -- upvalues: Boolean (val), defaultAsyncIteratorReturn (val), Promise (val), u25 (val)
    -- types: a1: userdata, a2: function
    return Proxy.new(
        a1,
        {
            has = function(a1, a2, a3) -- Line: 35
                if a3 == "return" then
                    return true
                end

                return Reflect:has(a2, a3)
            end,
            get = function(a1, a2_2, a3, a4)
                -- Line: 41
                -- upvalues: Boolean (upval), defaultAsyncIteratorReturn (upval), Promise (upval), a2 (val), u25 (upval)
                local u16
                local v1 = Reflect:get(a2_2, a3, a4)

                if a3 ~= "return" then
                    if typeof(v1) == "function" then
                        return u25(a2_2, v1)
                    end

                    return v1
                end

                if not Boolean.toJSBoolean(v1) then
                    u16 = defaultAsyncIteratorReturn
                else
                    u16 = v1

                    if not u16 then
                        u16 = defaultAsyncIteratorReturn
                    end
                end

                return function(a1)
                    -- Line: 46
                    -- upvalues: Promise (upval), a2 (upval), u16 (val), a2_2 (val)
                    -- types: a1: userdata?
                    return (Promise.resolve()):andThen(function()
                        -- Line: 47
                        -- upvalues: a2 (upval), a1 (val), u16 (upval), a2_2 (upval)
                        local v1 = a2(a1):expect()
                        return Reflect:apply(
                            u16,
                            a2_2,
                            {v1}
                        )
                    end)
                end
            end,
        }
    )
end

v1.getAsyncIteratorWithCancel = getAsyncIteratorWithCancel

local function getAsyncIterableWithCancel(a1, a2)
    -- Line: 62
    -- upvalues: getAsyncIteratorWithCancel (val), u25 (val)
    -- types: a2: function
    return Proxy.new(
        a1,
        {
            get = function(a1, a2_2, a3, a4)
                -- Line: 68
                -- upvalues: getAsyncIteratorWithCancel (upval), a2 (val), u25 (upval)
                local u10 = Reflect:get(a2_2, a3, a4)

                if Symbol.asyncIterator == a3 then
                    return function()
                        -- Line: 71
                        -- upvalues: u10 (val), a2_2 (val), getAsyncIteratorWithCancel (upval), a2 (upval)
                        return getAsyncIteratorWithCancel(
                            Reflect:apply(
                                u10,
                                a2_2,
                                {}
                            ),
                            a2
                        )
                    end
                end

                if typeof(u10) == "function" then
                    return u25(a2_2, u10)
                end

                return u10
            end,
        }
    )
end

v1.getAsyncIterableWithCancel = getAsyncIterableWithCancel
v1.withCancel = getAsyncIterableWithCancel

return v1