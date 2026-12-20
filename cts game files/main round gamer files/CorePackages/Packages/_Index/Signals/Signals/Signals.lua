-- Script path: game:GetService("CorePackages").Packages._Index.Signals.Signals.Signals
-- Decompile time: 40.40 ms

local Parent = script.Parent.Parent
local SignalsScheduler = require(Parent.SignalsScheduler)
local SignalsFlags = require(Parent.SignalsFlags)
local SignalsEffectCleanup = SignalsFlags.SignalsEffectCleanup
local SignalsCompactSignal = SignalsFlags.SignalsCompactSignal
local SignalsCompactComputed = SignalsFlags.SignalsCompactComputed
local SignalsCompactEffect = SignalsFlags.SignalsCompactEffect
local flush = SignalsScheduler.flush
local schedule = SignalsScheduler.schedule
local callUserSpace = require(script.Parent.callUserSpace)
local u20 = false
local u21 = false
local u22 = 0
local u26 = setmetatable(
    {},
    {__mode = "k"}
)

local function u28(a1) -- Line: 60; types: a1: string
    warn(a1)
end

local function noop() -- Line: 93
end

local function noopReturningZero() -- Line: 94
    return 0
end

local u32 = noop
local u33 = noop
local u34 = noopReturningZero
local u35 = noop
local u36 = noopReturningZero
local u37 = noop
local u38 = false
local u42 = table.freeze({__mode = "k"})

local function createWeakSet(a1) -- Line: 119; upvalues: u42 (val); types: a1: table
    return (setmetatable(a1, u42))
end

local function defaultEquals(a1, a2) -- Line: 123
    return a1 == a2
end

local u45 = {}

local function reportScopelessRead() -- Line: 135; upvalues: u45 (val), u28 (ref)
    local v1, v2 = debug.info(4, "sl")
    local v3 = ("%*:%*"):format(tostring(v1), (tostring(v2)))

    if u45[v3] == nil then
        u45[v3] = true
        u28((("Signals: a source was read without naming a scope at %*, so nothing re-runs when it changes"):format(v3)))
    end
end

local function handleError(a1, ...) -- Line: 157; types: a1: boolean
    if not a1 then
        error((...))
    end
end

local function handleScopeValidation(a1, a2, ...)
    -- Line: 164
    -- upvalues: handleError (val)
    -- types: a1: function, a2: boolean
    a1()
    handleError(a2, ...)

    return ...
end

local __SIGNALS_VALIDATION_ENABLED__ = _G.__SIGNALS_VALIDATION_ENABLED__ or _G.__DEV__
local u59 = if not __SIGNALS_VALIDATION_ENABLED__ then
    callUserSpace
else
    function(a1, a2)
        -- Line: 170
        -- upvalues: handleScopeValidation (val), callUserSpace (val)
        -- types: a1: function, a2: function
        local u2 = true
        return (handleScopeValidation(
            function() -- Line: 180; upvalues: u2 (ref)
                u2 = false
            end,
            (pcall(
                callUserSpace,
                a1,
                function(a1) -- Line: 173; upvalues: u2 (ref), a2 (val); types: a1: function
                    if not u2 then
                        error("attempted to use scope beyond scope's lifetime")
                    end

                    return a2(a1)
                end
            ))
        ))
    end

local function evaluateWithScope(a1, a2)
    -- Line: 190
    -- upvalues: u21 (ref), u59 (val), u22 (ref)
    -- types: a1: function, a2: function
    if not u21 then
        return u59(a1, a2)
    end

    u22 = u22 + 1
    local success, result = xpcall(
        function() -- Line: 195; upvalues: u59 (upval), a1 (val), a2 (val)
            return u59(a1, a2)
        end,
        debug.traceback
    )
    u22 = u22 - 1

    if not success then
        error(result, 0)
    end

    return result
end

local function ensureCompactInitialized(a1) -- Line: 334; upvalues: callUserSpace (val), u42 (val); types: a1: table
    if not a1[1] then
        a1[1] = true
        local v1 = a1[5]
        a1[2] = if typeof(v1) ~= "function" then v1 else callUserSpace(v1)
        a1[5] = nil
        a1[3] = (os.clock())
        local v2 = a1[9]

        if v2 then
            a1[4] = (setmetatable(
                {},
                u42
            ))
            v2.version = a1[3]
            v2.value = a1[2]
            v2.observers = a1[4]
        end
    end
end

local function compactObservers(a1) -- Line: 351; upvalues: u42 (val); types: a1: table
    local v1 = a1[4]

    if v1 == nil then
        a1[4] = (setmetatable(
            {},
            u42
        ))
    end

    return v1
end

local function compactSource(a1) -- Line: 360; upvalues: u42 (val); types: a1: table
    local v1 = a1[7]

    if v1 then
        return v1
    end

    local function source(a1_2, a2)
        -- Line: 365
        -- upvalues: a1 (val), u42 (upval)
        -- types: a1_2: function?, a2: boolean?
        local v1

        if a1_2 == nil then
            return a1[3]
        end

        if not a2 then
            v1 = a1[4]

            if v1 == nil then
                local v2 = u42
                a1[4] = (setmetatable(
                    {},
                    v2
                ))
            end

            v1[a1_2] = true
        else
            v1 = a1[4]

            if v1 then
                v1[a1_2] = nil
            end
        end

        return 0
    end

    a1[7] = source

    return source
end

