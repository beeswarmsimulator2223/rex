-- Script path: game:GetService("CorePackages").Packages._Index.Scheduler.Scheduler.Scheduler
-- Decompile time: 14.65 ms

return function(a1) -- Line: 12
    local u88
    local Parent = script.Parent.Parent
    local ReactGlobals = require(Parent.ReactGlobals)
    local Shared = require(Parent.Shared)
    local describeError = Shared.describeError
    local ReactFeatureFlags = Shared.ReactFeatureFlags
    local SchedulerFeatureFlags = require(script.Parent.SchedulerFeatureFlags)
    local enableSchedulerDebugging = SchedulerFeatureFlags.enableSchedulerDebugging
    local enableProfiling = SchedulerFeatureFlags.enableProfiling
    local SchedulerHostConfig = a1 or require(script.Parent.SchedulerHostConfig)
    local requestHostCallback = SchedulerHostConfig.requestHostCallback
    local requestHostTimeout = SchedulerHostConfig.requestHostTimeout
    local cancelHostTimeout = SchedulerHostConfig.cancelHostTimeout
    local shouldYieldToHost = SchedulerHostConfig.shouldYieldToHost
    local getCurrentTime = SchedulerHostConfig.getCurrentTime
    local forceFrameRate = SchedulerHostConfig.forceFrameRate
    local requestPaint = SchedulerHostConfig.requestPaint
    local setSchedulerFlags = SchedulerHostConfig.setSchedulerFlags
    local getSchedulerFlags = SchedulerHostConfig.getSchedulerFlags
    local NoYield = require(script.Parent.NoYield)
    local u40 = nil
    local u41 = nil
    local u42 = nil

    local function v1(a1, a2) -- Line: 51; upvalues: u41 (ref); types: a1: table, a2: table
        local v1 = #a1 + 1
        a1[v1] = a2

        u41(a1, a2, v1)
    end

    local function v2(a1) -- Line: 58; types: a1: table
        return a1[1]
    end

    local function v3(a1) -- Line: 62; upvalues: u42 (ref); types: a1: table
        local v1 = a1[1]

        if v1 == nil then
            return nil
        end

        local v2 = a1[#a1]
        a1[#a1] = nil

        if v2 ~= v1 then
            a1[1] = v2
            u42(a1, v2, 1)
        end

        return v1
    end

    function u41(a1, a2, a3) -- Line: 78; upvalues: u40 (ref); types: a1: table, a2: table, a3: number
        local v1, v2

        while true do
            v1 = math.floor(a3 / 2)
            v2 = a1[v1]

            if v2 == nil or not (0 < (u40(v2, a2))) then
                break
            end

            a1[v1] = a2
            a1[a3] = v2
        end
    end

    function u42(a1, a2, a3) -- Line: 94; upvalues: u40 (ref); types: a1: table, a2: table, a3: number
        local v1, v2, v3, v4
        local v5 = #a1
        local v6, v7, v8 = a3, a1, a2

        while v6 < v5 do
            v1 = v6 * 2
            v2 = v7[v1]
            v3 = v1 + 1
            v4 = v7[v3]

            if v2 ~= nil and (u40(v2, v8)) < 0 then
                if v4 == nil or not ((u40(v4, v2)) < 0) then
                    v7[v6] = v2
                    v7[v1] = v8
                    v6 = v1
                else
                    v7[v6] = v4
                    v7[v3] = v8
                    v6 = v3
                end

                continue
            end

            if v4 ~= nil and (u40(v4, v8)) < 0 then
                v7[v6] = v4
                v7[v3] = v8
                v6 = v3
                continue
            end

            return
        end
    end

    function u40(a1, a2) -- Line: 124; types: a1: table, a2: table
        local v1 = a1.sortIndex - a2.sortIndex

        if v1 == 0 then
            return a1.id - a2.id
        end

        return v1
    end

    local SchedulerPriorities = require(script.Parent.SchedulerPriorities)
    local ImmediatePriority = SchedulerPriorities.ImmediatePriority
    local UserBlockingPriority = SchedulerPriorities.UserBlockingPriority
    local NormalPriority = SchedulerPriorities.NormalPriority
    local LowPriority = SchedulerPriorities.LowPriority
    local IdlePriority = SchedulerPriorities.IdlePriority
    local SchedulerProfiling = require(script.Parent.SchedulerProfiling)
    local markTaskRun = SchedulerProfiling.markTaskRun
    local markTaskYield = SchedulerProfiling.markTaskYield
    local markTaskCompleted = SchedulerProfiling.markTaskCompleted
    local markTaskCanceled = SchedulerProfiling.markTaskCanceled
    local markTaskErrored = SchedulerProfiling.markTaskErrored
    local markSchedulerSuspended = SchedulerProfiling.markSchedulerSuspended
    local markSchedulerUnsuspended = SchedulerProfiling.markSchedulerUnsuspended
    local markTaskStart = SchedulerProfiling.markTaskStart
    local stopLoggingProfilingEvents = SchedulerProfiling.stopLoggingProfilingEvents
    local startLoggingProfilingEvents = SchedulerProfiling.startLoggingProfilingEvents
    local u74 = {}
    local u75 = {}
    local u76 = 1
    local u77 = false
    local u78 = nil
    local u79 = NormalPriority
    local u80 = false
    local u81 = false
    local u82 = false
    local u84 = nil
    local u85 = nil

    local function advanceTimers(a1)
        -- Line: 191
        -- upvalues: u75 (val), u42 (ref), u74 (val), u41 (ref), enableProfiling (val), markTaskStart (val)
        local v1, v2
        local v3 = u75[1]
        local v4 = a1

        while v3 ~= nil do
            if v3.callback == nil then
                v1 = u75[1]

                if v1 ~= nil then
                    v2 = u75[#u75]
                    u75[#u75] = nil

                    if v2 ~= v1 then
                        u75[1] = v2
                        u42(u75, v2, 1)
                    end
                end

                v3 = u75[1]
            elseif not (v3.startTime <= v4) then
                return
            else
                v1 = u75[1]

                if v1 ~= nil then
                    v2 = u75[#u75]
                    u75[#u75] = nil

                    if v2 ~= v1 then
                        u75[1] = v2
                        u42(u75, v2, 1)
                    end
                end

                v3.sortIndex = v3.expirationTime
                v2 = #u74 + 1
                u74[v2] = v3

                u41(u74, v3, v2)

                if enableProfiling then
                    markTaskStart(v3, v4)

                    v3.isQueued = true
                end

                v3 = u75[1]
            end
        end
    end

    function u88(a1)
        -- Line: 217
        -- upvalues: u82 (ref), advanceTimers (val), u81 (ref), u74 (val), requestHostCallback (val), u84 (ref)
        -- upvalues: u75 (val), requestHostTimeout (val), u88 (ref)
        u82 = false
        advanceTimers(a1)

        if not u81 then
            if u74[1] ~= nil then
                u81 = true
                requestHostCallback(u84)

                return
            end

            local v1 = u75[1]

            if v1 ~= nil then
                requestHostTimeout(u88, v1.startTime - a1)
            end
        end
    end

    function u84(a1, a2)
        -- Line: 234
        -- upvalues: enableProfiling (val), markSchedulerUnsuspended (val), u81 (ref), u82 (ref)
        -- upvalues: cancelHostTimeout (val), u80 (ref), u79 (ref), ReactGlobals (val), u85 (ref), describeError (val)
        -- upvalues: u78 (ref), getCurrentTime (val), markTaskErrored (val), markSchedulerSuspended (val)
        local v1, v2

        if enableProfiling then
            markSchedulerUnsuspended(a2)
        end

        u81 = false

        if u82 then
            u82 = false
            cancelHostTimeout()
        end

        u80 = true
        local v3 = u79

        if ReactGlobals.__YOLO__ or not enableProfiling then
            v1 = true
            v2 = u85(a1, a2)
        else
            local success, result = xpcall(u85, describeError, a1, a2)
            v2 = result

            if not success and u78 ~= nil then
                local v4 = getCurrentTime()
                markTaskErrored(u78, v4)

                u78.isQueued = false
            end
        end

        u78 = nil
        u79 = v3
        u80 = false

        if enableProfiling then
            markSchedulerSuspended((getCurrentTime()))
        end

        if not v1 then
            error(v2)
        end

        return v2
    end

    function u85(a1, a2)
        -- Line: 291
        -- upvalues: ReactGlobals (val), ReactFeatureFlags (val), advanceTimers (val), u78 (ref), u74 (val)
        -- upvalues: enableSchedulerDebugging (val), u77 (ref), shouldYieldToHost (val), u79 (ref), markTaskRun (val)
        -- upvalues: NoYield (val), getCurrentTime (val), markTaskYield (val), enableProfiling (val)
        -- upvalues: markTaskCompleted (val), u42 (ref), u75 (val), requestHostTimeout (val), u88 (ref)
        local callback, v1, v2, v3, v4, v5, v6
        local __DEV__ = ReactGlobals.__DEV__ and ReactFeatureFlags.catchYieldingInDEV
        local v7 = a2

        advanceTimers(v7)

        u78 = u74[1]

        while u78 ~= nil do
            if enableSchedulerDebugging and u77 then
                break
            end

            if v7 < u78.expirationTime and (not v1 or shouldYieldToHost()) then
                break
            end

            callback = u78.callback

            if typeof(callback) ~= "function" then
                v3 = u74[1]

                if v3 ~= nil then
                    v4 = u74[#u74]
                    u74[#u74] = nil

                    if v4 ~= v3 then
                        u74[1] = v4
                        u42(u74, v4, 1)
                    end
                end
            else
                u78.callback = nil
                u79 = u78.priorityLevel
                v2 = u78.expirationTime <= v7

                markTaskRun(u78, v7)

                v3 = if not __DEV__ then callback(v2) else NoYield(callback, v2)
                v7 = getCurrentTime()

                if typeof(v3) ~= "function" then
                    if enableProfiling then
                        markTaskCompleted(u78, v7)

                        u78.isQueued = false
                    end

                    if u78 == u74[1] then
                        v5 = u74[1]

                        if v5 ~= nil then
                            v6 = u74[#u74]
                            u74[#u74] = nil

                            if v6 ~= v5 then
                                u74[1] = v6
                                u42(u74, v6, 1)
                            end
                        end
                    end
                else
                    u78.callback = v3
                    markTaskYield(u78, v7)
                end

                advanceTimers(v7)
            end

            u78 = u74[1]
        end

        if u78 ~= nil then
            return true
        end

        local v8 = u75[1]

        if v8 ~= nil then
            requestHostTimeout(u88, v8.startTime - v7)
        end

        return false
    end

    return {
        unstable_ImmediatePriority = ImmediatePriority,
        unstable_UserBlockingPriority = UserBlockingPriority,
        unstable_NormalPriority = NormalPriority,
        unstable_IdlePriority = IdlePriority,
        unstable_LowPriority = LowPriority,
        unstable_runWithPriority = function(a1, a2)
            -- Line: 358
            -- upvalues: ImmediatePriority (val), UserBlockingPriority (val), NormalPriority (val), LowPriority (val)
            -- upvalues: IdlePriority (val), u79 (ref), ReactGlobals (val), describeError (val)
            local v1, v2

            if a1 ~= ImmediatePriority
                and a1 ~= UserBlockingPriority
                and a1 ~= NormalPriority
                and a1 ~= LowPriority
                and a1 ~= IdlePriority then
                a1 = NormalPriority
            end

            local v3 = u79
            u79 = a1

            if ReactGlobals.__YOLO__ then
                v1 = true
                v2 = a2()
            else
                local success, result = xpcall(a2, describeError)
                v1 = success
                v2 = result
            end

            u79 = v3

            if not v1 then
                error(v2)
            end

            return v2
        end,
        unstable_next = function(a1)
            -- Line: 393
            -- upvalues: u79 (ref), ImmediatePriority (val), UserBlockingPriority (val), NormalPriority (val)
            -- upvalues: ReactGlobals (val), describeError (val)
            local v1, v2
            local v3 = if u79 == ImmediatePriority then
                NormalPriority
            else
                if u79 == UserBlockingPriority then
                    NormalPriority
                else
                    if u79 ~= NormalPriority then u79 else NormalPriority
            local v4 = u79
            u79 = v3

            if ReactGlobals.__YOLO__ then
                v1 = true
                v2 = a1()
            else
                local success, result = xpcall(a1, describeError)
                v1 = success
                v2 = result
            end

            u79 = v4

            if not v1 then
                error(v2)
            end

            return v2
        end,
        unstable_scheduleCallback = function(a1, a2, a3)
            -- Line: 457
            -- upvalues: getCurrentTime (val), ImmediatePriority (val), UserBlockingPriority (val), IdlePriority (val)
            -- upvalues: LowPriority (val), u76 (ref), enableProfiling (val), u75 (val), u41 (ref), u74 (val), u82 (ref)
            -- upvalues: cancelHostTimeout (val), requestHostTimeout (val), u88 (ref), markTaskStart (val), u81 (ref)
            -- upvalues: u80 (ref), requestHostCallback (val), u84 (ref)
            local v1, v2
            local v3 = getCurrentTime()

            if typeof(a3) ~= "table" then
                v1 = v3
            else
                local delay = a3.delay
                v1 = if typeof(delay) ~= "number" then
                    v3
                else
                    if not (delay > 0) then v3 else v3 + delay
            end

            local v4 = v1
                + (if a1 ~= ImmediatePriority then
                    if a1 ~= UserBlockingPriority then
                        if a1 ~= IdlePriority then
                            if a1 ~= LowPriority then 5000 else 10000
                        else
                            1073741823
                    else
                        250
                else
                    -1)
            local v5 = {
                sortIndex = -1,
                id = u76,
                callback = a2,
                priorityLevel = a1,
                startTime = v1,
                expirationTime = v4,
            }
            u76 = u76 + 1

            if enableProfiling then
                v5.isQueued = false
            end

            if v3 < v1 then
                v5.sortIndex = v1
                v2 = #u75 + 1
                u75[v2] = v5

                u41(u75, v5, v2)

                if #u74 == 0 and v5 == u75[1] then
                    if not u82 then
                        u82 = true
                    else
                        cancelHostTimeout()
                    end

                    requestHostTimeout(u88, v1 - v3)

                    return v5
                end

                return v5
            end

            v5.sortIndex = v4
            v2 = #u74 + 1
            u74[v2] = v5

            u41(u74, v5, v2)

            if enableProfiling then
                markTaskStart(v5, v3)

                v5.isQueued = true
            end

            if not u81 and not u80 then
                u81 = true
                requestHostCallback(u84)
            end

            return v5
        end,
        unstable_cancelCallback = function(a1) -- Line: 553; upvalues: enableProfiling (val), getCurrentTime (val), markTaskCanceled (val)
            if enableProfiling and a1.isQueued then
                markTaskCanceled(a1, (getCurrentTime()))

                a1.isQueued = false
            end

            a1.callback = nil
        end,
        unstable_wrapCallback = function(a1) -- Line: 429; upvalues: u79 (ref), ReactGlobals (val), describeError (val)
            local u1 = u79
            return function(...)
                -- Line: 432
                -- upvalues: u79 (upval), u1 (val), ReactGlobals (upval), a1 (val), describeError (upval)
                local v1, v2
                local v3 = u79
                u79 = u1

                if ReactGlobals.__YOLO__ then
                    v1 = true
                    v2 = a1(...)
                else
                    local success, result = xpcall(a1, describeError, ...)
                    v1 = success
                    v2 = result
                end

                u79 = v3

                if not v1 then
                    error(v2)
                end

                return v2
            end
        end,
        unstable_getCurrentPriorityLevel = function() -- Line: 568; upvalues: u79 (ref)
            return u79
        end,
        unstable_shouldYield = shouldYieldToHost,
        unstable_requestPaint = requestPaint,
        unstable_continueExecution = function() -- Line: 541; upvalues: u77 (ref), u81 (ref), u80 (ref), requestHostCallback (val), u84 (ref)
            u77 = false

            if not u81 and not u80 then
                u81 = true
                requestHostCallback(u84)
            end
        end,
        unstable_pauseExecution = function() -- Line: 537; upvalues: u77 (ref)
            u77 = true
        end,
        unstable_getFirstCallbackNode = function() -- Line: 549; upvalues: u74 (val)
            return u74[1]
        end,
        unstable_now = getCurrentTime,
        unstable_forceFrameRate = forceFrameRate,
        unstable_setSchedulerFlags = setSchedulerFlags,
        unstable_getSchedulerFlags = getSchedulerFlags,
        unstable_Profiling = if not enableProfiling then
            nil
        else
            {
                startLoggingProfilingEvents = startLoggingProfilingEvents,
                stopLoggingProfilingEvents = stopLoggingProfilingEvents,
            },
    }
end