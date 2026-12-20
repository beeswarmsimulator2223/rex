-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AppLaunchTracker.AppLaunchTracker.DiscoveryAppLaunchTracker
-- Decompile time: 5.09 ms

local AppLaunchTracker = script:FindFirstAncestor("AppLaunchTracker")
local RoduxPerfTracker = require(AppLaunchTracker.RoduxPerfTracker)
local DiscoveryAppLaunchEvents = require(AppLaunchTracker.DiscoveryAppLaunchEvents)

require(AppLaunchTracker.AppLaunchTrackerTypes)

local FIntAppLaunchTrackerEnableHundredthsPercent = (require(AppLaunchTracker.Flags)).FIntAppLaunchTrackerEnableHundredthsPercent
local u22 = math.random(10000) <= FIntAppLaunchTrackerEnableHundredthsPercent
local u28 = game:DefineFastFlag("LuaAppShouldTrackTopThunks", false)
local u34 = game:DefineFastInt("LuaAppLaunchTrackerTimeoutSec", 60)
local u40 = game:DefineFastString("LuaAppLaunchTrackerMilestones", "lua_app_starter_script_requires_begin,lua_app_starter_script_requires_end,startup_page_did_mount,fetch_homepage_data_begin,home_page_container_init,fetch_homepage_data_end,home_page_interactive_legacy,home_page_interactive")
local u41 = {}
u41.__index = u41

function u41.isEnabled() -- Line: 45; upvalues: u22 (ref)
    return u22
end

function u41.disable() -- Line: 49; upvalues: u22 (ref)
    u22 = false
end

function u41.new(a1)
    -- Line: 53
    -- upvalues: u40 (val), DiscoveryAppLaunchEvents (val), RoduxPerfTracker (val), u28 (val), u41 (val), u34 (val)
    -- upvalues: u22 (ref)
    local success, err = pcall(function() -- Line: 54; upvalues: u40 (upval)
        local v1 = {}

        for i in (u40:gmatch("([A-Za-z0-9_]+)")) do
            v1[i] = true
        end

        return v1
    end)

    if not success then
        DiscoveryAppLaunchEvents.reportError(a1, "Failed to parse FStringLuaAppLaunchTrackerMilestones")
    end

    local v1 = {
        numTileRenders = 0,
        numTilesInit = 0,
        numFeedRenders = 0,
        numFeedItems = 0,
        totalSduiDuration = 0,
        previousMilestone = "",
        previousMilestoneTime = 0,
        roduxTracker = RoduxPerfTracker.new(true, u28, true),
        loggingProtocol = a1,
        supportedMilestones = if not success then {} else err,
    }
    local v2 = u41
    local u26 = setmetatable(v1, v2)

    if u34 > 0 then
        task.delay(
            u34,
            function()
                -- Line: 82
                -- upvalues: u22 (upval), DiscoveryAppLaunchEvents (upval), a1 (val), u26 (val), u41 (upval)
                if u22 then
                    DiscoveryAppLaunchEvents.reportError(a1, (("Timeout after previousMilestone: %*"):format(u26.previousMilestone)))
                    u26.roduxTracker:stopTracking()
                    u41.disable()
                end
            end
        )
    end

    return u26
end

function u41.trackTileRender(a1) -- Line: 97
    a1.numTileRenders = a1.numTileRenders + 1
end

function u41.trackTileInit(a1) -- Line: 100
    a1.numTilesInit = a1.numTilesInit + 1
end

function u41.trackFeedRender(a1) -- Line: 103
    a1.numFeedRenders = a1.numFeedRenders + 1
end

function u41.trackNumFeedItems(a1, a2) -- Line: 106; types: a2: number
    a1.numFeedItems = a2
end

function u41.trackSduiDuration(a1, a2) -- Line: 110; types: a2: number
    a1.totalSduiDuration = a1.totalSduiDuration + a2
end

function u41.onMilestoneChanged(a1, a2)
    -- Line: 114
    -- upvalues: u22 (ref), DiscoveryAppLaunchEvents (val)
    -- types: a2: string
    if not u22 or not a1.supportedMilestones[a2] then
        return
    end

    local v1 = os.clock()

    if 0 < a1.previousMilestoneTime then
        DiscoveryAppLaunchEvents.reportStatsforMilestone(a1.loggingProtocol, a2, a1.previousMilestone, (v1 - a1.previousMilestoneTime) * 1000, a1.roduxTracker:getStats(), a1.numTilesInit, a1.numTileRenders, a1.numFeedItems, a1.numFeedRenders, a1.totalSduiDuration)
    end

    a1.roduxTracker:clear()

    a1.numFeedRenders = 0
    a1.numTilesInit = 0
    a1.numTileRenders = 0
    a1.totalSduiDuration = 0
    a1.previousMilestone = a2
    a1.previousMilestoneTime = v1
end

function u41:stopTracking() -- Line: 152; upvalues: u41 (val)
    self.roduxTracker:stopTracking()
    u41.disable()
end

function u41.createDefault(...) -- Line: 157; upvalues: u41 (val)
    u41.default = u41.new(...)
end

return u41