local function connectCompactToScope(a1, a2)
    -- Line: 385
    -- upvalues: u42 (val), u21 (ref), u22 (ref), u45 (val), u28 (ref)
    -- types: a1: table
    local v1, v2, v3

    if not a2 then
        if a2 == nil and u21 and u22 > 0 then
            v1, v2 = debug.info(4, "sl")
            v3 = ("%*:%*"):format(tostring(v1), (tostring(v2)))

            if u45[v3] == nil then
                u45[v3] = true
                u28((("Signals: a source was read without naming a scope at %*, so nothing re-runs when it changes"):format(v3)))
            end
        end

        return
    end

    v3 = a1[7]

    if not v3 then
        local function source(a1_2, a2)
            -- Line: 365
            -- upvalues: a1 (val), u42 (upval)
            -- types: a1_2: function?, a2: boolean?
            local v1

            if a1_2 == nil then
                return a1[3]
            end

            if not a2 then
                v1 = a1[4]

                if v1 == nil then
                    local v2 = u42
                    a1[4] = (setmetatable(
                        {},
                        v2
                    ))
                end

                v1[a1_2] = true
            else
                v1 = a1[4]

                if v1 then
                    v1[a1_2] = nil
                end
            end

            return 0
        end

        a1[7] = source
        v2 = source
    else
        v2 = v3
    end

    v1 = a2(v2)

    if v1 == nil then
        return
    end

    v2 = a1[4]

    if v2 == nil then
        local v4 = u42
        a1[4] = (setmetatable(
            {},
            v4
        ))
    end

    v2[v1] = true
end

local function notifyCompactObservers(a1) -- Line: 396; upvalues: u38 (ref), u33 (ref); types: a1: table
    local v1 = a1[4]
    local v2 = 0

    if v1 then
        for i in v1 do
            i()

            v2 = v2 + 1
        end

        table.clear(v1)
    end

    if u38 then
        u33(v2)
    end
end

local function addSourceToSlot(a1, a2, a3) -- Line: 608; types: a1: table, a2: number, a3: function
    local v1 = a1[a2]

    if v1 == nil then
        a1[a2] = a3
        return
    end

    if v1 ~= a3 then
        if type(v1) == "function" then
            a1[a2] = {[v1] = true, [a3] = true}
            return
        end

        v1[a3] = true
    end
end

local function disconnectSourceSlot(a1, a2, a3) -- Line: 621; types: a1: table, a2: number, a3: function
    local v1 = a1[a2]

    if v1 ~= nil then
        if type(v1) == "function" then
            v1(a3, true)

            a1[a2] = nil

            return
        end

        for i in v1 do
            i(a3, true)
        end

        table.clear(v1)
    end
end

local function notifyCompactComputedObservers(a1) -- Line: 649; types: a1: table
    local v1 = a1[7]

    if v1 then
        for i in v1 do
            i()
        end

        table.clear(v1)
    end
end

local function markCompactComputedStale(a1) -- Line: 659; types: a1: table
    if not a1[4] then
        a1[4] = true
        local v1 = a1[7]

        if v1 then
            for i in v1 do
                i()
            end

            table.clear(v1)
        end
    end
end

local function evaluateCompactComputed(a1)
    -- Line: 666
    -- upvalues: u38 (ref), evaluateWithScope (val), u34 (ref), u35 (ref)
    -- types: a1: table
    local u3 = a1[9]

    if u3 == nil then
        local function u2() -- Line: 669; upvalues: a1 (val)
            if not a1[4] then
                a1[4] = true
                local v1 = a1[7]

                if v1 then
                    for i in v1 do
                        i()
                    end

                    table.clear(v1)
                end
            end
        end

        function u3(a1_2) -- Line: 672; upvalues: a1 (val), u2 (val); types: a1_2: function
            local v1 = a1[6]

            if v1 == nil then
                a1[6] = a1_2
            elseif v1 ~= a1_2 then
                if type(v1) ~= "function" then
                    v1[a1_2] = true
                else
                    a1[6] = {[v1] = true, [a1_2] = true}
                end
            end

            return u2
        end

        a1[8] = u2
        a1[9] = u3
    end

    local u5 = a1[5]

    if not u38 then
        return (evaluateWithScope(u5, u3))
    end

    local v1 = u34()
    local success, result = xpcall(
        function() -- Line: 684; upvalues: evaluateWithScope (upval), u5 (val), u3 (ref)
            return evaluateWithScope(u5, u3)
        end,
        debug.traceback
    )

    u35(v1)

    if not success then
        error(result, 0)
    end

    return result
end

local function ensureCompactComputedInitialized(a1)
    -- Line: 694
    -- upvalues: evaluateCompactComputed (val)
    -- types: a1: table
    if a1[1] < 0 then
        a1[1] = 0
        local v1 = evaluateCompactComputed(a1)
        local v2 = os.clock()
        a1[2] = v1
        a1[1] = v2
        a1[3] = v2
        local v3 = a1[12]

        if v3 then
            v3.version = v2
            v3.value = v1
        end
    end
end

local function flushCompactComputed(a1)
    -- Line: 710
    -- upvalues: disconnectSourceSlot (val), evaluateCompactComputed (val), callUserSpace (val)
    -- types: a1: table
    local v1

    if not a1[4] then
        return
    end

    a1[4] = false
    local v2 = a1[6]
    local v3 = a1[1]
    local v4 = false

    if type(v2) == "function" then
        v4 = v3 < v2()
    elseif v2 ~= nil then
        for i in v2 do
            if v3 < i() then
                v4 = true
                break
            end
        end
    end

    if not v4 then
        v1 = a1[8]

        if type(v2) == "function" then
            v2(v1)
            return
        end

        if v2 ~= nil then
            for j in v2 do
                j(v1)
            end
        end

        return
    end

    disconnectSourceSlot(a1, 6, a1[8])

    v1 = evaluateCompactComputed(a1)
    local v5 = os.clock()
    a1[1] = v5
    local v6 = a1[11]

    if not (if v6 ~= nil then callUserSpace(v6, a1[2], v1) else a1[2] == v1) then
        a1[2] = v1
        a1[3] = v5
        local v7 = a1[12]

        if v7 then
            v7.version = v5
            v7.value = v1
        end
    end
