-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AppLaunchTracker.AppLaunchTracker.RoduxPerfTracker
-- Decompile time: 9.85 ms

require(script.Parent.AppLaunchTrackerTypes)

local u5 = {__className = "Devtools"}
u5.__index = u5

local function createTable() -- Line: 43
    return (table.create(100))
end

function u5.new(a1, a2, a3) -- Line: 48; upvalues: u5 (val); types: a1: boolean, a2: boolean, a3: boolean?
    return (setmetatable(
        {
            shouldTrack = false,
            flushCount = 0,
            totalFlushTimeMs = 0,
            reduceCount = 0,
            totalReduceTimeMs = 0,
            maxListenerCount = 0,
            totalThunkTimeMs = 0,
            thunkCount = 0,
            reportTopAction = a1,
            reportTopThunk = a2,
            startImmediately = a3,
            actionCounts = if not a1 then nil else table.create(100),
            actionTotalTimes = if not a1 then nil else table.create(100),
            thunkCounts = if not a2 then nil else table.create(100),
            thunkTotalTimes = if not a2 then nil else table.create(100),
        },
        u5
    ))
end

function u5._hookIntoStore(a1, a2) -- Line: 80
    a1.store = a2
    a1.originalReducer = a2._reducer
    a1.originalFlushHandler = a2._flushHandler

    if a1.startImmediately then
        a1:startTracking()
    end
end

function u5:trackingReducer(a2, a3) -- Line: 90
    assert(self.originalReducer, "self.originalReducer must exist")

    local v1 = os.clock()
    local v2 = self.originalReducer(a2, a3)
    local v3 = (os.clock() - v1) * 1000
    self.totalReduceTimeMs = self.totalReduceTimeMs + v3
    self.reduceCount = self.reduceCount + 1

    if self.reportTopAction and self.actionCounts and self.actionTotalTimes then
        local type = a3.type or tostring(a3)

        if type then
            local v4 = (self.actionCounts[type] or 0) + 1
            self.actionCounts[type] = v4
            local v5 = (self.actionTotalTimes[type] or 0) + v3
            self.actionTotalTimes[type] = v5
        end
    end

    return v2
end

function u5:trackingFlush(...) -- Line: 115
    local v1 = os.clock()
    self.originalFlushHandler(...)

    self.totalFlushTimeMs = self.totalFlushTimeMs + (os.clock() - v1) * 1000
    self.flushCount = self.flushCount + 1
    local v2 = #self.store.changed._listeners

    if self.maxListenerCount < v2 then
        self.maxListenerCount = v2
    end
end

function u5:startTracking() -- Line: 130
    function self.store._flushHandler(...) -- Line: 131; upvalues: self (val)
        return self:trackingFlush(...)
    end

    function self.store._reducer(...) -- Line: 134; upvalues: self (val)
        return self:trackingReducer(...)
    end

    self.shouldTrack = true
end

function u5.stopTracking(a1) -- Line: 140
    if a1.shouldTrack then
        a1.shouldTrack = false
        a1.store._flushHandler = a1.originalFlushHandler
        a1.store._reducer = a1.originalReducer
    end
end

function u5.clear(a1) -- Line: 148
    a1.flushCount = 0
    a1.totalFlushTimeMs = 0
    a1.reduceCount = 0
    a1.totalReduceTimeMs = 0
    a1.maxListenerCount = 0
    a1.totalThunkTimeMs = 0
    a1.thunkCount = 0

    if a1.reportTopAction then
        a1.actionCounts = table.create(100)
        a1.actionTotalTimes = table.create(100)
    end

    if a1.reportTopThunk then
        a1.thunkCounts = table.create(100)
        a1.thunkTotalTimes = table.create(100)
    end
end

local function getRelevantLineFromTrace(a1) -- Line: 167; types: a1: string
    local v1
    local v2 = string.split(a1, "\n")
    local v3 = #v2

    for i = 3, v3 do
        v1 = v2[i]

        if not string.find(v1, "AppLaunchTracker")
            and not string.find(v1, "_Index.Rodux")
            and not string.find(v1, "_Index.RoactRodux")
            and not string.find(v1, "_Index.Promise")
            and not string.find(v1, ".RoactRodux") then
            return v1
        end
    end

    return nil
end

local function getThunkName(a1) -- Line: 184; upvalues: getRelevantLineFromTrace (val)
    local v1 = getRelevantLineFromTrace(debug.traceback())

    if v1 then
        return v1
    end

    return debug.info(a1, "slf")
