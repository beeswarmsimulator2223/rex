-- Script path: game:GetService("CorePackages").Packages._Index.Scheduler.Scheduler.forks["SchedulerHostConfig.default"]
-- Decompile time: 12.23 ms

local performWorkUntilDeadline
local Parent = script.Parent.Parent.Parent
local ReactGlobals = require(Parent.ReactGlobals)
local LuauPolyfill = require(Parent.LuauPolyfill)
local Object = LuauPolyfill.Object
local Shared = require(Parent.Shared)
local console = Shared.console
local errorToString = Shared.errorToString
local describeError = Shared.describeError
local SafeFlags = require(Parent.SafeFlags)

local function v1() -- Line: 22
    return os.clock() * 1000
end

local setTimeout = LuauPolyfill.setTimeout
local clearTimeout = LuauPolyfill.clearTimeout
local u23 = false
local u24 = nil
local None = Object.None
local v2 = SafeFlags.createGetFInt("ReactSchedulerYieldInterval2", 15)
local u34 = SafeFlags.createGetFInt("ReactSchedulerDesiredFrameRate", 60)()
local u39 = SafeFlags.createGetFInt("ReactSchedulerMinFrameRate", 30)()
local u43 = SafeFlags.createGetFFlag("ReactSchedulerEnableDeferredWork")()
local u47 = SafeFlags.createGetFFlag("ReactSchedulerSetFrameMarkerOnHeartbeatEnd")()
local u51 = SafeFlags.createGetFFlag("ReactSchedulerSetTargetMsByHeartbeatDelta")()
local u56 = SafeFlags.createGetFInt("ReactSchedulerNumberOfLookbackFrames", 1)()
local u60 = SafeFlags.createGetFFlag("ReactSchedulerLookbackUseRingBuffer")()
local u61 = false
local u62 = 0
local u63 = 1000 / u34
local u64 = 1000 / u39
local u65 = u63
local u66 = u65
local u107 = nil
local u71 = if not u60 then nil else table.create(u56)
local u72 = 1

local function resetFrameBudgets()
    -- Line: 71
    -- upvalues: u63 (ref), u34 (ref), u64 (ref), u39 (ref), u65 (ref), u66 (ref)
    u63 = 1000 / u34
    u64 = 1000 / u39
    u65 = u63
    u66 = u65
end

local function createHeartbeatConnection()
    -- Line: 78
    -- upvalues: u107 (ref), u56 (ref), u60 (ref), u71 (val), u72 (ref), u66 (ref), u65 (ref), u63 (ref), u64 (ref)
    if u107 then
        u107:Disconnect()
    end

    u107 = (game:GetService("RunService")).Heartbeat:Connect(function(a1)
        -- Line: 83
        -- upvalues: u56 (upval), u60 (upval), u71 (upval), u72 (upval), u66 (upval), u65 (upval), u63 (upval)
        -- upvalues: u64 (upval)
        -- types: a1: number
        local v1

        if not (u56 > 1) then
            u65 = math.clamp(a1 * 1000, u63, u64)
            return
        end

        if not u60 then
            v1 = u56
            u66 = (u66 * (v1 - 1) + a1 * 1000) / v1
        else
            u71[u72] = a1 * 1000
            u72 = u72 % u56 + 1
            v1 = 0
            local v2 = u56

            for i = 1, v2 do
                if u71[i] == nil then
                    v2 = i - 1
                    break
                end

                v1 = v1 + u71[i]
            end

            u66 = v1 / v2
        end

        u65 = math.clamp(u66, u63, u64)
    end)
end

if u51 then
    if u107 then
        u107:Disconnect()
    end

    u107 = (game:GetService("RunService")).Heartbeat:Connect(function(a1)
        -- Line: 83
        -- upvalues: u56 (ref), u60 (ref), u71 (val), u72 (ref), u66 (ref), u65 (ref), u63 (ref), u64 (ref)
        -- types: a1: number
        local v1

        if not (u56 > 1) then
            u65 = math.clamp(a1 * 1000, u63, u64)
            return
        end

        if not u60 then
            v1 = u56
            u66 = (u66 * (v1 - 1) + a1 * 1000) / v1
        else
            u71[u72] = a1 * 1000
            u72 = u72 % u56 + 1
            v1 = 0
            local v2 = u56

            for i = 1, v2 do
                if u71[i] == nil then
                    v2 = i - 1
                    break
                end

                v1 = v1 + u71[i]
            end

            u66 = v1 / v2
        end

        u65 = math.clamp(u66, u63, u64)
    end)