end

local function compactComputedObservers(a1) -- Line: 758; upvalues: u42 (val); types: a1: table
    local v1 = a1[7]

    if v1 == nil then
        a1[7] = (setmetatable(
            {},
            u42
        ))
    end

    return v1
end

local function compactComputedSource(a1)
    -- Line: 767
    -- upvalues: u42 (val), flushCompactComputed (val)
    -- types: a1: table
    local v1 = a1[10]

    if v1 then
        return v1
    end

    local function source(a1_2, a2)
        -- Line: 772
        -- upvalues: a1 (val), u42 (upval), flushCompactComputed (upval)
        -- types: a1_2: function?, a2: boolean?
        local v1

        if a1_2 == nil then
            flushCompactComputed(a1)
            return a1[3]
        end

        if not a2 then
            v1 = a1[7]

            if v1 == nil then
                local v2 = u42
                a1[7] = (setmetatable(
                    {},
                    v2
                ))
            end

            v1[a1_2] = true
        else
            v1 = a1[7]

            if v1 then
                v1[a1_2] = nil
            end
        end

        return 0
    end

    a1[10] = source

    return source
end

local function connectCompactComputedToScope(a1, a2)
    -- Line: 793
    -- upvalues: u42 (val), flushCompactComputed (val), u21 (ref), u22 (ref), u45 (val), u28 (ref)
    -- types: a1: table
    local v1, v2, v3

    if not a2 then
        if a2 == nil and u21 and u22 > 0 then
            v1, v2 = debug.info(4, "sl")
            v3 = ("%*:%*"):format(tostring(v1), (tostring(v2)))

            if u45[v3] == nil then
                u45[v3] = true
                u28((("Signals: a source was read without naming a scope at %*, so nothing re-runs when it changes"):format(v3)))
            end
        end

        return
    end

    v3 = a1[10]

    if not v3 then
        local function source(a1_2, a2)
            -- Line: 772
            -- upvalues: a1 (val), u42 (upval), flushCompactComputed (upval)
            -- types: a1_2: function?, a2: boolean?
            local v1

            if a1_2 == nil then
                flushCompactComputed(a1)
                return a1[3]
            end

            if not a2 then
                v1 = a1[7]

                if v1 == nil then
                    local v2 = u42
                    a1[7] = (setmetatable(
                        {},
                        v2
                    ))
                end

                v1[a1_2] = true
            else
                v1 = a1[7]

                if v1 then
                    v1[a1_2] = nil
                end
            end

            return 0
        end

        a1[10] = source
        v2 = source
    else
        v2 = v3
    end

    v1 = a2(v2)

    if v1 == nil then
        return
    end

    v2 = a1[7]

    if v2 == nil then
        local v4 = u42
        a1[7] = (setmetatable(
            {},
            v4
        ))
    end

    v2[v1] = true
end

local function runCompactCleanup(a1) -- Line: 1004; types: a1: table
    local v1 = a1[5]

    if v1 then
        a1[5] = nil
        local success, result = xpcall(v1, debug.traceback)

        if not success then
            local v2 = a1[10]
            warn((("Signals: effect cleanup errored%*: %*"):format(if not v2 then "" else (" in '%*'"):format(v2), result)))
        end
    end
end

local function runCompactEffect(a1)
    -- Line: 1016
    -- upvalues: u38 (ref), u36 (ref), evaluateWithScope (val), u37 (ref), SignalsEffectCleanup (val)
    -- types: a1: table
    local v1, v2
    local v3 = a1[5]

    if v3 then
        a1[5] = nil
        local success, result = xpcall(v3, debug.traceback)

        if not success then
            v2 = a1[10]
            warn((("Signals: effect cleanup errored%*: %*"):format(if not v2 then "" else (" in '%*'"):format(v2), result)))
        end
    end

    local u30 = a1[7]

    if u30 == nil then
        local u29 = a1[6]

        function u30(a1_2) -- Line: 1021; upvalues: a1 (val), u29 (val); types: a1_2: function
            local v1 = a1[4]

            if v1 == nil then
                a1[4] = a1_2
            elseif v1 ~= a1_2 then
                if type(v1) ~= "function" then
                    v1[a1_2] = true
                else
                    a1[4] = {[v1] = true, [a1_2] = true}
                end
            end

            return u29
        end

        a1[7] = u30
    end

    local u32 = a1[3]

    if not u38 then
        v1 = evaluateWithScope(u32, u30)
    else
        v2 = u36()
        local success_2, result_2 = xpcall(
            function() -- Line: 1031; upvalues: evaluateWithScope (upval), u32 (val), u30 (ref)
                return evaluateWithScope(u32, u30)
            end,
            debug.traceback
        )

        u37(v2, a1[10])

        if not success_2 then
            error(result_2, 0)
        end

        v1 = result_2
    end

    if SignalsEffectCleanup and typeof(v1) == "function" then
        a1[5] = v1

        if bit32.btest(a1[2], 2) then
            v2 = a1[5]

            if v2 then
                a1[5] = nil
                local success_3, result_3 = xpcall(v2, debug.traceback)

                if not success_3 then
                    local v4 = a1[10]
                    warn((("Signals: effect cleanup errored%*: %*"):format(if not v4 then "" else (" in '%*'"):format(v4), result_3)))
                end
            end
        end
    end
