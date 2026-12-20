-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InterstitialAdPlayer.InterstitialAdPlayer.AdSession
-- Decompile time: 75.35 ms

local Parent = script.Parent
require(Parent.types)

local FFlagLuaAppInterstitialAdViewableFrameCap = require(Parent.Flags.FFlagLuaAppInterstitialAdViewableFrameCap)
local FFlagLuaAppInterstitialAdPlusUpsell = require(Parent.Flags.FFlagLuaAppInterstitialAdPlusUpsell)
local v1 = game:DefineFastInt("LuaAppInterstitialAdPlusUpsellChipSeconds", 5)
local FFlagLuaAppInterstitialAdEndCard = require(Parent.Flags.FFlagLuaAppInterstitialAdEndCard)
local FFlagLuaAppInterstitialAdEndCardImage = require(Parent.Flags.FFlagLuaAppInterstitialAdEndCardImage)
local FFlagLuaAppInterstitialAdPlayerR1 = require(Parent.Flags.FFlagLuaAppInterstitialAdPlayerR1)
local FFlagLuaAppInterstitialAdPlayerR5 = require(Parent.Flags.FFlagLuaAppInterstitialAdPlayerR5)
local FFlagLuaAppInterstitialAdPlayerEvents = require(Parent.Flags.FFlagLuaAppInterstitialAdPlayerEvents)
local v2 = game:DefineFastInt("LuaAppInterstitialAdEndCardAutoJoinSeconds", 5)
local v3 = game:DefineFastInt("LuaAppInterstitialAdBackButtonSeconds", 3)
local v4 = game:DefineFastInt("LuaAppInterstitialAdStartControlsSeconds", 2)
local v5 = game:DefineFastInt("LuaAppInterstitialAdStallTimeoutMs", 8000)
local u70 = table.freeze({
    Completed = "Completed",
    Skipped = "Skipped",
    Failed = "Failed",
    Cancelled = "Cancelled",
    Subscribed = if not FFlagLuaAppInterstitialAdPlusUpsell then nil else "Subscribed",
})
local u73 = table.freeze({LoadFailed = 401, LoadTimeout = 402, RenderTimeout = 405, PlaybackFailed = 400})
local u74 = {
    WhyThisAd = true,
    ReportAd = true,
    Browser = true,
    PlusUpsell = if not FFlagLuaAppInterstitialAdPlusUpsell then nil else true,
}
local u80 = {25, 50, 75}
local u84 = {}
u84.__index = u84
u84.Result = u70
u84.StartTimeoutSeconds = 8
u84.StallTimeoutSeconds = v5 / 1000
u84.MaxFrameSeconds = 1
u84.JoiningServerSeconds = 3
u84.JoiningServerAfterResumeSeconds = 3
u84.ViewableSeconds = 2
u84.MaxViewableFrameSeconds = 0.2
u84.EnterFadeSeconds = 0.6
u84.BackButtonSeconds = if not FFlagLuaAppInterstitialAdPlayerR5 then v3 else v4
u84.PlusUpsellChipSeconds = v1
u84.EndCardSeconds = v2
u84.EndCardBrowserReopenSeconds = 1
u84.PlusGrantWaitSeconds = if not FFlagLuaAppInterstitialAdPlayerR1 then nil else 10
u84.MaxCarriedAdvanceSeconds = 0.1

function u84.new(a1)
    -- Line: 259
    -- upvalues: u84 (val), FFlagLuaAppInterstitialAdPlusUpsell (val), FFlagLuaAppInterstitialAdEndCard (val)
    local v1 = {
        config = a1,
        phase = "Loading",
        result = nil,
        loaded = false,
        shown = false,
        endedBeforeShown = false,
        position = 0,
        length = 0,
        carriedAdvance = 0,
        watchedSeconds = 0,
        loadingSeconds = 0,
        stalledSeconds = 0,
        userPaused = false,
        overlay = nil,
        muted = false,
        backgrounded = false,
        toggleCount = 0,
    }
    local joiningServerSeconds = a1.joiningServerSeconds or u84.JoiningServerSeconds
    v1.joiningServerUntil = joiningServerSeconds
    v1.playSeconds = 0
    v1.audibleSeconds = 0
    v1.viewableRun = 0
    v1.viewableSent = false
    v1.quartilesSent = {}
    v1.completeSent = false
    v1.backgroundCount = 0
    v1.backgroundSeconds = 0
    v1.backgroundedAtMs = nil
    v1.returnedAtMs = nil
    v1.clock = 0
    v1.loadedAt = nil
    v1.audioLevel = 0
    v1.maxAudioLevel = 0
    v1.audibleInViewSeconds = 0
    v1.fullScreenSeconds = 0
    v1.enterFade = nil
    v1.readySent = false
    v1.offersPlusUpsell = if not FFlagLuaAppInterstitialAdPlusUpsell then nil else false
    v1.endCardSeconds = if not FFlagLuaAppInterstitialAdEndCard then nil else 0
    v1.showedEndCard = if not FFlagLuaAppInterstitialAdEndCard then nil else false
    v1.browserOpenedAt = nil
    v1.endCardShownSeconds = if not FFlagLuaAppInterstitialAdEndCard then nil else 0
    v1.plusGrantAwaitedSince = nil
    v1.closeReason = nil

    return (setmetatable(v1, u84))
end

local function ms(a1) -- Line: 307; types: a1: number
    return (math.round(a1 * 1000))
end