end

function u5.makeThunkMiddleware(a1, a2) -- Line: 192; upvalues: getRelevantLineFromTrace (val)
    local function tracebackReporter(a1) -- Line: 193
        return debug.traceback(a1)
    end

    return function(a1_2, a2_2)
        -- Line: 196
        -- upvalues: a1 (val), a2 (val), getRelevantLineFromTrace (upval), tracebackReporter (val)
        return function(a1_3)
            -- Line: 197
            -- upvalues: a1 (upval), a2_2 (val), a2 (upval), getRelevantLineFromTrace (upval), tracebackReporter (upval)
            -- upvalues: a1_2 (val)
            if typeof(a1_3) ~= "function" then
                return a1_2(a1_3)
            end

            local v1 = tracebackReporter
            local success, result = xpcall(
                function()
                    -- Line: 199
                    -- upvalues: a1 (upval), a1_3 (val), a2_2 (upval), a2 (upval), getRelevantLineFromTrace (upval)
                    if not a1.shouldTrack then
                        return a1_3(a2_2, a2)
                    end

                    local v1 = os.clock()
                    local v2 = a1_3(a2_2, a2)
                    local v3 = (os.clock() - v1) * 1000
                    local v4 = a1
                    v4.totalThunkTimeMs = v4.totalThunkTimeMs + v3
                    v4 = a1
                    v4.thunkCount = v4.thunkCount + 1

                    if a1.reportTopThunk and a1.thunkCounts and a1.thunkTotalTimes then
                        local v5 = getRelevantLineFromTrace(debug.traceback())
                        v4 = if not v5 then debug.info(a1_3, "slf") else v5
                        local v6 = (a1.thunkCounts[v4] or 0) + 1
                        a1.thunkCounts[v4] = v6
                        v5 = (a1.thunkTotalTimes[v4] or 0) + v3
                        a1.thunkTotalTimes[v4] = v5
                    end

                    return v2
                end,
                v1
            )

            if success then
                return result
            end

            a2_2._errorReporter.reportReducerError(
                a2_2:getState(),
                a1_3,
                {message = "Caught error in thunk", thrownValue = result}
            )

            return nil
        end
    end
end

local function getTopValue(a1) -- Line: 243; types: a1: table
    local v1 = nil
    local v2 = nil

    for i, j in a1 do
        if (v1 or -1) < j then
            v1 = j
            v2 = i
        end
    end

    return v2, v1
end

local function fixThunkName(a1) -- Line: 255; types: a1: string
    return (a1:gsub("CoreGui.RobloxGui.Modules.", "")):gsub("CorePackages.Workspace.Packages._Workspace.", "")
end

function u5.getStats(a1) -- Line: 259
    local v1, v2
    local v3 = nil
    local v4 = nil
    local v5 = nil
    local v6 = nil
    local v7 = nil
    local v8 = nil

    if a1.reportTopAction and a1.actionCounts and a1.actionTotalTimes then
        v1 = nil
        v2 = nil

        for i, j in a1.actionTotalTimes do
            if (v1 or -1) < j then
                v1 = j
                v2 = i
            end
        end

        v3 = v2
        v4 = v1

        if v3 then
            v5 = a1.actionCounts[v3]
        end
    end

    if a1.reportTopThunk and a1.thunkCounts and a1.thunkTotalTimes then
        v1 = nil
        v2 = nil

        for k, n in a1.thunkTotalTimes do
            if (v1 or -1) < n then
                v1 = n
                v2 = k
            end
        end

        v6 = v2
        v7 = v1

        if v6 then
            v8 = a1.thunkCounts[v6]
            v6 = (v6:gsub("CoreGui.RobloxGui.Modules.", "")):gsub("CorePackages.Workspace.Packages._Workspace.", "")
        end
    end

    return {
        flushCount = a1.flushCount,
        totalFlushTimeMs = a1.totalFlushTimeMs,
        reduceCount = a1.reduceCount,
        totalReduceTimeMs = a1.totalReduceTimeMs,
        maxListenerCount = a1.maxListenerCount,
        totalThunkTimeMs = a1.totalThunkTimeMs,
        thunkCount = a1.thunkCount,
        topActionName = v3,
        topActionDurationMs = v4,
        topActionCount = v5,
        topThunkName = v6,
        topThunkDurationMs = v7,
        topThunkCount = v8,
    }
end

return u5