end

local function setFrameMarker() -- Line: 125; upvalues: u62 (ref)
    u62 = os.clock() * 1000
end

local u116 = v2()
local u117 = 0

local function doesBudgetRemain() -- Line: 198; upvalues: u62 (ref), u65 (ref), u116 (ref)
    local v1 = os.clock() * 1000 - u62
    local v2 = u65 - v1

    return u116 < v2
end

function performWorkUntilDeadline()
    -- Line: 229
    -- upvalues: u24 (ref), u117 (ref), u116 (ref), u43 (ref), u47 (ref), u61 (ref), u62 (ref), u65 (ref), u23 (ref)
    -- upvalues: performWorkUntilDeadline (ref), setFrameMarker (val), ReactGlobals (val), describeError (val)
    -- upvalues: errorToString (val)
    local v1, v2

    if u24 == nil then
        u23 = false
        return
    end

    local u3 = os.clock() * 1000
    u117 = u3 + u116
    local u23_2 = true

    if u43 and not u47 and not u61 then
        u62 = u3
    end

    if u47 and u61 then
        v2 = os.clock() * 1000 - u62
        local v3 = u65 - v2

        if not (u116 < v3) then
            u23_2 = false
        end
    end

    local function doWork()
        -- Line: 259
        -- upvalues: u24 (upval), u23_2 (ref), u3 (val), u23 (upval), u43 (upval), u62 (upval), u65 (upval)
        -- upvalues: u116 (upval), u61 (upval), performWorkUntilDeadline (upval), u47 (upval), setFrameMarker (upval)
        if not u24(u23_2, u3) then
            u23 = false
            u24 = nil
        elseif not u43 then
            task.delay(0, performWorkUntilDeadline)
        else
            local v1 = os.clock() * 1000 - u62
            local v2 = u65 - v1

            if not (u116 < v2) then
                u61 = false
                task.delay(0, performWorkUntilDeadline)

                if u47 then
                    task.defer(setFrameMarker)
                end
            else
                u61 = true
                task.defer(performWorkUntilDeadline)
            end
        end

        return nil
    end

    if ReactGlobals.__YOLO__ then
        v2 = doWork()
        v1 = true
    else
        local success, result = xpcall(doWork, describeError)
        v1 = success
        v2 = result
    end

    if not v1 then
        task.delay(0, performWorkUntilDeadline)

        if u47 then
            task.defer(setFrameMarker)
        end

        error(errorToString(v2))
    end
end

local function wrapPerformWorkWithCoroutine(a1) -- Line: 320
    local u3 = coroutine.create(function() -- Line: 321; upvalues: a1 (val)
        local err, success

        while true do
            success, err = pcall((coroutine.wrap(a1)))
            coroutine.yield(success, err)
        end
    end)
    return function() -- Line: 331; upvalues: u3 (val)
        local v1, v2
        _, v1, v2 = coroutine.resume(u3)

        if not v1 then
            error(v2)
        end
    end
end

local u168 = performWorkUntilDeadline
local u171 = coroutine.create(function() -- Line: 321; upvalues: u168 (val)
    local err, success

    while true do
        success, err = pcall((coroutine.wrap(u168)))
        coroutine.yield(success, err)
    end
end)

function performWorkUntilDeadline() -- Line: 331; upvalues: u171 (val)
    local v1, v2
    _, v1, v2 = coroutine.resume(u171)

    if not v1 then
        error(v2)
    end
end