function u84:isActive() -- Line: 311
    local v1 = true

    if self.phase ~= "Loading" then
        v1 = self.phase == "Playing"
    end

    return v1
end

local function isCovered(a1) -- Line: 316; upvalues: u74 (val)
    local backgrounded = a1.backgrounded

    if not backgrounded then
        backgrounded = false

        if a1.overlay ~= nil then
            backgrounded = u74[a1.overlay] == true
        end
    end

    return backgrounded
end

function u84:isHeld() -- Line: 320; upvalues: u74 (val)
    local userPaused = self.userPaused

    if not userPaused then
        userPaused = self.backgrounded

        if not userPaused then
            userPaused = false

            if self.overlay ~= nil then
                userPaused = u74[self.overlay] == true
            end
        end
    end

    return userPaused
end

local function hasClickThrough(a1) -- Line: 326
    local clickThroughUrl = a1.config.clickThroughUrl
    local v1 = false

    if clickThroughUrl ~= nil then
        v1 = false

        if string.match(clickThroughUrl, "^https://") ~= nil then
            v1 = false

            if string.find(clickThroughUrl, "[<>]") == nil then
                v1 = #clickThroughUrl <= 4096
            end
        end
    end

    return v1
end

local function showsEndCardAfterVideo(a1) -- Line: 336; upvalues: FFlagLuaAppInterstitialAdEndCard (val)
    local v1 = FFlagLuaAppInterstitialAdEndCard

    if v1 then
        local clickThroughUrl = a1.config.clickThroughUrl
        v1 = false

        if clickThroughUrl ~= nil then
            v1 = false

            if string.match(clickThroughUrl, "^https://") ~= nil then
                v1 = false

                if string.find(clickThroughUrl, "[<>]") == nil then
                    v1 = #clickThroughUrl <= 4096
                end
            end
        end
    end

    return v1
end

local function progressPercent(a1) -- Line: 340
    if a1.length <= 0 then
        return 0
    end

    return (math.clamp(a1.position / a1.length * 100, 0, 100))
end

local function measure(a1, a2) -- Line: 421; types: a2: table
    local v1 = {
        video_progress = if not (a1.length <= 0) then
            math.clamp(a1.position / a1.length * 100, 0, 100)
        else
            0,
        video_length_ms = math.round(a1.length * 1000),
        video_cumulative_playtime_ms = math.round(a1.playSeconds * 1000),
        cumulative_audio_playback_duration_ms = math.round(a1.audibleSeconds * 1000),
        background_count = a1.backgroundCount,
        cumulative_background_duration_ms = math.round(a1.backgroundSeconds * 1000),
        max_audio_level = a1.maxAudioLevel,
        cumulative_ad_full_screen_duration_ms = math.round(a1.fullScreenSeconds * 1000),
    }
    v1.dwell_duration_ms = if not a1.loadedAt then
        0
    else
        math.round((a1.clock - a1.loadedAt) * 1000)
    local fields = a2.fields

    if fields then
        for i, j in fields do
            v1[i] = j
        end
    end

    return {kind = "Measure", event = {name = a2.name, fields = v1}}
end

local function resumed(a1) -- Line: 444; upvalues: u84 (val)
    a1.joiningServerUntil = a1.watchedSeconds + u84.JoiningServerAfterResumeSeconds
end

local function unload(a1, a2) -- Line: 450; upvalues: measure (val); types: a2: string
    local v1 = math.round((if not (0 < a1.length) then a1.playSeconds else math.min(a1.playSeconds, a1.length)) * 1000)
    return (measure(
        a1,
        {
            name = "ImmersiveAdUnload",
            fields = {
                is_viewability_measurable = true,
                unload_reason = a2,
                video_cumulative_playtime_ms = v1,
                cumulative_50_percent_in_view_duration_ms = v1,
            },
        }
    ))
end

local function finish(a1, a2, a3, a4)
    -- Line: 468
    -- upvalues: FFlagLuaAppInterstitialAdPlayerEvents (val), u70 (val), FFlagLuaAppInterstitialAdPlusUpsell (val)
    -- upvalues: FFlagLuaAppInterstitialAdEndCard (val), unload (val), measure (val)
    -- types: a3: string?, a4: table?
    if a1.result ~= nil then
        return {}
    end

    a1.result = a2

    if FFlagLuaAppInterstitialAdPlayerEvents and a1.closeReason == nil then
        a1.closeReason = a3
    end

    a1.phase = if a2 ~= u70.Cancelled then "Entering" else "Finished"
    local v1 = {}

    if a1.overlay == "Browser" then
        table.insert(
            v1,
            {kind = "CloseBrowser"}
        )
    end

    if FFlagLuaAppInterstitialAdPlusUpsell and a1.overlay == "PlusUpsell" then
        table.insert(
            v1,
            {kind = "ClosePlusUpsell"}
        )
    end

    a1.overlay = nil
    a1.userPaused = false

    if a4 then
        for i, j in a4 do
            table.insert(v1, j)
        end
    end

    if not FFlagLuaAppInterstitialAdEndCard then
        if a1.loaded then
            local v2 = math.round((if not (0 < a1.length) then a1.playSeconds else math.min(a1.playSeconds, a1.length)) * 1000)
            table.insert(
                v1,
                (measure(
                    a1,
                    {
                        name = "ImmersiveAdUnload",
                        fields = {
                            is_viewability_measurable = true,
                            unload_reason = a3,
                            video_cumulative_playtime_ms = v2,
                            cumulative_50_percent_in_view_duration_ms = v2,
                        },
                    }
                ))
            )
        end
    elseif a1.loaded and a3 ~= nil then
        table.insert(v1, (unload(a1, a3)))
    end

    table.insert(
        v1,
        {kind = "Result", result = a2, watchedSeconds = a1.watchedSeconds}
    )

    return v1
