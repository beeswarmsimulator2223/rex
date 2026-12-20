-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Common.PerfUtils
-- Decompile time: 5.92 ms

local HttpService = game:GetService("HttpService")
local CorePackages = game:GetService("CorePackages")
local Stats = game:GetService("Stats")
local RobloxGui = game:GetService("CoreGui"):WaitForChild("RobloxGui")
local InGameMenu = RobloxGui.Modules.InGameMenu
local default = require(CorePackages.Workspace.Packages.LoggingProtocol).default
local isNewInGameMenuEnabled = require(RobloxGui.Modules.isNewInGameMenuEnabled)
local SendAnalytics = require(InGameMenu.Utility.SendAnalytics)
local Constants = require(CorePackages.Workspace.Packages.CoreScriptsCommon).Constants
local Constants_2 = require(InGameMenu.Resources.Constants)
local u56 = require(script.Parent.Flags.GetFFlagEnableInGameMenuDurationLogger)()
local FrameRateManager = if not Stats then nil else Stats:FindFirstChild("FrameRateManager")
local RenderAverage = if not FrameRateManager then nil else FrameRateManager:FindFirstChild("RenderAverage")

local function getCurrentMenuVersion() -- Line: 26; upvalues: isNewInGameMenuEnabled (val)
    if isNewInGameMenuEnabled() then
        return 2
    end

    return 1
end

local function getMenuAnimationTime(a1) -- Line: 33; upvalues: Constants_2 (val)
    if a1 then
        return Constants_2.ShieldOpenAnimationTweenTime
    end

    return Constants_2.ShieldCloseAnimationTweenTime
end

local function getMonoTimeSec() -- Line: 40
    return os.clock()
end

local u81 = HttpService:GenerateGUID()
local u83 = os.clock()
local u85 = os.clock()
local u86 = nil
local u87 = nil
local u88 = false
local u89 = false
local u90 = 0

local function sendEvent(a1, a2)
    -- Line: 63
    -- upvalues: RenderAverage (val), isNewInGameMenuEnabled (val), u56 (val), default (val), SendAnalytics (val)
    -- upvalues: Constants (val)
    -- types: a2: table
    a2.fps = if not RenderAverage then nil else 1000 / RenderAverage:GetValue()
    a2.menu_version = if not isNewInGameMenuEnabled() then 1 else 2
    local v1 = if not u56 then a1 else a1 .. "_v" .. a2.menu_version

    if a2.menu_session then
        if u56 then
            default:logEvent(v1, a2)
            return
        end

        SendAnalytics(Constants.AnalyticsInGameMenuName, v1, a2)
    end
end

local function sendMenuOpening()
    -- Line: 89
    -- upvalues: u56 (val), Constants (val), u86 (ref), u81 (val), u90 (ref), u88 (ref), sendEvent (val)
    local AnalyticsGameMenuOpenStart = if not u56 then
        Constants.AnalyticsPerfMenuOpening
    else
        Constants.AnalyticsGameMenuOpenStart
    local v1 = {menu_session = u86, game_session = u81, count = u90, interrupted_closing = u88}

    if u56 then
        sendEvent(Constants.AnalyticsGameMenuFlowStart, v1)
    end

    sendEvent(AnalyticsGameMenuOpenStart, v1)
end

local function sendMenuStarted(a1, a2) -- Line: 105; upvalues: u56 (val), Constants (val), sendEvent (val), u86 (ref)
    sendEvent(
        if not u56 then Constants.AnalyticsPerfMenuStarted else Constants.AnalyticsGameMenuOpenEnd,
        {menu_session = u86, transition_time_total = a1, transition_time_normalized = a2}
    )
end

local function sendMenuClosed(a1, a2) -- Line: 114; upvalues: u56 (val), Constants (val), u87 (ref), sendEvent (val)
    local v1 = {menu_session = u87, transition_time_total = a1, transition_time_normalized = a2}
    sendEvent(if not u56 then Constants.AnalyticsPerfMenuClosed else Constants.AnalyticsGameMenuCloseEnd, v1)

    if u56 then
        sendEvent(Constants.AnalyticsGameMenuFlowEnd, v1)
    end
end

local function sendMenuEnding(a1, a2)
    -- Line: 128
    -- upvalues: u56 (val), Constants (val), sendEvent (val), u86 (ref), u89 (ref)
    -- types: a2: boolean?
    sendEvent(
        if not u56 then Constants.AnalyticsPerfMenuEnding else Constants.AnalyticsGameMenuCloseStart,
        {
            menu_session = u86,
            session_time = a1,
            reason = if not a2 then "resume" else "leaving",
            interrupted_opening = u89,
        }
    )
end

return {
    menuOpenBegin = function()
        -- Line: 140
        -- upvalues: u86 (ref), u90 (ref), u83 (ref), HttpService (val), sendMenuOpening (val), u89 (ref), u88 (ref)
        if u86 then
            return
        end

        u90 = u90 + 1
        u83 = os.clock()
        u86 = HttpService:GenerateGUID()

        sendMenuOpening()

        u89 = true
        u88 = false
    end,
    menuOpenComplete = function()
        -- Line: 152
        -- upvalues: u83 (ref), Constants_2 (val), u56 (val), Constants (val), sendEvent (val), u86 (ref), u89 (ref)
        local v1 = os.clock() - u83
        local v2 = v1 - Constants_2.ShieldOpenAnimationTweenTime

        sendEvent(
            if not u56 then Constants.AnalyticsPerfMenuStarted else Constants.AnalyticsGameMenuOpenEnd,
            {menu_session = u86, transition_time_total = v1, transition_time_normalized = v2}
        )

        u89 = false
    end,
    menuClose = function()
        -- Line: 159
        -- upvalues: u85 (ref), u83 (ref), u56 (val), Constants (val), sendEvent (val), u86 (ref), u89 (ref), u87 (ref)
        -- upvalues: u88 (ref)
        u85 = os.clock()
        local v1 = u85 - u83

        sendEvent(
            if not u56 then Constants.AnalyticsPerfMenuEnding else Constants.AnalyticsGameMenuCloseStart,
            {reason = "resume", menu_session = u86, session_time = v1, interrupted_opening = u89}
        )

        u87 = u86
        u86 = nil
        u89 = false
        u88 = true
    end,
    menuCloseComplete = function() -- Line: 168; upvalues: u85 (ref), Constants_2 (val), sendMenuClosed (val), u87 (ref), u88 (ref)
        local v1 = os.clock() - u85
        sendMenuClosed(v1, v1 - Constants_2.ShieldCloseAnimationTweenTime)

        u87 = nil
        u88 = false
    end,
    leavingGame = function() -- Line: 176; upvalues: u83 (ref), u56 (val), Constants (val), sendEvent (val), u86 (ref), u89 (ref)
        local v1 = os.clock() - u83
        sendEvent(
            if not u56 then Constants.AnalyticsPerfMenuEnding else Constants.AnalyticsGameMenuCloseStart,
            {reason = "leaving", menu_session = u86, session_time = v1, interrupted_opening = u89}
        )

        u86 = nil
    end,
    getFps = function() -- Line: 44; upvalues: RenderAverage (val)
        if RenderAverage then
            return 1000 / RenderAverage:GetValue()
        end

        return nil
    end,
}