return {
    requestHostCallback = function(a1)
        -- Line: 341
        -- upvalues: u24 (ref), u23 (ref), performWorkUntilDeadline (ref), u47 (ref), setFrameMarker (val)
        u24 = a1

        if not u23 then
            u23 = true
            task.delay(0, performWorkUntilDeadline)

            if u47 then
                task.defer(setFrameMarker)
            end
        end
    end,
    cancelHostCallback = function() -- Line: 353; upvalues: u24 (ref)
        u24 = nil
    end,
    requestHostTimeout = function(a1, a2) -- Line: 357; upvalues: None (ref), setTimeout (val)
        None = setTimeout(
            function() -- Line: 358; upvalues: a1 (val)
                a1(os.clock() * 1000)
            end,
            a2
        )
    end,
    cancelHostTimeout = function() -- Line: 363; upvalues: clearTimeout (val), None (ref), Object (val)
        clearTimeout(None)

        None = Object.None
    end,
    shouldYieldToHost = function() -- Line: 206; upvalues: u117 (ref)
        local v1 = os.clock() * 1000
        return u117 <= v1
    end,
    requestPaint = function() -- Line: 211
    end,
    getCurrentTime = v1,
    forceFrameRate = function(a1) -- Line: 213; upvalues: console (val), u116 (ref)
        if not (a1 < 0) and not (a1 > 125) then
            if a1 > 0 then
                u116 = math.floor(1000 / a1)
                return
            end

            u116 = 5

            return
        end

        console.warn("forceFrameRate takes a positive int between 0 and 125, forcing frame rates higher than 125 fps is not supported")
    end,
    setSchedulerFlags = function(a1)
        -- Line: 147
        -- upvalues: u116 (ref), u34 (ref), u63 (ref), u64 (ref), u39 (ref), u65 (ref), u66 (ref), u43 (ref), u47 (ref)
        -- upvalues: u51 (ref), u107 (ref), u56 (ref), u60 (ref), u71 (val), u72 (ref)
        -- types: a1: table
        if a1.yieldInterval ~= nil then
            u116 = a1.yieldInterval
        end

        if a1.desiredFrameRate ~= nil then
            u34 = a1.desiredFrameRate
            u63 = 1000 / u34
            u64 = 1000 / u39
            u65 = u63
            u66 = u65
        end

        if a1.minimumFrameRate ~= nil then
            u39 = a1.minimumFrameRate
            u63 = 1000 / u34
            u64 = 1000 / u39
            u65 = u63
            u66 = u65
        end

        if a1.deferredWork ~= nil then
            u43 = a1.deferredWork
        end

        if a1.heartbeatFrameMarker ~= nil then
            u47 = a1.heartbeatFrameMarker
        end

        if a1.targetMsByHeartbeatDelta ~= nil then
            u51 = a1.targetMsByHeartbeatDelta

            if a1.targetMsByHeartbeatDelta then
                if u107 then
                    u107:Disconnect()
                end

                u107 = (game:GetService("RunService")).Heartbeat:Connect(function(a1)
                    -- Line: 83
                    -- upvalues: u56 (upval), u60 (upval), u71 (upval), u72 (upval), u66 (upval), u65 (upval)
                    -- upvalues: u63 (upval), u64 (upval)
                    -- types: a1: number
                    local v1

                    if not (u56 > 1) then
                        u65 = math.clamp(a1 * 1000, u63, u64)
                        return
                    end

                    if not u60 then
                        v1 = u56
                        u66 = (u66 * (v1 - 1) + a1 * 1000) / v1
                    else
                        u71[u72] = a1 * 1000
                        u72 = u72 % u56 + 1
                        v1 = 0
                        local v2 = u56

                        for i = 1, v2 do
                            if u71[i] == nil then
                                v2 = i - 1
                                break
                            end

                            v1 = v1 + u71[i]
                        end

                        u66 = v1 / v2
                    end

                    u65 = math.clamp(u66, u63, u64)
                end)
            elseif u107 then
                u107:Disconnect()

                u107 = nil
                u65 = u63
            end
        end

        if a1.numberOfLookbackFrames ~= nil then
            u56 = a1.numberOfLookbackFrames
        end

        if a1.lookbackUseRingBuffer ~= nil then
            u60 = a1.lookbackUseRingBuffer
        end
    end,
    getSchedulerFlags = function()
        -- Line: 185
        -- upvalues: u116 (ref), u34 (ref), u39 (ref), u43 (ref), u47 (ref), u51 (ref), u56 (ref), u60 (ref)
        return {
            yieldInterval = u116,
            desiredFrameRate = u34,
            minimumFrameRate = u39,
            deferredWork = u43,
            heartbeatFrameMarker = u47,
            targetMsByHeartbeatDelta = u51,
            numberOfLookbackFrames = u56,
            lookbackUseRingBuffer = u60,
        }
    end,
}