end

local function closeEndCard(a1, a2, a3)
    -- Line: 527
    -- upvalues: FFlagLuaAppInterstitialAdPlayerEvents (val), finish (val), measure (val)
    -- types: a3: string
    if FFlagLuaAppInterstitialAdPlayerEvents and a1.result == nil then
        a1.closeReason = a3
    end

    return (finish(
        a1,
        a2,
        nil,
        {
            (measure(
                a1,
                {name = "ImmersiveAdEndCardClose", fields = {end_card_close_reason = a3}}
            )),
        }
    ))
end

local function errorEvent(a1, a2, a3, a4)
    -- Line: 536
    -- upvalues: measure (val)
    -- types: a2: string, a3: number, a4: string
    return (measure(
        a1,
        {
            name = "ImmersiveAdVideoGenericError",
            fields = {error_stage = a2, error_code = a3, error_message = a4},
        }
    ))
end

function u84.videoLoaded(a1) -- Line: 544; upvalues: measure (val)
    if a1.phase == "Loading" and not a1.loaded then
        a1.loaded = true
        a1.loadedAt = a1.clock

        return {
            (measure(
                a1,
                {name = "ImmersiveAdLoad"}
            )),
        }
    end

    return {}
end

local function completion(a1) -- Line: 554; upvalues: measure (val)
    return (measure(
        a1,
        {
            name = "ImmersiveAdVideoProgress",
            fields = {
                video_progress = 100,
                average_percent_seen_pre_event = 100,
                quartile_4_audible = a1.audioLevel,
                cumulative_100_percent_audible_time_ms = math.round(a1.audibleInViewSeconds * 1000),
            },
        }
    ))
end

local function reportProgress(a1, a2)
    -- Line: 567
    -- upvalues: u80 (val), measure (val), completion (val)
    -- types: a2: table
    local v1 = if not (a1.length <= 0) then
        math.clamp(a1.position / a1.length * 100, 0, 100)
    else
        0

    for i, j in u80 do
        if j <= v1 and not a1.quartilesSent[j] then
            a1.quartilesSent[j] = true
            table.insert(
                a2,
                (measure(
                    a1,
                    {
                        name = "ImmersiveAdVideoProgress",
                        fields = {average_percent_seen_pre_event = 100, video_progress = j},
                    }
                ))
            )
        end
    end

    if v1 >= 99 and not a1.completeSent then
        a1.completeSent = true
        table.insert(a2, (completion(a1)))
    end
end

local function advancePlaying(a1, a2, a3, a4, a5, a6)
    -- Line: 590
    -- upvalues: u74 (val), reportProgress (val), FFlagLuaAppInterstitialAdViewableFrameCap (val), u84 (val)
    -- upvalues: measure (val)
    -- types: a2: table, a3: number, a4: number, a5: boolean, a6: table
    a1.watchedSeconds = math.max(a1.watchedSeconds, a2.position)
    local v1 = not a1:isHeld()
    local backgrounded = a1.backgrounded

    if not backgrounded then
        backgrounded = false

        if a1.overlay ~= nil then
            backgrounded = u74[a1.overlay] == true
        end
    end

    local v2 = not backgrounded
    local v3 = v1 and 0 < a2.audioLevel

    if v1 then
        a1.playSeconds = a1.playSeconds + a4
        a1.maxAudioLevel = math.max(a1.maxAudioLevel, a2.audioLevel)
    end

    if v3 then
        a1.audibleSeconds = a1.audibleSeconds + a4

        if v2 then
            a1.audibleInViewSeconds = a1.audibleInViewSeconds + a4
        end
    end

    if v2 then
        a1.fullScreenSeconds = a1.fullScreenSeconds + a3
    end

    reportProgress(a1, a6)

    if not v1 or not v2 or not a5 then
        a1.viewableRun = 0
    elseif not FFlagLuaAppInterstitialAdViewableFrameCap then
        a1.viewableRun = a1.viewableRun + a4
    else
        a1.viewableRun = a1.viewableRun + math.min(a4, u84.MaxViewableFrameSeconds)
    end

    if not a1.viewableSent and u84.ViewableSeconds <= a1.viewableRun then
        a1.viewableSent = true
        table.insert(
            a6,
            (measure(
                a1,
                {
                    name = "ImmersiveAdViewableImpression",
                    fields = {
                        average_percent_seen = 100,
                        is_viewability_measurable = true,
                        max_50_percent_in_view_duration_ms = math.round(a1.viewableRun * 1000),
                        impression_start_timestamp_ms = a2.nowMs - math.round(a1.viewableRun * 1000),
                        impression_end_timestamp_ms = a2.nowMs,
                    },
                }
            ))
        )
    end
end

