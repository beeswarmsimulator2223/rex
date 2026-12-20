-- Script path: game:GetService("CorePackages").Packages._Index.ApolloClient.ApolloClient.utilities.observables.asyncMap
-- Decompile time: 4.97 ms

local Parent = script.Parent.Parent.Parent.Parent
local Boolean = (require(Parent.LuauPolyfill)).Boolean
local Promise = require(Parent.Promise)
local v1 = {}
local Observable = require(script.Parent.Observable).Observable

function v1.asyncMap(a1, a2, a3)
    -- Line: 37
    -- upvalues: Observable (val), Promise (val), Boolean (val)
    -- types: a2: function, a3: function?
    return Observable.new(function(a1_2)
        -- Line: 42
        -- upvalues: Promise (upval), Boolean (upval), a2 (val), a3 (val), a1 (val)
        local u1 = nil
        local next = a1_2.next
        local error_2 = a1_2.error
        local complete = a1_2.complete
        local u5 = 0
        local u6 = false
        local u7 = {}

        function u7.andThen(a1, a2) -- Line: 54; upvalues: Promise (upval); types: a2: function
            return Promise.new(function(a1) -- Line: 55; upvalues: a2 (val)
                return a1(a2())
            end)
        end

        local function makeCallback(a1, a2)
            -- Line: 62
            -- upvalues: Boolean (upval), u5 (ref), u7 (ref), Promise (upval), next (val), a1_2 (val), u6 (ref)
            -- upvalues: u1 (ref), error_2 (val)
            if Boolean.toJSBoolean(a1) then
                return function(a1_3, a2)
                    -- Line: 67
                    -- upvalues: u5 (upval), a1 (val), u7 (upval), Promise (upval), Boolean (upval), next (upval)
                    -- upvalues: a1_2 (upval), u6 (upval), u1 (upval), error_2 (upval)
                    u5 = u5 + 1

                    local function both() -- Line: 69; upvalues: a1 (upval), a2 (val)
                        return a1(a2)
                    end

                    u7 = (((u7:andThen(function() -- Line: 75; upvalues: Promise (upval)
                        return Promise.delay(0)
                    end)):andThen(both, both)):andThen(
                        function(a1)
                            -- Line: 80
                            -- upvalues: u5 (upval), Boolean (upval), next (upval), a1_2 (upval), u6 (upval), u1 (upval)
                            u5 = u5 - 1

                            if Boolean.toJSBoolean(next) then
                                next(a1_2, a1)
                            end

                            if Boolean.toJSBoolean(u6) then
                                u1.complete()
                            end
                        end,
                        function(a1) -- Line: 88; upvalues: u5 (upval)
                            u5 = u5 - 1
                            error(a1)
                        end
                    )):catch(function(a1) -- Line: 92; upvalues: Boolean (upval), error_2 (upval), a1_2 (upval)
                        if Boolean.toJSBoolean(error_2) then
                            return error_2(a1_2, a1)
                        end
                    end)
                end
            end

            return function(a1, a2_2) -- Line: 100; upvalues: Boolean (upval), a2 (val), a1_2 (upval)
                if Boolean.toJSBoolean(a2) then
                    a2(a1_2, a2_2)
                end
            end
        end

        local v1 = {}
        local u11 = a2
        v1.next = if not Boolean.toJSBoolean(u11) then
            function(a1, a2) -- Line: 100; upvalues: Boolean (upval), next (val), a1_2 (val)
                if Boolean.toJSBoolean(next) then
                    next(a1_2, a2)
                end
            end
        else
            function(a1, a2)
                -- Line: 67
                -- upvalues: u5 (ref), u11 (val), u7 (ref), Promise (upval), Boolean (upval), next (val), a1_2 (val)
                -- upvalues: u6 (ref), u1 (ref), error_2 (val)
                u5 = u5 + 1

                local function both() -- Line: 69; upvalues: u11 (upval), a2 (val)
                    return u11(a2)
                end

                u7 = (((u7:andThen(function() -- Line: 75; upvalues: Promise (upval)
                    return Promise.delay(0)
                end)):andThen(both, both)):andThen(
                    function(a1)
                        -- Line: 80
                        -- upvalues: u5 (upval), Boolean (upval), next (upval), a1_2 (upval), u6 (upval), u1 (upval)
                        u5 = u5 - 1

                        if Boolean.toJSBoolean(next) then
                            next(a1_2, a1)
                        end

                        if Boolean.toJSBoolean(u6) then
                            u1.complete()
                        end
                    end,
                    function(a1) -- Line: 88; upvalues: u5 (upval)
                        u5 = u5 - 1
                        error(a1)
                    end
                )):catch(function(a1) -- Line: 92; upvalues: Boolean (upval), error_2 (upval), a1_2 (upval)
                    if Boolean.toJSBoolean(error_2) then
                        return error_2(a1_2, a1)
                    end
                end)
            end
        local u20 = a3
        v1.error = if not Boolean.toJSBoolean(u20) then
            function(a1, a2) -- Line: 100; upvalues: Boolean (upval), error_2 (val), a1_2 (val)
                if Boolean.toJSBoolean(error_2) then
                    error_2(a1_2, a2)
                end
            end
        else
            function(a1, a2)
                -- Line: 67
                -- upvalues: u5 (ref), u20 (val), u7 (ref), Promise (upval), Boolean (upval), next (val), a1_2 (val)
                -- upvalues: u6 (ref), u1 (ref), error_2 (val)
                u5 = u5 + 1

                local function both() -- Line: 69; upvalues: u20 (upval), a2 (val)
                    return u20(a2)
                end

                u7 = (((u7:andThen(function() -- Line: 75; upvalues: Promise (upval)
                    return Promise.delay(0)
                end)):andThen(both, both)):andThen(
                    function(a1)
                        -- Line: 80
                        -- upvalues: u5 (upval), Boolean (upval), next (upval), a1_2 (upval), u6 (upval), u1 (upval)
                        u5 = u5 - 1

                        if Boolean.toJSBoolean(next) then
                            next(a1_2, a1)
                        end

                        if Boolean.toJSBoolean(u6) then
                            u1.complete()
                        end
                    end,
                    function(a1) -- Line: 88; upvalues: u5 (upval)
                        u5 = u5 - 1
                        error(a1)
                    end
                )):catch(function(a1) -- Line: 92; upvalues: Boolean (upval), error_2 (upval), a1_2 (upval)
                    if Boolean.toJSBoolean(error_2) then
                        return error_2(a1_2, a1)
                    end
                end)
            end

        function v1.complete() -- Line: 111; upvalues: u6 (ref), Boolean (upval), u5 (ref), complete (val), a1_2 (val)
            u6 = true

            if not Boolean.toJSBoolean(u5) and Boolean.toJSBoolean(complete) then
                complete(a1_2)
            end
        end

        local u47 = a1:subscribe(v1)

        return function() -- Line: 122; upvalues: u47 (val)
            return u47:unsubscribe()
        end
    end)
end

return v1