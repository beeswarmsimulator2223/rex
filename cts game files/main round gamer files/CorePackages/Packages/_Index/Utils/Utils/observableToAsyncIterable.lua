-- Script path: game:GetService("CorePackages").Packages._Index.Utils.Utils.observableToAsyncIterable
-- Decompile time: 3.95 ms

local Boolean = require((nil).LuauPolyfill).Boolean
return {
    observableToAsyncIterable = function(a1) -- Line: 15; upvalues: Boolean (val); types: a1: table
        local u1 = {}
        local u2 = {}
        local u3 = true

        local function pushValue(a1) -- Line: 19; upvalues: u1 (val), u2 (val)
            if u1.length ~= 0 then
                table.remove(u1, 1)({done = false, value = a1})
                return
            end

            table.insert(
                u2,
                {done = false, value = a1}
            )
        end

        local function pushError(a1) -- Line: 30; upvalues: u1 (val), u2 (val)
            if u1.length ~= 0 then
                table.remove(u1, 1)({done = false, value = {errors = {a1}}})
                return
            end

            table.insert(
                u2,
                {done = false, value = {errors = {a1}}}
            )
        end

        local function pushDone() -- Line: 41; upvalues: u1 (val), u2 (val)
            if u1.length ~= 0 then
                table.remove(u1, 1)({done = true})
                return
            end

            table.insert(
                u2,
                {done = true}
            )
        end

        local function pullValue() -- Line: 49; upvalues: u2 (val), u1 (val)
            return Promise.new(function(a1) -- Line: 50; upvalues: u2 (upval), u1 (upval)
                if u2.length ~= 0 then
                    a1((table.remove(u2, 1)))
                    return
                end

                table.insert(u1, a1)
            end)
        end

        local u14 = a1:subscribe({
            next = function(a1, a2) -- Line: 60; upvalues: pushValue (val)
                pushValue(a2)
            end,
            error = function(a1, a2) -- Line: 63; upvalues: pushError (val)
                pushError(a2)
            end,
            complete = function(a1) -- Line: 66; upvalues: pushDone (val)
                pushDone()
            end,
        })

        local function emptyQueue() -- Line: 70; upvalues: Boolean (upval), u3 (ref), u14 (val), u1 (val), u2 (val)
            if Boolean.toJSBoolean(u3) then
                u3 = false
                u14:unsubscribe()

                for i, j in u1 do
                    j({done = true})
                end

                u1.length = 0
                u2.length = 0
            end
        end

        local v1 = {
            next = function(a1) -- Line: 82; upvalues: Boolean (upval), u3 (ref), u2 (val), u1 (val)
                if Boolean.toJSBoolean(u3) then
                    return (Promise.new(function(a1) -- Line: 50; upvalues: u2 (upval), u1 (upval)
                        if u2.length ~= 0 then
                            a1((table.remove(u2, 1)))
                            return
                        end

                        table.insert(u1, a1)
                    end))
                end

                return (a1["return"]())
            end,
            ["return"] = function(a1) -- Line: 86; upvalues: emptyQueue (val)
                emptyQueue()
                return Promise.resolve({done = true})
            end,
            throw = function(a1, a2) -- Line: 90; upvalues: emptyQueue (val)
                emptyQueue()
                return Promise.reject(a2)
            end,
        }
        local v2 = tostring(Symbol.asyncIterator)

        v1[v2] = function(a1) -- Line: 94
            return a1
        end

        return v1
    end,
}