function u84.advance(a1, a2)
    -- Line: 651
    -- upvalues: u84 (val), FFlagLuaAppInterstitialAdEndCard (val), FFlagLuaAppInterstitialAdPlayerR1 (val), u74 (val)
    -- upvalues: closeEndCard (val), u70 (val), measure (val), errorEvent (val), u73 (val), finish (val)
    -- upvalues: advancePlaying (val)
    -- types: a2: table
    local v1, v2, v3
    local v4 = {}

    if a1.phase == "Entering" then
        if a1.enterFade ~= nil then
            a1.enterFade = math.min(u84.EnterFadeSeconds, a1.enterFade + a2.dt)
        else
            a1.enterFade = 0
        end

        if not a1.readySent and u84.EnterFadeSeconds <= a1.enterFade then
            a1.readySent = true
            table.insert(
                v4,
                {kind = "ReadyToEnter"}
            )
        end

        return v4
    end

    if FFlagLuaAppInterstitialAdEndCard and a1.phase == "EndCard" then
        a1.clock = a1.clock + a2.dt
        v1 = math.min(a2.dt, u84.MaxFrameSeconds)

        if a1.returnedAtMs ~= nil then
            v1 = math.min(v1, (math.max(0, a2.nowMs - a1.returnedAtMs)) / 1000)
            a1.returnedAtMs = nil
        end

        a1.endCardShownSeconds = a1.endCardShownSeconds + v1
        local endCardSeconds = a1.endCardSeconds
        v2 = FFlagLuaAppInterstitialAdPlayerR1 and a1.overlay == "Menu"
        v3 = FFlagLuaAppInterstitialAdPlayerR1

        if v3 then
            v3 = false

            if a1.plusGrantAwaitedSince ~= nil then
                v3 = a1.clock - a1.plusGrantAwaitedSince < u84.PlusGrantWaitSeconds
            end
        end

        local backgrounded = a1.backgrounded

        if not backgrounded then
            backgrounded = false

            if a1.overlay ~= nil then
                backgrounded = u74[a1.overlay] == true
            end
        end

        if not backgrounded and not v2 and not v3 then
            endCardSeconds = endCardSeconds + v1
            a1.endCardSeconds = endCardSeconds
        end

        if 0 < u84.EndCardSeconds and u84.EndCardSeconds <= endCardSeconds then
            return (closeEndCard(a1, u70.Completed, "completed_auto_close"))
        end

        return v4
    end

    if not a1:isActive() then
        return v4
    end

    a1.clock = a1.clock + a2.dt
    v1 = math.min(a2.dt, u84.MaxFrameSeconds)

    if a1.returnedAtMs ~= nil then
        v1 = math.min(v1, (math.max(0, a2.nowMs - a1.returnedAtMs)) / 1000)
        a1.returnedAtMs = nil
    end

    local v5 = a1.position < a2.position
    v2 = (math.max(0, a2.position - a1.position)) + a1.carriedAdvance
    v3 = math.min(a2.dt, v2)
    a1.carriedAdvance = if not a1:isHeld() then
        math.min(v2 - v3, u84.MaxCarriedAdvanceSeconds)
    else
        0
    a1.position = a2.position
    a1.length = a2.length
    a1.audioLevel = a2.audioLevel
    local backgrounded_2 = a1.backgrounded

    if not backgrounded_2 then
        backgrounded_2 = false

        if a1.overlay ~= nil then
            backgrounded_2 = u74[a1.overlay] == true
        end
    end

    if backgrounded_2 and not a1.backgrounded then
        a1.backgroundSeconds = a1.backgroundSeconds + v1
    end

    if a1.phase == "Loading" then
        if a1.loaded and 0 < a2.position and not a1:isHeld() then
            a1.phase = "Playing"
            a1.shown = true

            table.insert(
                v4,
                (measure(
                    a1,
                    {
                        name = "ImmersiveAdVideoProgress",
                        fields = {
                            video_progress = 0,
                            video_player_state = "autoplayed",
                            screen_width = a2.screenSize.X,
                            screen_height = a2.screenSize.Y,
                            ad_width = a2.adSize.X,
                            ad_height = a2.adSize.Y,
                        },
                    }
                ))
            )

            if a1.phase == "Playing" then
                advancePlaying(a1, a2, v1, v3, v5, v4)

                if a1.endedBeforeShown then
                    for i, j in a1:videoEnded() do
                        table.insert(v4, j)
                    end

                    return v4
                end

                a1.stalledSeconds = if a1:isHeld() then
                    0
                else
                    if not v5 then a1.stalledSeconds + v1 else 0

                if 0 < u84.StallTimeoutSeconds and u84.StallTimeoutSeconds <= a1.stalledSeconds then
                    if a1.completeSent then
                        return (finish(a1, u70.Completed, "completed_auto_close", v4))
                    end

                    table.insert(v4, (errorEvent(a1, "playback", u73.PlaybackFailed, "the video stopped playing")))

                    return (finish(a1, u70.Failed, "error", v4))
                end
            end

            return v4
        end

        if not a1:isHeld() then
            a1.loadingSeconds = a1.loadingSeconds + v1
            local loadingSeconds = a1.loadingSeconds
            local startTimeoutSeconds = a1.config.startTimeoutSeconds or u84.StartTimeoutSeconds

            if startTimeoutSeconds <= loadingSeconds then
                return (finish(
                    a1,
                    u70.Failed,
                    "error",
                    {
                        if not a1.loaded then
                            errorEvent(a1, "load", u73.LoadTimeout, "the video didn't load")
                        else
                            errorEvent(a1, "render", u73.RenderTimeout, "the video loaded but showed no frame"),
                    }
                ))
            end
        end
    end

    if a1.phase == "Playing" then
        advancePlaying(a1, a2, v1, v3, v5, v4)

        if a1.endedBeforeShown then
            for k, n in a1:videoEnded() do
                table.insert(v4, n)
            end

            return v4
        end

        a1.stalledSeconds = if a1:isHeld() then 0 else if not v5 then a1.stalledSeconds + v1 else 0

        if 0 < u84.StallTimeoutSeconds and u84.StallTimeoutSeconds <= a1.stalledSeconds then
            if a1.completeSent then
                return (finish(a1, u70.Completed, "completed_auto_close", v4))
            end

            table.insert(v4, (errorEvent(a1, "playback", u73.PlaybackFailed, "the video stopped playing")))

            return (finish(a1, u70.Failed, "error", v4))
        end
    end

    return v4
