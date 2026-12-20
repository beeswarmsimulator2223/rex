-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedUtilities.SduiSharedUtilities.SduiSurfaceLoadTimeTracker
-- Decompile time: 9.05 ms

local SduiSharedUtilities = script:FindFirstAncestor("SduiSharedUtilities")
local Parent = SduiSharedUtilities.Parent
local SduiLoadTimer = require(SduiSharedUtilities.SduiLoadTimer)
local TimeToInteractiveTracker = require(Parent.TimeToInteractiveTracker).TimeToInteractiveTracker

require(SduiSharedUtilities.SduiPageAnalytics)

local getSduiClientPageScope = (require(Parent.SduiCoreSystem)).getSduiClientPageScope
local FFlagEDPTTIParityDefinitions = (require(Parent.SharedFlags)).FFlagEDPTTIParityDefinitions
local Milestone = TimeToInteractiveTracker.Milestone

return {
    SURFACE_LOAD_TIME_PAGE_SCOPE_KEY = "__sduiSurfaceLoadTimeTracker",
    createLoadTimerWithSurfaceLoadTime = function(a1, a2, a3)
        -- Line: 55
        -- upvalues: FFlagEDPTTIParityDefinitions (val), SduiLoadTimer (val), TimeToInteractiveTracker (val)
        -- upvalues: Milestone (val), getSduiClientPageScope (val)
        -- types: a1: string, a2: table, a3: function?
        local eventName = a2.eventName
        local u6 = a2.manualSurfaceReady == true
        local u11 = FFlagEDPTTIParityDefinitions

        if u11 then
            u11 = a2.manualFunctionallyReady == true
        end

        local v1 = SduiLoadTimer.createLoadTimer(a1, a3)
        local u21 = false
        local u22 = {}

        local function ensureStarted()
            -- Line: 90
            -- upvalues: u21 (ref), TimeToInteractiveTracker (upval), eventName (val), a2 (val)
            if not u21 then
                u21 = true
                TimeToInteractiveTracker.trackStart(eventName, true)

                if a2.metadata then
                    TimeToInteractiveTracker.updateMetadata(eventName, a2.metadata)
                end
            end
        end

        local logUiRequestSent = v1.logUiRequestSent

        function v1.logUiRequestSent()
            -- Line: 107
            -- upvalues: logUiRequestSent (val), u21 (ref), TimeToInteractiveTracker (upval), eventName (val), a2 (val)
            -- upvalues: Milestone (upval), u22 (val)
            logUiRequestSent()

            if not u21 then
                u21 = true
                TimeToInteractiveTracker.trackStart(eventName, true)

                if a2.metadata then
                    TimeToInteractiveTracker.updateMetadata(eventName, a2.metadata)
                end
            end

            local Name = Milestone.PrimaryDataStarted.Name

            if not u22[Name] then
                u22[Name] = true
                TimeToInteractiveTracker.trackMilestone(eventName, Name)
            end
        end

        local logUiRequestQueued = v1.logUiRequestQueued

        function v1.logUiRequestQueued()
            -- Line: 114
            -- upvalues: logUiRequestQueued (val), u21 (ref), TimeToInteractiveTracker (upval), eventName (val)
            -- upvalues: a2 (val)
            logUiRequestQueued()

            if not u21 then
                u21 = true
                TimeToInteractiveTracker.trackStart(eventName, true)

                if a2.metadata then
                    TimeToInteractiveTracker.updateMetadata(eventName, a2.metadata)
                end
            end
        end

        local logResponseDecodeBegin = v1.logResponseDecodeBegin

        function v1.logResponseDecodeBegin()
            -- Line: 120
            -- upvalues: logResponseDecodeBegin (val), Milestone (upval), u22 (val), TimeToInteractiveTracker (upval)
            -- upvalues: eventName (val)
            logResponseDecodeBegin()

            local Name = Milestone.PrimaryDataReady.Name

            if not u22[Name] then
                u22[Name] = true
                TimeToInteractiveTracker.trackMilestone(eventName, Name)
            end

            local Name_2 = Milestone.DataProcessingStarted.Name

            if not u22[Name_2] then
                u22[Name_2] = true
                TimeToInteractiveTracker.trackMilestone(eventName, Name_2)
            end
        end

        local logComponentMounted = v1.logComponentMounted

        function v1.logComponentMounted()
            -- Line: 128
            -- upvalues: logComponentMounted (val), Milestone (upval), u22 (val), TimeToInteractiveTracker (upval)
            -- upvalues: eventName (val)
            logComponentMounted()

            local SurfaceMounted = Milestone.SurfaceMounted

            if not u22[SurfaceMounted] then
                u22[SurfaceMounted] = true
                TimeToInteractiveTracker.trackMilestone(eventName, SurfaceMounted)
            end
        end

        local logComponentReady = v1.logComponentReady

        function v1.logComponentReady()
            -- Line: 134
            -- upvalues: Milestone (upval), u22 (val), TimeToInteractiveTracker (upval), eventName (val)
            -- upvalues: logComponentReady (val), u11 (val), u6 (val)
            local Name = Milestone.DataProcessingCompleted.Name

            if not u22[Name] then
                u22[Name] = true
                TimeToInteractiveTracker.trackMilestone(eventName, Name)
            end

            logComponentReady()

            if not u11 then
                local FunctionallyReady = Milestone.FunctionallyReady

                if not u22[FunctionallyReady] then
                    u22[FunctionallyReady] = true
                    TimeToInteractiveTracker.trackMilestone(eventName, FunctionallyReady)
                end
            end

            if not u6 then
                if u22[Milestone.SurfaceReady] then
                    return
                end

                local SurfaceReady = Milestone.SurfaceReady

                if not u22[SurfaceReady] then
                    u22[SurfaceReady] = true
                    TimeToInteractiveTracker.trackMilestone(eventName, SurfaceReady)
                end

                TimeToInteractiveTracker.trackEnd(eventName)
            end
        end

        function v1.logRenderStarted()
            -- Line: 100
            -- upvalues: u21 (ref), TimeToInteractiveTracker (upval), eventName (val), a2 (val), Milestone (upval)
            -- upvalues: u22 (val)
            if not u21 then
                u21 = true
                TimeToInteractiveTracker.trackStart(eventName, true)

                if a2.metadata then
                    TimeToInteractiveTracker.updateMetadata(eventName, a2.metadata)
                end
            end

            local RenderStarted = Milestone.RenderStarted

            if not u22[RenderStarted] then
                u22[RenderStarted] = true
                TimeToInteractiveTracker.trackMilestone(eventName, RenderStarted)
            end
        end

        function v1.trackOnce(a1)
            -- Line: 70
            -- upvalues: u22 (val), TimeToInteractiveTracker (upval), eventName (val)
            -- types: a1: string
            if not u22[a1] then
                u22[a1] = true
                TimeToInteractiveTracker.trackMilestone(eventName, a1)
            end
        end

        function v1.trackSurfaceReady(a1)
            -- Line: 77
            -- upvalues: u22 (val), Milestone (upval), TimeToInteractiveTracker (upval), eventName (val)
            -- types: a1: table?
            if u22[Milestone.SurfaceReady] then
                return
            end

            if a1 then
                TimeToInteractiveTracker.updateMetadata(eventName, a1)
            end

            local SurfaceReady = Milestone.SurfaceReady

            if not u22[SurfaceReady] then
                u22[SurfaceReady] = true
                TimeToInteractiveTracker.trackMilestone(eventName, SurfaceReady)
            end

            TimeToInteractiveTracker.trackEnd(eventName)
        end

        v1.surfaceLoadTimeEventName = eventName

        getSduiClientPageScope(a1).set("__sduiSurfaceLoadTimeTracker", v1)

        if FFlagEDPTTIParityDefinitions and a2.startImmediately == true and not u21 then
            u21 = true
            TimeToInteractiveTracker.trackStart(eventName, true)

            if a2.metadata then
                TimeToInteractiveTracker.updateMetadata(eventName, a2.metadata)
            end
        end

        return v1
    end,
}