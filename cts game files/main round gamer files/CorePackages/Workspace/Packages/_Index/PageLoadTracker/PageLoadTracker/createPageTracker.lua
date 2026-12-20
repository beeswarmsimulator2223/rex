-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.PageLoadTracker.PageLoadTracker.createPageTracker
-- Decompile time: 6.30 ms

local recordMilestone = require(script.Parent.recordMilestone)
local PageLoadConfig = require(script.Parent.PageLoadConfig)

require(script.Parent.PageLoadTypes)

local Signal = (require(script.Parent.Parent.AppCommonLib)).Signal
local SharedFlags = require(script.Parent.Parent.SharedFlags)
local isElementContentful = require(script.Parent.isElementContentful)
local IDLE_TIMEOUT_SECONDS = PageLoadConfig.IDLE_TIMEOUT_SECONDS

local function getGuiObjectArea(a1) -- Line: 30; types: a1: userdata
    return a1.AbsoluteSize.X * a1.AbsoluteSize.Y
end

return function()
    -- Line: 34
    -- upvalues: Signal (val), SharedFlags (val), IDLE_TIMEOUT_SECONDS (val), recordMilestone (val)
    -- upvalues: isElementContentful (val)
    return {
        pageName = "",
        startTime = 0,
        lastActivityTime = 0,
        isActive = false,
        numLoads = 0,
        onCompleteSignal = Signal.new(),
        sentMilestones = {},
        start = function(a1, a2)
            -- Line: 46
            -- upvalues: SharedFlags (upval), IDLE_TIMEOUT_SECONDS (upval)
            -- types: a1: table, a2: string
            if a1.isActive then
                return
            end

            a1.pageName = a2 or "UnknownPage"
            a1.startTime = os.clock()
            a1.lastActivityTime = a1.startTime
            a1.isActive = true
            a1.numLoads = a1.numLoads + 1
            a1.sentMilestones = {}

            if SharedFlags.FFlagLuaAppEnableContentfulPaintTracking then
                if not SharedFlags.FFlagLuaAppLCPTimingFix then
                    a1.LCPCandidate = {guiArea = 0, timestamp = 0}
                else
                    a1.LCPCandidate = {guiArea = 0, timestamp = a1.startTime}
                end
            end

            a1.timeoutThread = task.delay(
                IDLE_TIMEOUT_SECONDS,
                function() -- Line: 71; upvalues: a1 (val)
                    a1:complete()
                end
            )
        end,
        logMilestone = function(self) -- Line: 76; upvalues: IDLE_TIMEOUT_SECONDS (upval)
            if not self.isActive then
                return
            end

            self.lastActivityTime = os.clock()

            if self.timeoutThread then
                task.cancel(self.timeoutThread)
            end

            self.timeoutThread = task.delay(
                IDLE_TIMEOUT_SECONDS,
                function() -- Line: 89; upvalues: self (val)
                    self:complete()
                end
            )
        end,
        sendMilestone = function(self, a2, a3)
            -- Line: 94
            -- upvalues: SharedFlags (upval), recordMilestone (upval)
            -- types: self: table, a2: string, a3: number?
            local v1 = if not SharedFlags.FFlagLuaAppEnableContentfulPaintTracking then
                (os.clock() - self.startTime) * 1000
            else
                ((a3 or os.clock()) - self.startTime) * 1000

            if SharedFlags.FFlagLuaAppEnableMilestoneDeduplication then
                if self.sentMilestones[a2] then
                    return
                end

                self.sentMilestones[a2] = true
            end

            local v2 = {
                app_page_name = self.pageName,
                milestone_name = a2,
                time_from_start = v1,
                first_load = self.numLoads == 1,
            }
            recordMilestone(v2)
        end,
        onComponentAdded = function(a1, a2)
            -- Line: 116
            -- upvalues: SharedFlags (upval), isElementContentful (upval)
            -- types: a1: table, a2: userdata
            if not a1.isActive then
                return
            end

            if SharedFlags.FFlagLuaAppEnableContentfulPaintTracking and isElementContentful(a2) then
                local v1 = a2.AbsoluteSize.X * a2.AbsoluteSize.Y

                if a1.LCPCandidate.guiArea < v1 then
                    a1:sendMilestone("first_contentful_paint")

                    a1.LCPCandidate = {guiArea = v1, timestamp = os.clock()}
                end
            end

            a1:logMilestone()
        end,
        stop = function(a1) -- Line: 135; upvalues: SharedFlags (upval)
            if not a1.isActive then
                return
            end

            if a1.timeoutThread then
                task.cancel(a1.timeoutThread)

                a1.timeoutThread = nil
            end

            a1.isActive = false

            if SharedFlags.FFlagPageLoadAllowImprovedDisconnectTiming then
                a1.onCompleteSignal:fire()
            end
        end,
        complete = function(self) -- Line: 151; upvalues: SharedFlags (upval), recordMilestone (upval)
            if not self.isActive then
                return
            end

            if not SharedFlags.FFlagLuaAppEnableContentfulPaintTracking then
                self.isActive = false
            end

            self.timeoutThread = nil

            if not SharedFlags.FFlagLuaAppEnableContentfulPaintTracking then
                local v1 = {
                    milestone_name = "initial_viewport_loaded",
                    app_page_name = self.pageName,
                    time_from_start = (self.lastActivityTime - self.startTime) * 1000,
                    first_load = self.numLoads == 1,
                }
                recordMilestone(v1)
            else
                self:sendMilestone("initial_viewport_loaded", self.lastActivityTime)

                if not SharedFlags.FFlagLuaAppLCPTimingFix or 0 < self.LCPCandidate.guiArea then
                    self:sendMilestone("largest_contentful_paint", self.LCPCandidate.timestamp)
                end
            end

            if SharedFlags.FFlagPageLoadAllowImprovedDisconnectTiming then
                self.onCompleteSignal:fire()
            end
        end,
    }
end