end

function u84.setVisible(a1, a2, a3)
    -- Line: 768
    -- upvalues: FFlagLuaAppInterstitialAdEndCard (val), u84 (val), u74 (val)
    -- types: a2: boolean, a3: number
    local v1 = if not FFlagLuaAppInterstitialAdEndCard then
        a1:isActive()
    else
        a1:isActive() or a1.phase == "EndCard"

    if a2 == a1.backgrounded and v1 then
        if not a2 then
            local backgrounded = a1.backgrounded

            if not backgrounded then
                backgrounded = false

                if a1.overlay ~= nil then
                    backgrounded = u74[a1.overlay] == true
                end
            end

            if not backgrounded then
                a1.backgroundCount = a1.backgroundCount + 1
            end

            a1.backgroundedAtMs = a3
            a1.backgrounded = true
            a1.viewableRun = 0
        else
            a1.backgroundSeconds = a1.backgroundSeconds
                + math.max(0, a3 - (a1.backgroundedAtMs or a3)) / 1000
            a1.backgroundedAtMs = nil
            a1.backgrounded = false
            a1.returnedAtMs = a3

            if a1.phase == "Playing" and not a1:isHeld() then
                a1.joiningServerUntil = a1.watchedSeconds + u84.JoiningServerAfterResumeSeconds
            end
        end

        return {}
    end

    return {}
end

function u84:videoEnded()
    -- Line: 797
    -- upvalues: reportProgress (val), completion (val), FFlagLuaAppInterstitialAdEndCard (val), unload (val)
    -- upvalues: finish (val), u70 (val)
    if self.phase == "Loading" and self.loaded then
        self.endedBeforeShown = true
        return {}
    end

    if self.phase ~= "Playing" then
        return {}
    end

    if 0 < self.length then
        self.position = self.length
    end

    self.watchedSeconds = math.max(self.watchedSeconds, self.position)
    local v1 = {}

    reportProgress(self, v1)

    if not self.completeSent then
        self.completeSent = true
        table.insert(v1, (completion(self)))
    end

    local v2 = FFlagLuaAppInterstitialAdEndCard

    if v2 then
        local clickThroughUrl = self.config.clickThroughUrl
        v2 = false

        if clickThroughUrl ~= nil then
            v2 = false

            if string.match(clickThroughUrl, "^https://") ~= nil then
                v2 = false

                if string.find(clickThroughUrl, "[<>]") == nil then
                    v2 = #clickThroughUrl <= 4096
                end
            end
        end
    end

    if not v2 then
        return (finish(self, u70.Completed, "completed_auto_close", v1))
    end

    self.phase = "EndCard"
    self.showedEndCard = true
    self.overlay = nil
    self.userPaused = false

    table.insert(v1, (unload(self, "completed_auto_close")))

    return v1
end

function u84.videoFailed(a1) -- Line: 832; upvalues: finish (val), u70 (val), errorEvent (val), u73 (val)
    if a1.phase == "Loading" then
        return (finish(
            a1,
            u70.Failed,
            "error",
            {(errorEvent(a1, "load", u73.LoadFailed, "the video couldn't load"))}
        ))
    end

    if a1.phase ~= "Playing" then
        return {}
    end

    return (finish(
        a1,
        u70.Failed,
        "error",
        {(errorEvent(a1, "playback", u73.PlaybackFailed, "the video failed while playing"))}
    ))
end

local function holdsControls(a1) -- Line: 855
    local v1 = false

    if a1.overlay ~= nil then
        v1 = a1.overlay ~= "Browser"
    end

    return v1
end

local function closeBrowser(a1) -- Line: 860
    local v1 = a1:closeOverlay()
    table.insert(
        v1,
        {kind = "CloseBrowser"}
    )

    return v1
end

function u84.togglePause(a1) -- Line: 868; upvalues: measure (val), u84 (val)
    if a1.overlay == "Menu" then
        a1.overlay = nil
        return {}
    end

    if a1.overlay == "Browser" then
        local v1 = a1:closeOverlay()
        table.insert(
            v1,
            {kind = "CloseBrowser"}
        )

        return v1
    end

    if a1.phase == "Playing" and a1.overlay == nil then
        a1.userPaused = not a1.userPaused
        a1.toggleCount = a1.toggleCount + 1
        a1.viewableRun = 0

        if a1.userPaused then
            return {
                (measure(
                    a1,
                    {name = "ImmersiveAdVideoPause"}
                )),
            }
        end

        a1.joiningServerUntil = a1.watchedSeconds + u84.JoiningServerAfterResumeSeconds

        return {
            (measure(
                a1,
                {name = "ImmersiveAdVideoResume"}
            )),
        }
    end

    return {}
end

function u84.toggleMute(a1) -- Line: 890; upvalues: measure (val)
    if a1:isActive() then
        local v1 = false

        if a1.overlay ~= nil then
            v1 = a1.overlay ~= "Browser"
        end

        if not v1 then
            a1.muted = not a1.muted

            if not a1.shown then
                return {}
            end

            return {
                (measure(
                    a1,
                    {
                        name = if not a1.muted then "ImmersiveAdVideoUnmute" else "ImmersiveAdVideoMute",
                    }
                )),
            }
        end
    end

    return {}