end

local function processCompactEffect(a1)
    -- Line: 1050
    -- upvalues: runCompactEffect (val), disconnectSourceSlot (val)
    -- types: a1: table
    if bit32.btest(a1[2], 2) then
        return
    end

    a1[2] = (bit32.band(a1[2], 4294967294))
    local v1 = a1[1]

    if v1 < 0 then
        runCompactEffect(a1)

        a1[1] = (os.clock())

        return
    end

    local v2 = a1[4]
    local v3 = false

    if type(v2) == "function" then
        v3 = v1 < v2()
    elseif v2 ~= nil then
        for i in v2 do
            if v1 < i() then
                v3 = true
                break
            end
        end
    end

    if v3 then
        disconnectSourceSlot(a1, 4, a1[6])
        runCompactEffect(a1)

        a1[1] = (os.clock())

        return
    end

    local v4 = a1[6]

    if type(v2) == "function" then
        v2(v4)
        return
    end

    if v2 ~= nil then
        for j in v2 do
            j(v4)
        end
    end
end

local function enqueueCompactExternal(a1) -- Line: 1089; upvalues: processCompactEffect (val); types: a1: table
    local u1 = false
    local u2 = a1[9]
    local success, result = xpcall(
        function() -- Line: 1092; upvalues: u2 (val), u1 (ref), processCompactEffect (upval), a1 (val)
            u2(function() -- Line: 1093; upvalues: u1 (upval), processCompactEffect (upval), a1 (upval)
                assert(u1, "Signals: scheduleWork must defer effect work")
                processCompactEffect(a1)
            end)
        end,
        debug.traceback
    )
    u1 = true

    if not success then
        a1[2] = (bit32.band(a1[2], 4294967294))
        error(result, 0)
    end
end

local function notifyCompactEffect(a1)
    -- Line: 1105
    -- upvalues: enqueueCompactExternal (val), processCompactEffect (val), schedule (val)
    -- types: a1: table
    if a1[2] == 0 then
        a1[2] = 1

        if a1[9] then
            enqueueCompactExternal(a1)
            return
        end

        local v1 = a1[8]

        if v1 == nil then
            a1[8] = function() -- Line: 1114; upvalues: processCompactEffect (upval), a1 (val)
                processCompactEffect(a1)
            end
        end

        schedule(v1)
    end
end

