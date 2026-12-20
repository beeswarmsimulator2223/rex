-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiCoreSystem.SduiCoreSystem.SduiInstrumentation
-- Decompile time: 10.37 ms

local SduiCoreSystem = script:FindFirstAncestor("SduiCoreSystem")
local Parent = SduiCoreSystem.Parent
local DiscoveryAppLaunchTracker = require(Parent.AppLaunchTracker).DiscoveryAppLaunchTracker

require(SduiCoreSystem.SduiBuilderTypes)

local SduiErrors = require(SduiCoreSystem.SduiErrors)
local v1 = game:DefineFastInt("DiscoverySduiInstrumentationHundredthsPercent", 0)
local u26 = math.random(10000) <= v1
local u27 = {}
u27.__index = u27

function u27.new(a1, a2) -- Line: 43; upvalues: u26 (val), u27 (val); types: a1: number?, a2: boolean?
    local v1 = {
        startTime = 0,
        openTimerCount = 0,
        isFlushScheduled = false,
        openTimers = {},
        closedTimers = {},
        flushDelay = a1 or 0.1,
        enabled = a2 or u26,
    }
    setmetatable(v1, u27)

    return v1
end

function u27.startTimerFlow(a1, a2) -- Line: 57; types: a2: string
    if not a1.enabled then
        return
    end

    local v1 = 1000 * os.clock()

    if a1.openTimerCount == 0 then
        a1.startTime = v1
    end

    a1.openTimerCount = a1.openTimerCount + 1
    local v2 = a1.openTimers[a2]

    if not v2 then
        a1.openTimers[a2] = {failed = 0, count = 1, openCount = 1, startTime = v1}
        return
    end

    if v2.openCount == 0 then
        v2.startTime = v1
    end

    v2.count = v2.count + 1
    v2.openCount = v2.openCount + 1
end

function u27.stopTimerFlow(a1, a2, a3, a4)
    -- Line: 90
    -- upvalues: SduiErrors (val), DiscoveryAppLaunchTracker (val)
    -- types: a2: string, a4: boolean?
    if not a1.enabled then
        return
    end

    a1.openTimerCount = a1.openTimerCount - 1
    local v1 = a1.openTimers[a2]

    if not v1 then
        a3.dependencies.logger.reportError(
            SduiErrors.SduiErrorType.NilInstrumentationTimer,
            {message = "Failed to find timer when calling stopTimer", name = a2},
            a3.appPage
        )
        return
    end

    if a4 then
        v1.failed = v1.failed + 1
    end

    v1.openCount = v1.openCount - 1

    if v1.openCount == 0 then
        local v2 = 1000 * os.clock()
        a1:aggregateClosedTimer(a2, v1.count, v1.failed, v2 - v1.startTime)

        a1.openTimers[a2] = nil

        if a1.openTimerCount == 0 then
            a1:scheduleFlush(a3)

            local v3 = v2 - a1.startTime

            if DiscoveryAppLaunchTracker.isEnabled() and DiscoveryAppLaunchTracker.default then
                DiscoveryAppLaunchTracker.default:trackSduiDuration(v3)
            end
        elseif a1.openTimerCount < 1 then
            a3.dependencies.logger.reportError(
                SduiErrors.SduiErrorType.ImbalancedStartStopTimer,
                {
                    name = a2,
                    message = ("Negative timer count when stopping timer %*"):format(a1.openTimerCount),
                },
                a3.appPage
            )
        end
    end
end

function u27:aggregateClosedTimer(a2, a3, a4, a5) -- Line: 137; types: a2: string, a3: number, a4: number, a5: number
    local v1 = self.closedTimers[a2]

    if not v1 then
        self.closedTimers[a2] = {failed = a4, count = a3, durationMs = a5}
        return
    end

    v1.failed = v1.failed + a4
    v1.count = v1.count + a3
    v1.durationMs = v1.durationMs + a5
end

function u27:scheduleFlush(a2) -- Line: 158
    if self.enabled and not self.isFlushScheduled then
        task.delay(
            self.flushDelay,
            function() -- Line: 160; upvalues: self (val), a2 (val)
                self.isFlushScheduled = false
                self:reportTimers(a2)
            end
        )

        self.isFlushScheduled = true
    end
end

function u27:reportTimers(a2) -- Line: 168
    if self.enabled then
        a2.dependencies.logger.reportTimers(self.closedTimers, a2.appPage)

        self.closedTimers = {}
    end
end

return u27