end

local function browserWentAway(a1) -- Line: 903; upvalues: u84 (val)
    local v1 = false

    if a1.overlay == "Browser" then
        local clock = a1.clock
        local browserOpenedAt = a1.browserOpenedAt or a1.clock
        v1 = u84.EndCardBrowserReopenSeconds <= clock - browserOpenedAt
    end

    return v1
end

function u84:canOpenOverlay(a2)
    -- Line: 909
    -- upvalues: FFlagLuaAppInterstitialAdPlusUpsell (val), FFlagLuaAppInterstitialAdEndCard (val)
    -- upvalues: FFlagLuaAppInterstitialAdPlayerR1 (val), u84 (val)
    -- types: a2: string
    local v1

    if FFlagLuaAppInterstitialAdPlusUpsell and a2 == "PlusUpsell" and self.offersPlusUpsell ~= true then
        return false
    end

    if FFlagLuaAppInterstitialAdEndCard and self.phase == "EndCard" then
        if FFlagLuaAppInterstitialAdPlayerR1 and a2 ~= "Browser" then
            v1 = true

            if self.overlay ~= nil then
                v1 = false

                if self.overlay == "Browser" then
                    local clock = self.clock
                    local browserOpenedAt = self.browserOpenedAt or self.clock
                    v1 = u84.EndCardBrowserReopenSeconds <= clock - browserOpenedAt
                end

                if not v1 then
                    v1 = false

                    if self.overlay == "Menu" then
                        v1 = a2 ~= "Menu"
                    end
                end
            end

            return v1
        end

        v1 = false

        if a2 == "Browser" then
            local clickThroughUrl

            if self.overlay == nil then
                clickThroughUrl = self.config.clickThroughUrl
                v1 = false

                if clickThroughUrl ~= nil then
                    v1 = false

                    if string.match(clickThroughUrl, "^https://") ~= nil then
                        v1 = false

                        if string.find(clickThroughUrl, "[<>]") == nil then
                            v1 = #clickThroughUrl <= 4096
                        end
                    end
                end
            else
                v1 = false

                if self.overlay == "Browser" then
                    local clock_2 = self.clock
                    local browserOpenedAt_2 = self.browserOpenedAt or self.clock
                    v1 = u84.EndCardBrowserReopenSeconds <= clock_2 - browserOpenedAt_2
                end

                if v1 then
                    clickThroughUrl = self.config.clickThroughUrl
                    v1 = false

                    if clickThroughUrl ~= nil then
                        v1 = false

                        if string.match(clickThroughUrl, "^https://") ~= nil then
                            v1 = false

                            if string.find(clickThroughUrl, "[<>]") == nil then
                                v1 = #clickThroughUrl <= 4096
                            end
                        end
                    end
                end
            end
        end

        return v1
    end

    if self:isActive() and self.overlay ~= a2 then
        if self.overlay ~= nil and self.overlay ~= "Menu" then
            return false
        end

        v1 = true

        if a2 == "Browser" then
            local clickThroughUrl_2 = self.config.clickThroughUrl
            v1 = false

            if clickThroughUrl_2 ~= nil then
                v1 = false

                if string.match(clickThroughUrl_2, "^https://") ~= nil then
                    v1 = false

                    if string.find(clickThroughUrl_2, "[<>]") == nil then
                        v1 = #clickThroughUrl_2 <= 4096
                    end
                end
            end
        end

        return v1
    end

    return false
end

function u84:openOverlay(a2)
    -- Line: 933
    -- upvalues: FFlagLuaAppInterstitialAdPlayerR1 (val), u74 (val), FFlagLuaAppInterstitialAdEndCard (val)
    -- upvalues: measure (val)
    -- types: a2: string
    if not self:canOpenOverlay(a2) then
        return {}
    end

    local v1 = false

    if self.overlay == "Browser" then
        v1 = a2 ~= "Browser"
    end

    if FFlagLuaAppInterstitialAdPlayerR1 and self.phase == "EndCard" and v1 then
        local v2 = self:closeOverlay()
        table.insert(
            v2,
            {kind = "CloseBrowser"}
        )

        for i, j in self:openOverlay(a2) do
            table.insert(v2, j)
        end

        return v2
    end

    if u74[a2] then
        if not self.backgrounded then
            self.backgroundCount = self.backgroundCount + 1
        end

        self.viewableRun = 0
    end

    if FFlagLuaAppInterstitialAdEndCard and self.phase == "EndCard" and a2 == "Browser" then
        self.browserOpenedAt = self.clock
    end

    self.overlay = a2

    if not self.shown then
        return {}
    end

    if a2 == "Browser" then
        return {
            (measure(
                self,
                {
                    name = "ImmersiveAdClickCTA",
                    fields = {
                        click_element = "cta_button",
                        is_end_card_visible = if not FFlagLuaAppInterstitialAdEndCard then false else self.phase == "EndCard",
                    },
                }
            )),
        }
    end

    if a2 == "WhyThisAd" then
        return {
            (measure(
                self,
                {
                    name = "ImmersiveAdClickCTA",
                    fields = {
                        click_element = "ad_info",
                        is_end_card_visible = if not FFlagLuaAppInterstitialAdPlayerR1 then false else self.phase == "EndCard",
                    },
                }
            )),
        }
    end

    return {}