return {
    createSignal = if not SignalsCompactSignal then
        function(a1, a2, a3, a4)
            -- Line: 207
            -- upvalues: defaultEquals (val), u20 (ref), callUserSpace (val), u42 (val), u21 (ref), u22 (ref), u45 (val)
            -- upvalues: u28 (ref), u38 (ref), u33 (ref), u32 (ref), flush (val), u26 (val)
            -- types: a2: function?, a3: string?, a4: table?
            local u4 = false
            local u5 = 0
            local u6 = nil
            local u7 = nil
            local u9 = if a2 == nil then defaultEquals else a2
            local u14 = if not u20 then nil else {version = 0, name = a3, value = a1}

            local function ensureInitialized()
                -- Line: 222
                -- upvalues: u4 (ref), u6 (ref), a1 (val), callUserSpace (upval), u5 (ref), u7 (ref), u42 (upval)
                -- upvalues: u14 (val)
                if not u4 then
                    u4 = true
                    u6 = if typeof(a1) ~= "function" then a1 else callUserSpace(a1)
                    u5 = os.clock()
                    local v1 = u42
                    u7 = setmetatable(
                        {},
                        v1
                    )

                    if u14 then
                        u14.version = u5
                        u14.value = u6
                        u14.observers = u7
                    end
                end
            end

            local function source(a1, a2)
                -- Line: 236
                -- upvalues: u7 (ref), u5 (ref)
                -- types: a1: function?, a2: boolean?
                if a1 == nil then
                    return u5
                end

                if not a2 then
                    u7[a1] = true
                else
                    u7[a1] = nil
                end

                return 0
            end

            local function connectToScope(a1)
                -- Line: 249
                -- upvalues: source (val), u7 (ref), u21 (upval), u22 (upval), u45 (upval), u28 (upval)
                local v1

                if a1 then
                    v1 = a1(source)

                    if v1 == nil then
                        return
                    end

                    u7[v1] = true

                    return
                end

                if a1 == nil and u21 and u22 > 0 then
                    local v2
                    v1, v2 = debug.info(4, "sl")
                    local v3 = ("%*:%*"):format(tostring(v1), (tostring(v2)))

                    if u45[v3] == nil then
                        u45[v3] = true
                        u28((("Signals: a source was read without naming a scope at %*, so nothing re-runs when it changes"):format(v3)))
                    end
                end
            end

            local function notifyObservers() -- Line: 264; upvalues: u38 (upval), u7 (ref), u33 (upval)
                if not u38 then
                    for i in u7 do
                        i()
                    end
                else
                    local v1 = 0

                    for j in u7 do
                        j()

                        v1 = v1 + 1
                    end

                    u33(v1)
                end

                table.clear(u7)
            end

            local function getter(a1)
                -- Line: 280
                -- upvalues: ensureInitialized (val), source (val), u7 (ref), u21 (upval), u22 (upval), u45 (upval)
                -- upvalues: u28 (upval), u6 (ref)
                local v1
                ensureInitialized()

                if a1 then
                    v1 = a1(source)

                    if v1 ~= nil then
                        u7[v1] = true
                    end
                elseif a1 == nil and u21 and u22 > 0 then
                    local v2
                    v1, v2 = debug.info(4, "sl")
                    local v3 = ("%*:%*"):format(tostring(v1), (tostring(v2)))

                    if u45[v3] == nil then
                        u45[v3] = true
                        u28((("Signals: a source was read without naming a scope at %*, so nothing re-runs when it changes"):format(v3)))
                    end
                end

                return u6
            end

            if u14 then
                u26[getter] = u14
            end

            return getter,
                function(a1)
                    -- Line: 291
                    -- upvalues: ensureInitialized (val), callUserSpace (upval), u6 (ref), u9 (val), u38 (upval)
                    -- upvalues: u32 (upval), u5 (ref), u14 (val), notifyObservers (val), a4 (val), flush (upval)
                    ensureInitialized()

                    local v1 = if typeof(a1) ~= "function" then a1 else callUserSpace(a1, u6)

                    if not callUserSpace(u9, u6, v1) then
                        if u38 then
                            u32()
                        end

                        u5 = os.clock()

                        if u14 then
                            u14.version = u5
                            u14.value = v1
                        end

                        notifyObservers()

                        if a4 == nil or a4.flushOnSet ~= false then
                            flush()
                        end
                    end
                end
        end
    else
        function(a1, a2, a3, a4)
            -- Line: 411
            -- upvalues: u20 (ref), defaultEquals (val), ensureCompactInitialized (val), u42 (val), u21 (ref), u22 (ref)
            -- upvalues: u45 (val), u28 (ref), callUserSpace (val), u38 (ref), u32 (ref), notifyCompactObservers (val)
            -- upvalues: flush (val), u26 (val)
            -- types: a2: function?, a3: string?, a4: table?
            local u6 = if not u20 then nil else {version = 0, name = a3, value = a1}
            local u7 = {}
            local v1 = if a2 == nil then defaultEquals else a2
            u7[1] = false
            u7[2] = nil
            u7[3] = 0
            u7[4] = nil
            u7[5] = a1
            u7[6] = v1
            u7[7] = nil
            u7[8] = a4
            u7[9] = u6

            local function getter(a1)
                -- Line: 430
                -- upvalues: ensureCompactInitialized (upval), u7 (val), u42 (upval), u21 (upval), u22 (upval)
                -- upvalues: u45 (upval), u28 (upval)
                local v1, v2, v3
                ensureCompactInitialized(u7)

                local u4 = u7

                if a1 then
                    v3 = u4[7]

                    if not v3 then
                        local function source(a1, a2)
                            -- Line: 365
                            -- upvalues: u4 (val), u42 (upval)
                            -- types: a1: function?, a2: boolean?
                            local v1

                            if a1 == nil then
                                return u4[3]
                            end

                            if not a2 then
                                v1 = u4[4]

                                if v1 == nil then
                                    local v2 = u42
                                    u4[4] = (setmetatable(
                                        {},
                                        v2
                                    ))
                                end

                                v1[a1] = true
                            else
                                v1 = u4[4]

                                if v1 then
                                    v1[a1] = nil
                                end
                            end

                            return 0
                        end

                        u4[7] = source
                        v2 = source
                    else
                        v2 = v3
                    end

                    v1 = a1(v2)

                    if v1 ~= nil then
                        v2 = u4[4]

                        if v2 == nil then
                            local v4 = u42
                            u4[4] = (setmetatable(
                                {},
                                v4
                            ))
                        end

                        v2[v1] = true
                    end
                elseif a1 == nil and u21 and u22 > 0 then
                    v1, v2 = debug.info(4, "sl")
                    v3 = ("%*:%*"):format(tostring(v1), (tostring(v2)))

                    if u45[v3] == nil then
                        u45[v3] = true
                        u28((("Signals: a source was read without naming a scope at %*, so nothing re-runs when it changes"):format(v3)))
                    end
                end

                return u7[2]
            end

            if u6 then
                u26[getter] = u6
            end

            return getter,
                function(a1)
                    -- Line: 436
                    -- upvalues: ensureCompactInitialized (upval), u7 (val), callUserSpace (upval), u38 (upval)
                    -- upvalues: u32 (upval), u6 (val), notifyCompactObservers (upval), flush (upval)
                    ensureCompactInitialized(u7)

                    local v1 = u7[2]
                    local v2 = if typeof(a1) ~= "function" then a1 else callUserSpace(a1, v1)
                    local v3 = callUserSpace

                    if not v3(u7[6], v1, v2) then
                        if u38 then
                            u32()
                        end

                        u7[2] = v2
                        u7[3] = (os.clock())

                        if u6 then
                            u6.version = u7[3]
                            u6.value = v2
                        end

                        notifyCompactObservers(u7)

                        v3 = u7[8]

                        if v3 == nil or v3.flushOnSet ~= false then
                            flush()
                        end
                    end
                end
        end,
    createComputed = if not SignalsCompactComputed then
        function(a1, a2, a3)
            -- Line: 464
            -- upvalues: defaultEquals (val), u20 (ref), u38 (ref), evaluateWithScope (val), u34 (ref), u35 (ref)
            -- upvalues: u42 (val), callUserSpace (val), u21 (ref), u22 (ref), u45 (val), u28 (ref), u26 (val)
            -- types: a1: function, a2: function?, a3: string?
            local u3 = false
            local u4 = false
            local u5 = 0
            local u6 = 0
            local u7 = nil
            local u8 = nil
            local u9 = nil
            local u11 = if a2 == nil then defaultEquals else a2
            local u15 = if not u20 then nil else {version = 0, name = a3}

            local function notifyObservers() -- Line: 477; upvalues: u9 (ref)
                for i in u9 do
                    i()
                end

                table.clear(u9)
            end

            local function observer() -- Line: 484; upvalues: u4 (ref), u9 (ref)
                if not u4 then
                    u4 = true

                    for i in u9 do
                        i()
                    end

                    table.clear(u9)
                end
            end

            local function scope(a1) -- Line: 491; upvalues: u8 (ref), observer (val); types: a1: function
                u8[a1] = true
                return observer
            end

            local function evaluate()
                -- Line: 496
                -- upvalues: u38 (upval), evaluateWithScope (upval), a1 (val), scope (val), u34 (upval), u35 (upval)
                if not u38 then
                    return evaluateWithScope(a1, scope)
                end

                local v1 = u34()
                local success, result = xpcall(
                    function() -- Line: 501; upvalues: evaluateWithScope (upval), a1 (upval), scope (upval)
                        return evaluateWithScope(a1, scope)
                    end,
                    debug.traceback
                )

                u35(v1)

                if not success then
                    error(result, 0)
                end

                return result
            end

            local function ensureInitialized()
                -- Line: 511
                -- upvalues: u3 (ref), u9 (ref), u42 (upval), u8 (ref), u7 (ref), evaluate (val), u6 (ref), u5 (ref)
                -- upvalues: u15 (val)
                if not u3 then
                    u3 = true
                    local v1 = u42
                    u9 = setmetatable(
                        {},
                        v1
                    )
                    u8 = {}
                    u7 = evaluate()
                    u6 = os.clock()
                    u5 = u6

                    if u15 then
                        u15.version = u6
                        u15.value = u7
                    end
                end
            end

            local function disconnectSources() -- Line: 526; upvalues: u8 (ref), observer (val)
                for i in u8 do
                    i(observer, true)
                end

                table.clear(u8)
            end

            local function flushNotifications()
                -- Line: 533
                -- upvalues: u4 (ref), u8 (ref), u6 (ref), observer (val), evaluate (val), callUserSpace (upval)
                -- upvalues: u11 (val), u7 (ref), u5 (ref), u15 (val)
                if u4 then
                    local v1, v2
                    u4 = false

                    for i in u8 do
                        v1 = i()

                        if u6 < v1 then
                            for j in u8 do
                                j(observer, true)
                            end

                            table.clear(u8)

                            v2 = evaluate()
                            u6 = os.clock()

                            if not callUserSpace(u11, u7, v2) then
                                u5 = u6

                                if u15 then
                                    u15.version = u6
                                    u15.value = v2
                                end
                            end

                            return
                        end
                    end

                    for k in u8 do
                        k(observer)
                    end
                end
            end

            local function source(a1, a2)
                -- Line: 559
                -- upvalues: u9 (ref), flushNotifications (val), u5 (ref)
                -- types: a1: function?, a2: boolean?
                if a1 == nil then
                    flushNotifications()
                    return u5
                end

                if not a2 then
                    u9[a1] = true
                else
                    u9[a1] = nil
                end

                return 0
            end

            local function connectToScope(a1)
                -- Line: 573
                -- upvalues: source (val), u9 (ref), u21 (upval), u22 (upval), u45 (upval), u28 (upval)
                local v1

                if a1 then
                    v1 = a1(source)

                    if v1 == nil then
                        return
                    end

                    u9[v1] = true

                    return
                end

                if a1 == nil and u21 and u22 > 0 then
                    local v2
                    v1, v2 = debug.info(4, "sl")
                    local v3 = ("%*:%*"):format(tostring(v1), (tostring(v2)))

                    if u45[v3] == nil then
                        u45[v3] = true
                        u28((("Signals: a source was read without naming a scope at %*, so nothing re-runs when it changes"):format(v3)))
                    end
                end
            end

            local function getter(a1)
                -- Line: 588
                -- upvalues: ensureInitialized (val), flushNotifications (val), source (val), u9 (ref), u21 (upval)
                -- upvalues: u22 (upval), u45 (upval), u28 (upval), u7 (ref)
                local v1
                ensureInitialized()
                flushNotifications()

                if a1 then
                    v1 = a1(source)

                    if v1 ~= nil then
                        u9[v1] = true
                    end
                elseif a1 == nil and u21 and u22 > 0 then
                    local v2
                    v1, v2 = debug.info(4, "sl")
                    local v3 = ("%*:%*"):format(tostring(v1), (tostring(v2)))

                    if u45[v3] == nil then
                        u45[v3] = true
                        u28((("Signals: a source was read without naming a scope at %*, so nothing re-runs when it changes"):format(v3)))
                    end
                end

                return u7
            end

            if u15 then
                u26[getter] = u15
            end

            return getter
        end
    else
        function(a1, a2, a3)
            -- Line: 804
            -- upvalues: u20 (ref), evaluateCompactComputed (val), flushCompactComputed (val), u42 (val), u21 (ref)
            -- upvalues: u22 (ref), u45 (val), u28 (ref), u26 (val)
            -- types: a1: function, a2: function?, a3: string?
            local v1 = if not u20 then nil else {version = 0, name = a3}
            local u38 = if a2 ~= nil or v1 ~= nil then
                {-1, nil, 0, false, a1, nil, nil, nil, nil, nil, a2, v1}
            else
                {-1, nil, 0, false, a1, nil, nil, nil, nil, nil}

            local function getter(a1)
                -- Line: 813
                -- upvalues: u38 (ref), evaluateCompactComputed (upval), flushCompactComputed (upval), u42 (upval)
                -- upvalues: u21 (upval), u22 (upval), u45 (upval), u28 (upval)
                local v1, v2, v3
                local v4 = u38[1]

                if v4 < 0 then
                    v4 = u38

                    if v4[1] < 0 then
                        v4[1] = 0
                        v1 = evaluateCompactComputed(v4)
                        v2 = os.clock()
                        v4[2] = v1
                        v4[1] = v2
                        v4[3] = v2
                        v3 = v4[12]

                        if v3 then
                            v3.version = v2
                            v3.value = v1
                        end
                    end
                elseif u38[4] then
                    flushCompactComputed(u38)
                end

                if a1 then
                    v1 = u38[10]

                    if not v1 then
                        local u23 = u38
                        v3 = u23[10]

                        if not v3 then
                            local function source(a1, a2)
                                -- Line: 772
                                -- upvalues: u23 (val), u42 (upval), flushCompactComputed (upval)
                                -- types: a1: function?, a2: boolean?
                                local v1

                                if a1 == nil then
                                    flushCompactComputed(u23)
                                    return u23[3]
                                end

                                if not a2 then
                                    v1 = u23[7]

                                    if v1 == nil then
                                        local v2 = u42
                                        u23[7] = (setmetatable(
                                            {},
                                            v2
                                        ))
                                    end

                                    v1[a1] = true
                                else
                                    v1 = u23[7]

                                    if v1 then
                                        v1[a1] = nil
                                    end
                                end

                                return 0
                            end

                            u23[10] = source
                            v1 = source
                        else
                            v1 = v3
                        end
                    end

                    v4 = a1(v1)

                    if v4 ~= nil then
                        v1 = u38[7]

                        if not v1 then
                            v2 = u38
                            v1 = v2[7]

                            if v1 == nil then
                                local v5 = u42
                                v2[7] = (setmetatable(
                                    {},
                                    v5
                                ))
                            end
                        end

                        v1[v4] = true
                    end
                elseif a1 == nil and u21 and u22 > 0 and u21 and u22 > 0 then
                    v1, v2 = debug.info(4, "sl")
                    v3 = ("%*:%*"):format(tostring(v1), (tostring(v2)))

                    if u45[v3] == nil then
                        u45[v3] = true
                        u28((("Signals: a source was read without naming a scope at %*, so nothing re-runs when it changes"):format(v3)))
                    end
                end

                return u38[2]
            end

            if v1 then
                u26[getter] = v1
            end

            return getter
        end,
    createEffect = if not SignalsCompactEffect then
        function(a1, a2, a3)
            -- Line: 844
            -- upvalues: u38 (ref), u36 (ref), evaluateWithScope (val), u37 (ref), SignalsEffectCleanup (val)
            -- upvalues: schedule (val)
            -- types: a1: function, a2: function?, a3: string?
            local u3 = false
            local u4 = false
            local u5 = false
            local u6 = 0
            local u7 = nil
            local u8 = {}
            local observer = nil

            local function runCleanup() -- Line: 859; upvalues: u7 (ref), a3 (val)
                if u7 then
                    local v1 = u7
                    u7 = nil
                    local success, result = xpcall(v1, debug.traceback)

                    if not success then
                        warn((("Signals: effect cleanup errored%*: %*"):format(if not a3 then "" else (" in '%*'"):format(a3), result)))
                    end
                end
            end

            local function disconnectSources() -- Line: 872; upvalues: u8 (val), observer (ref)
                for i in u8 do
                    i(observer, true)
                end

                table.clear(u8)
            end

            local function dispose() -- Line: 879; upvalues: u5 (ref), u7 (ref), a3 (val), u8 (val), observer (ref)
                u5 = true

                if u7 then
                    local v1 = u7
                    u7 = nil
                    local success, result = xpcall(v1, debug.traceback)

                    if not success then
                        warn((("Signals: effect cleanup errored%*: %*"):format(if not a3 then "" else (" in '%*'"):format(a3), result)))
                    end
                end

                for i in u8 do
                    i(observer, true)
                end

                table.clear(u8)
            end

            local function scope(a1) -- Line: 885; upvalues: u8 (val), observer (ref); types: a1: function
                u8[a1] = true
                return observer
            end

            local function runEffect()
                -- Line: 890
                -- upvalues: u7 (ref), a3 (val), u38 (upval), u36 (upval), evaluateWithScope (upval), a1 (val)
                -- upvalues: scope (val), u37 (upval), SignalsEffectCleanup (upval), u5 (ref)
                local v1, v2

                if u7 then
                    v1 = u7
                    u7 = nil
                    local success, result = xpcall(v1, debug.traceback)

                    if not success then
                        warn((("Signals: effect cleanup errored%*: %*"):format(if not a3 then "" else (" in '%*'"):format(a3), result)))
                    end
                end

                if not u38 then
                    v1 = evaluateWithScope(a1, scope)
                else
                    v2 = u36()
                    local success_2, result_2 = xpcall(
                        function() -- Line: 895; upvalues: evaluateWithScope (upval), a1 (upval), scope (upval)
                            return evaluateWithScope(a1, scope)
                        end,
                        debug.traceback
                    )

                    u37(v2, a3)

                    if not success_2 then
                        error(result_2, 0)
                    end

                    v1 = result_2
                end

                if SignalsEffectCleanup and typeof(v1) == "function" then
                    u7 = v1

                    if u5 and u7 then
                        v2 = u7
                        u7 = nil
                        local success_3, result_3 = xpcall(v2, debug.traceback)

                        if not success_3 then
                            warn((("Signals: effect cleanup errored%*: %*"):format(if not a3 then "" else (" in '%*'"):format(a3), result_3)))
                        end
                    end
                end
            end

            local processNotification = nil

            local function enqueueExternal() -- Line: 919; upvalues: a2 (val), processNotification (ref), u4 (ref)
                local u0 = false
                local success, result = xpcall(
                    function() -- Line: 921; upvalues: a2 (upval), u0 (ref), processNotification (upval)
                        a2(function() -- Line: 922; upvalues: u0 (upval), processNotification (upval)
                            assert(u0, "Signals: scheduleWork must defer effect work")
                            processNotification()
                        end)
                    end,
                    debug.traceback
                )
                u0 = true

                if not success then
                    u4 = false
                    error(result, 0)
                end
            end

            function processNotification()
                -- Line: 934
                -- upvalues: u5 (ref), u4 (ref), u3 (ref), runEffect (val), u6 (ref), u8 (val), observer (ref)
                local v1

                if u5 then
                    return
                end

                u4 = false

                if not u3 then
                    runEffect()

                    u6 = os.clock()
                    u3 = true

                    return
                end

                for i in u8 do
                    v1 = i()

                    if u6 < v1 then
                        for j in u8 do
                            j(observer, true)
                        end

                        table.clear(u8)
                        runEffect()

                        u6 = os.clock()

                        return
                    end
                end

                for k in u8 do
                    k(observer)
                end
            end

            function observer()
                -- Line: 961
                -- upvalues: u5 (ref), u4 (ref), a2 (val), processNotification (ref), schedule (upval)
                if not u5 and not u4 then
                    u4 = true

                    if a2 then
                        local u4_2 = false
                        local success, result = xpcall(
                            function() -- Line: 921; upvalues: a2 (upval), u4_2 (ref), processNotification (upval)
                                a2(function() -- Line: 922; upvalues: u4_2 (upval), processNotification (upval)
                                    assert(u4_2, "Signals: scheduleWork must defer effect work")
                                    processNotification()
                                end)
                            end,
                            debug.traceback
                        )
                        u4_2 = true

                        if not success then
                            u4 = false
                            error(result, 0)
                        end

                        return
                    end

                    schedule(processNotification)
                end
            end

            if not a2 then
                runEffect()

                u6 = (os.clock())
                u3 = true
            else
                u4 = true
                local u20 = false
                local success, result = xpcall(
                    function() -- Line: 921; upvalues: a2 (val), u20 (ref), processNotification (ref)
                        a2(function() -- Line: 922; upvalues: u20 (upval), processNotification (upval)
                            assert(u20, "Signals: scheduleWork must defer effect work")
                            processNotification()
                        end)
                    end,
                    debug.traceback
                )
                u20 = true

                if not success then
                    u4 = false
                    error(result, 0)
                end
            end

            return dispose
        end
    else
        function(a1, a2, a3)
            -- Line: 1124
            -- upvalues: notifyCompactEffect (val), disconnectSourceSlot (val), enqueueCompactExternal (val)
            -- upvalues: runCompactEffect (val)
            -- types: a1: function, a2: function?, a3: string?
            local u28 = if a2 ~= nil or a3 ~= nil then
                {-1, 0, a1, nil, nil, nil, nil, nil, a2, a3}
            else
                {-1, 0, a1, nil, nil, nil, nil, nil}

            local function obs() -- Line: 1136; upvalues: notifyCompactEffect (upval), u28 (ref)
                notifyCompactEffect(u28)
            end

            u28[6] = obs

            if not a2 then
                runCompactEffect(u28)

                u28[1] = (os.clock())
            else
                u28[2] = 1
                enqueueCompactExternal(u28)
            end

            return function() -- Line: 1141; upvalues: u28 (ref), disconnectSourceSlot (upval), obs (val)
                u28[2] = (bit32.bor(u28[2], 2))
                local v1 = u28
                local v2 = v1[5]

                if v2 then
                    v1[5] = nil
                    local success, result = xpcall(v2, debug.traceback)

                    if not success then
                        local v3 = v1[10]
                        warn((("Signals: effect cleanup errored%*: %*"):format(if not v3 then "" else (" in '%*'"):format(v3), result)))
                    end
                end

                disconnectSourceSlot(u28, 4, obs)
            end
        end,
    configure = function(a1) -- Line: 64; upvalues: u20 (ref), u21 (ref), u28 (ref); types: a1: table
        if a1.showInternals ~= nil then
            u20 = a1.showInternals
        end

        if a1.warnScopelessReads ~= nil then
            u21 = a1.warnScopelessReads
        end

        if a1.report ~= nil then
            u28 = a1.report
        end
    end,
    getDebugState = function(a1) -- Line: 57; upvalues: u26 (val)
        return u26[a1]
    end,
    setHooks = function(a1)
        -- Line: 106
        -- upvalues: u38 (ref), u32 (ref), noop (val), u33 (ref), u34 (ref), noopReturningZero (val), u35 (ref)
        -- upvalues: u36 (ref), u37 (ref)
        -- types: a1: table?
        local v1
        u38 = next(
            if a1 == nil then {} else a1
        ) ~= nil
        u32 = v1.onSignalSet or noop
        u33 = v1.onSignalNotify or noop
        u34 = v1.beginComputedEval or noopReturningZero
        u35 = v1.endComputedEval or noop
        u36 = v1.beginEffectRun or noopReturningZero
        u37 = v1.endEffectRun or noop
    end,
    isCallable = function(a1) -- Line: 146
        if type(a1) == "function" then
            return true
        end

        if type(a1) ~= "table" then
            return false
        end

        local v1 = getmetatable(a1)
        local v2 = false

        if type(v1) == "table" then
            v2 = typeof(v1.__call) == "function"
        end

        return v2
    end,
}