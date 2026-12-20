-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.HomePageLoadTracker.HomePageLoadTracker.HomePageLoadTracker
-- Decompile time: 3.29 ms

local Parent = script:FindFirstAncestor("HomePageLoadTracker").Parent
local default = require(Parent.LoggingProtocol).default
local SharedFlags = require(Parent.SharedFlags)
local TimeToInteractiveTracker = require(Parent.TimeToInteractiveTracker).TimeToInteractiveTracker
local Milestone = TimeToInteractiveTracker.Milestone
local FFlagLuaAppHomePagePLTDualLog = SharedFlags.FFlagLuaAppHomePagePLTDualLog
local FIntHomePagePLTSampleRate = SharedFlags.FIntHomePagePLTSampleRate
local u20 = false
local u21 = false
local u22 = false
local u23 = false
local u24 = nil

return {
    beginVisit = function()
        -- Line: 47
        -- upvalues: u20 (ref), u24 (ref), u21 (ref), u22 (ref), u23 (ref), default (val)
        -- upvalues: FFlagLuaAppHomePagePLTDualLog (val), TimeToInteractiveTracker (val)
        local v1 = if not u20 then "cold" else "warm"
        u20 = true
        u24 = v1
        u21 = false
        u22 = false
        u23 = false

        default:logEvent(
            "home_page_load_begin",
            {launch_type = v1}
        )

        if FFlagLuaAppHomePagePLTDualLog then
            TimeToInteractiveTracker.trackStart("HomePage_PLT")

            TimeToInteractiveTracker.updateMetadata(
                "HomePage_PLT",
                {page = "Home", coldStart = v1 == "cold"}
            )
        end
    end,
    logRenderStarted = function()
        -- Line: 82
        -- upvalues: u21 (ref), default (val), u24 (ref), FFlagLuaAppHomePagePLTDualLog (val)
        -- upvalues: TimeToInteractiveTracker (val), Milestone (val)
        if u21 then
            return
        end

        u21 = true
        default:logEvent(
            "home_page_render_started",
            {launch_type = u24}
        )

        if FFlagLuaAppHomePagePLTDualLog then
            TimeToInteractiveTracker.trackMilestone("HomePage_PLT", Milestone.RenderStarted)
        end
    end,
    logSurfaceMounted = function()
        -- Line: 98
        -- upvalues: u22 (ref), default (val), u24 (ref), FFlagLuaAppHomePagePLTDualLog (val)
        -- upvalues: TimeToInteractiveTracker (val), Milestone (val)
        if u22 then
            return
        end

        u22 = true
        default:logEvent(
            "home_page_surface_mounted",
            {launch_type = u24}
        )

        if FFlagLuaAppHomePagePLTDualLog then
            TimeToInteractiveTracker.trackMilestone("HomePage_PLT", Milestone.SurfaceMounted)
        end
    end,
    logFunctionallyReadyAndEnd = function()
        -- Line: 113
        -- upvalues: u23 (ref), default (val), u24 (ref), FFlagLuaAppHomePagePLTDualLog (val)
        -- upvalues: TimeToInteractiveTracker (val), Milestone (val), FIntHomePagePLTSampleRate (val)
        if u23 then
            return
        end

        u23 = true
        default:logEvent(
            "home_page_functionally_ready",
            {launch_type = u24}
        )

        default:logEvent(
            "home_page_load_end",
            {launch_type = u24}
        )

        if FFlagLuaAppHomePagePLTDualLog then
            TimeToInteractiveTracker.trackMilestone("HomePage_PLT", Milestone.FunctionallyReady)

            TimeToInteractiveTracker.trackEnd(
                "HomePage_PLT",
                {samplingRateOverride = FIntHomePagePLTSampleRate}
            )
        end
    end,
    isWarmVisit = function() -- Line: 130; upvalues: u24 (ref)
        return u24 == "warm"
    end,
}