end

function u84:closeOverlay() -- Line: 985; upvalues: u74 (val), u84 (val)
    local overlay = self.overlay

    if overlay == nil then
        return {}
    end

    self.overlay = nil

    if u74[overlay] and not self.userPaused then
        self.joiningServerUntil = self.watchedSeconds + u84.JoiningServerAfterResumeSeconds
    end

    return {}
end

function u84:canSkip() -- Line: 997
    local skipAfterSeconds = self.config.skipAfterSeconds
    local v1 = false

    if self.phase == "Playing" then
        v1 = false

        if skipAfterSeconds ~= nil then
            v1 = skipAfterSeconds <= self.watchedSeconds
        end
    end

    return v1
end

function u84.skip(a1) -- Line: 1002; upvalues: finish (val), u70 (val)
    local v1 = false

    if a1.overlay ~= nil then
        v1 = a1.overlay ~= "Browser"
    end

    if not v1 and a1:canSkip() then
        return (finish(a1, u70.Skipped, "skip"))
    end

    return {}
end

function u84.back(a1, a2)
    -- Line: 1011
    -- upvalues: FFlagLuaAppInterstitialAdEndCard (val), FFlagLuaAppInterstitialAdPlayerR1 (val)
    -- upvalues: FFlagLuaAppInterstitialAdPlusUpsell (val), closeEndCard (val), u70 (val), finish (val)
    -- types: a2: string
    local v1

    if FFlagLuaAppInterstitialAdEndCard and a1.phase == "EndCard" then
        if a2 == "Device" and a1.overlay == "Browser" then
            v1 = a1:closeOverlay()
            table.insert(
                v1,
                {kind = "CloseBrowser"}
            )

            return v1
        end

        if FFlagLuaAppInterstitialAdPlayerR1 and a2 == "Device" and a1.overlay ~= nil then
            v1 = FFlagLuaAppInterstitialAdPlusUpsell and a1.overlay == "PlusUpsell"
            local v2 = a1:closeOverlay()

            if v1 then
                table.insert(
                    v2,
                    {kind = "ClosePlusUpsell"}
                )
            end

            return v2
        end

        return (closeEndCard(a1, u70.Cancelled, if a2 ~= "Button" then "system_back" else "close_button"))
    end

    if not a1:isActive() then
        return {}
    end

    if FFlagLuaAppInterstitialAdPlusUpsell and a2 == "Device" and a1.overlay == "PlusUpsell" then
        v1 = a1:closeOverlay()
        table.insert(
            v1,
            {kind = "ClosePlusUpsell"}
        )

        return v1
    end

    if a2 == "Device" and a1.overlay ~= nil then
        if a1.overlay ~= "Browser" then
            return (a1:closeOverlay())
        end

        v1 = a1:closeOverlay()
        table.insert(
            v1,
            {kind = "CloseBrowser"}
        )

        return v1
    end

    v1 = false

    if a1.overlay ~= nil then
        v1 = a1.overlay ~= "Browser"
    end

    if v1 then
        return {}
    end

    return (finish(a1, u70.Cancelled, if a2 ~= "Button" then "system_back" else "close_button"))
end

function u84.setOffersPlusUpsell(a1, a2) -- Line: 1046; types: a2: boolean
    a1.offersPlusUpsell = a2
    return {}
end

function u84.setAwaitingPlusGrant(a1, a2) -- Line: 1053; types: a2: boolean
    if a2 and a1.phase ~= "EndCard" then
        return {}
    end

    a1.plusGrantAwaitedSince = if not a2 then nil else a1.clock

    return {}
end

function u84.subscribedToPlus(a1)
    -- Line: 1062
    -- upvalues: FFlagLuaAppInterstitialAdPlayerR1 (val), closeEndCard (val), u70 (val), finish (val)
    if FFlagLuaAppInterstitialAdPlayerR1 and a1.phase == "EndCard" then
        return (closeEndCard(a1, u70.Subscribed, "plus_subscribed"))
    end

    if not a1:isActive() then
        return {}
    end

    return (finish(a1, u70.Subscribed, "plus_subscribed"))
end

function u84.playFromEndCard(a1) -- Line: 1073; upvalues: closeEndCard (val), u70 (val)
    if a1.phase ~= "EndCard" then
        return {}
    end

    return (closeEndCard(a1, u70.Completed, "join_experience"))
end

local function showsJoiningServer(a1) -- Line: 1082; upvalues: u70 (val)
    if a1.phase ~= "Finished" and a1.phase ~= "Entering" then
        local v1 = false

        if a1.phase == "Playing" then
            v1 = not a1:isHeld()
                and not a1:canSkip() and a1.watchedSeconds < a1.joiningServerUntil
        end

        return v1
    end

    return a1.result ~= u70.Cancelled
end

function u84.view(a1)
    -- Line: 1092
    -- upvalues: FFlagLuaAppInterstitialAdPlayerR1 (val), u70 (val), FFlagLuaAppInterstitialAdPlusUpsell (val)
    -- upvalues: u84 (val), FFlagLuaAppInterstitialAdEndCard (val), FFlagLuaAppInterstitialAdEndCardImage (val)
    -- upvalues: FFlagLuaAppInterstitialAdPlayerR5 (val)
    local clickThroughUrl_2
    local v1 = {
        isActive = a1:isActive(),
        isHeld = a1:isHeld(),
        userPaused = a1.userPaused,
        overlay = a1.overlay,
        muted = a1.muted,
    }
    local clickThroughUrl = a1.config.clickThroughUrl
    local v2 = false

    if clickThroughUrl ~= nil then
        v2 = false

        if string.match(clickThroughUrl, "^https://") ~= nil then
            v2 = false

            if string.find(clickThroughUrl, "[<>]") == nil then
                v2 = #clickThroughUrl <= 4096
            end
        end
    end

    v1.hasClickThrough = v2
    v1.isSkippable = a1.config.skipAfterSeconds ~= nil
    v1.canSkip = a1:canSkip()
    v1.secondsUntilSkip = math.max(0, (math.ceil((a1.config.skipAfterSeconds or 0) - a1.watchedSeconds)))

    if FFlagLuaAppInterstitialAdPlayerR1 then
        v2 = nil
    elseif a1.phase == "Finished" then
        v2 = a1.result ~= u70.Cancelled
    elseif a1.phase ~= "Entering" then
        v2 = false

        if a1.phase == "Playing" then
            v2 = not a1:isHeld()
                and not a1:canSkip() and a1.watchedSeconds < a1.joiningServerUntil
        end
    else
        v2 = a1.result ~= u70.Cancelled
    end

    v1.showsJoiningServer = v2
    v1.toggleCount = a1.toggleCount

    if not FFlagLuaAppInterstitialAdPlusUpsell then
        v2 = nil
    else
        v2 = false

        if a1.offersPlusUpsell == true then
            v2 = false

            if a1.phase == "Playing" then
                v2 = a1.watchedSeconds < u84.PlusUpsellChipSeconds
            end
        end
    end

    v1.showsPlusUpsellChip = v2

    if not FFlagLuaAppInterstitialAdPlusUpsell then
        v2 = nil
    elseif not FFlagLuaAppInterstitialAdPlayerR1 then
        v2 = false

        if a1.offersPlusUpsell == true then
            v2 = a1:isActive()
        end
    else
        v2 = false

        if a1.offersPlusUpsell == true then
            v2 = a1:isActive() or a1.phase == "EndCard"
        end
    end

    v1.offersPlusUpsell = v2

    if not FFlagLuaAppInterstitialAdEndCard then
        v2 = nil
    else
        v2 = true

        if a1.phase ~= "EndCard" then
            v2 = false

            if a1.phase == "Entering" then
                v2 = a1.showedEndCard == true
            end
        end
    end

    v1.showsEndCard = v2
    v1.endCardSecondsLeft = if not FFlagLuaAppInterstitialAdEndCard
        or a1.phase ~= "EndCard" or not (0 < u84.EndCardSeconds) then
        nil
    else
        math.max(0, (math.ceil(u84.EndCardSeconds - a1.endCardSeconds)))
    v1.showsBackButton = if not FFlagLuaAppInterstitialAdPlayerR1 then
        nil
    else
        a1:isActive() and (a1.userPaused or a1.watchedSeconds < u84.BackButtonSeconds)
    v1.videoShown = if FFlagLuaAppInterstitialAdPlayerR1 then
        a1.shown
    else
        if not FFlagLuaAppInterstitialAdEndCardImage then nil else a1.shown

    if FFlagLuaAppInterstitialAdPlayerR1 then
        v2 = FFlagLuaAppInterstitialAdEndCard

        if v2 then
            clickThroughUrl_2 = a1.config.clickThroughUrl
            v2 = false

            if clickThroughUrl_2 ~= nil then
                v2 = false

                if string.match(clickThroughUrl_2, "^https://") ~= nil then
                    v2 = false

                    if string.find(clickThroughUrl_2, "[<>]") == nil then
                        v2 = #clickThroughUrl_2 <= 4096
                    end
                end
            end
        end
    elseif not FFlagLuaAppInterstitialAdEndCardImage then
        v2 = nil
    else
        v2 = FFlagLuaAppInterstitialAdEndCard

        if v2 then
            clickThroughUrl_2 = a1.config.clickThroughUrl
            v2 = false

            if clickThroughUrl_2 ~= nil then
                v2 = false

                if string.match(clickThroughUrl_2, "^https://") ~= nil then
                    v2 = false

                    if string.find(clickThroughUrl_2, "[<>]") == nil then
                        v2 = #clickThroughUrl_2 <= 4096
                    end
                end
            end
        end
    end

    v1.showsEndCardAfterVideo = v2

    if not FFlagLuaAppInterstitialAdPlayerR5 then
        v2 = nil
    else
        v2 = false

        if a1.phase == "Playing" then
            v2 = not a1.userPaused and a1.watchedSeconds < u84.BackButtonSeconds
        end
    end

    v1.showsPauseButton = v2

    return v1
end

function u84.progress(a1) -- Line: 1143
    return (if not (a1.length <= 0) then
        math.clamp(a1.position / a1.length * 100, 0, 100)
    else
        0)
        / 100
end

function u84.endCardTime(a1) -- Line: 1148
    return a1.endCardShownSeconds or 0
end

function u84.pauseButtonFade(a1) -- Line: 1154; upvalues: u84 (val)
    if u84.BackButtonSeconds <= 0 then
        return 1
    end

    return math.clamp(a1.watchedSeconds / u84.BackButtonSeconds, 0, 1) ^ 5
end

function u84.enterFadeProgress(a1) -- Line: 1161; upvalues: u84 (val)
    if a1.enterFade then
        return a1.enterFade / u84.EnterFadeSeconds
    end

    return 0
end

return u84