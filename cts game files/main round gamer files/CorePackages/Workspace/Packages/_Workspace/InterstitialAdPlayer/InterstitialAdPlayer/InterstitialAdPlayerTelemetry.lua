-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InterstitialAdPlayer.InterstitialAdPlayer.InterstitialAdPlayerTelemetry
-- Decompile time: 17.76 ms

local TelemetryService = game:GetService("TelemetryService")
require(script.Parent.types)

local u15 = game:DefineFastInt("LuaAppInterstitialAdPlayerEventThrottleHundredthsPercent", 0)
local u16 = {
    Enum.TelemetryStandardizedField.AddOsInfo,
    Enum.TelemetryStandardizedField.AddSessionInfo,
}
local u19 = {chip = "Chip", menu = "Menu", end_card = "EndCard"}

local function config(a1, a2) -- Line: 35; upvalues: u15 (val); types: a1: string, a2: string
    return {
        eventName = a1,
        backends = {"EventIngest"},
        throttlingPercentage = u15,
        lastUpdated = {26, 12, 10},
        description = a2,
    }
end

local u24 = config("InterstitialAdShown", "An interstitial ad's first frame showed.")
local u28 = config("InterstitialAdClosed", "An interstitial ad ended, and why.")
local u32 = config("InterstitialAdSkip", "Skip (or the end card's Play) showed or was tapped.")
local u36 = config("InterstitialAdBack", "Back showed, hid or was tapped.")
local u40 = config("InterstitialAdPause", "The user paused or resumed the ad.")
local u44 = config("InterstitialAdMute", "The user muted or unmuted the ad.")
local u48 = config("InterstitialAdOverflowMenu", "The menu opened or was dismissed.")
local u52 = config("InterstitialAdWhyThisAd", "Why this ad opened or closed.")
local u56 = config("InterstitialAdLearnMore", "The user opened Why this ad's Learn more.")
local u60 = config("InterstitialAdReportAd", "Report ad opened, was filed or closed.")
local u64 = config("InterstitialAdPlusUpsell", "The Plus upsell showed, opened or closed.")
local u68 = config("InterstitialAdClickout", "The click-out browser opened or closed.")
local u72 = config("InterstitialAdEndCard", "The end card showed.")
local u76 = config("InterstitialAdAppBackgrounded", "The app went to the background during the ad.")
local u80 = config("InterstitialAdAppForegrounded", "The app came back during the ad.")
local v1 = {}

local function sharedFields(a1, a2) -- Line: 66
    return {
        playSessionId = a2.playSessionId,
        creativeAssetId = a1.creativeAssetId,
        universeId = string.format("%d", a2.universeId),
        placeId = string.format("%d", a2.placeId),
        clientEventTimestampMs = DateTime.now().UnixTimestampMillis,
    }
end

local function send(a1, a2, a3, a4)
    -- Line: 77
    -- upvalues: sharedFields (val), TelemetryService (val), u16 (val)
    -- types: a4: function?
    local success, err = pcall(function()
        -- Line: 84
        -- upvalues: sharedFields (upval), a2 (val), a3 (val), a4 (val), TelemetryService (upval), a1 (val), u16 (upval)
        local v1 = sharedFields(a2, a3)

        if a4 then
            a4(v1)
        end

        TelemetryService:LogEvent(
            a1,
            {standardizedFields = u16, customFields = v1}
        )
    end)

    if not success then
        warn((("InterstitialAdPlayer: couldn't send %*: %*"):format(a1.eventName, err)))
    end
end

function v1.logShown(a1, a2) -- Line: 96; upvalues: u24 (val), sharedFields (val), TelemetryService (val), u16 (val)
    local u2 = u24
    local u3 = nil
    local success, err = pcall(function()
        -- Line: 84
        -- upvalues: sharedFields (upval), a1 (val), a2 (val), u3 (val), TelemetryService (upval), u2 (val), u16 (upval)
        local v1 = sharedFields(a1, a2)

        if u3 then
            u3(v1)
        end

        TelemetryService:LogEvent(
            u2,
            {standardizedFields = u16, customFields = v1}
        )
    end)

    if not success then
        warn((("InterstitialAdPlayer: couldn't send %*: %*"):format(u2.eventName, err)))
    end
end

local u85 = {
    skip = "Skip",
    join_experience = "EndCardPlay",
    close_button = "CloseButton",
    system_back = "SystemBack",
    completed_auto_close = "AutoJoin",
    plus_subscribed = "PlusSubscribed",
    error = "Error",
}

function v1.logClosed(a1, a2, a3)
    -- Line: 113
    -- upvalues: u28 (val), u85 (val), sharedFields (val), TelemetryService (val), u16 (val)
    -- types: a3: string?
    local u3 = u28

    local function u4(a1_2) -- Line: 118; upvalues: a3 (val), u85 (upval), a1 (val)
        a1_2.closeReason = if not a3 then nil else u85[a3]
        a1_2.encryptedAdTrackingData = a1.trackingData.encryptedAdTrackingData
        a1_2.encryptionMetadata = a1.trackingData.encryptionMetadata
    end

    local success, err = pcall(function()
        -- Line: 84
        -- upvalues: sharedFields (upval), a1 (val), a2 (val), u4 (val), TelemetryService (upval), u3 (val), u16 (upval)
        local v1 = sharedFields(a1, a2)

        if u4 then
            u4(v1)
        end

        TelemetryService:LogEvent(
            u3,
            {standardizedFields = u16, customFields = v1}
        )
    end)

    if not success then
        warn((("InterstitialAdPlayer: couldn't send %*: %*"):format(u3.eventName, err)))
    end
end

function v1.logSkip(a1, a2, a3)
    -- Line: 126
    -- upvalues: u32 (val), sharedFields (val), TelemetryService (val), u16 (val)
    -- types: a3: string
    local u3 = u32

    local function u4(a1) -- Line: 131; upvalues: a3 (val)
        a1.action = a3
    end

    local success, err = pcall(function()
        -- Line: 84
        -- upvalues: sharedFields (upval), a1 (val), a2 (val), u4 (val), TelemetryService (upval), u3 (val), u16 (upval)
        local v1 = sharedFields(a1, a2)

        if u4 then
            u4(v1)
        end

        TelemetryService:LogEvent(
            u3,
            {standardizedFields = u16, customFields = v1}
        )
    end)

    if not success then
        warn((("InterstitialAdPlayer: couldn't send %*: %*"):format(u3.eventName, err)))
    end
end

function v1.logBack(a1, a2, a3)
    -- Line: 136
    -- upvalues: u36 (val), sharedFields (val), TelemetryService (val), u16 (val)
    -- types: a3: string
    local u3 = u36

    local function u4(a1) -- Line: 141; upvalues: a3 (val)
        a1.action = a3
    end

    local success, err = pcall(function()
        -- Line: 84
        -- upvalues: sharedFields (upval), a1 (val), a2 (val), u4 (val), TelemetryService (upval), u3 (val), u16 (upval)
        local v1 = sharedFields(a1, a2)

        if u4 then
            u4(v1)
        end

        TelemetryService:LogEvent(
            u3,
            {standardizedFields = u16, customFields = v1}
        )
    end)

    if not success then
        warn((("InterstitialAdPlayer: couldn't send %*: %*"):format(u3.eventName, err)))
    end
end

function v1.logPause(a1, a2, a3)
    -- Line: 147
    -- upvalues: u40 (val), sharedFields (val), TelemetryService (val), u16 (val)
    -- types: a3: boolean
    local u3 = u40

    local function u4(a1) -- Line: 148; upvalues: a3 (val)
        a1.action = "Clicked"
        a1.toggleOn = a3
    end

    local success, err = pcall(function()
        -- Line: 84
        -- upvalues: sharedFields (upval), a1 (val), a2 (val), u4 (val), TelemetryService (upval), u3 (val), u16 (upval)
        local v1 = sharedFields(a1, a2)

        if u4 then
            u4(v1)
        end

        TelemetryService:LogEvent(
            u3,
            {standardizedFields = u16, customFields = v1}
        )
    end)

    if not success then
        warn((("InterstitialAdPlayer: couldn't send %*: %*"):format(u3.eventName, err)))
    end
end

function v1.logMute(a1, a2, a3)
    -- Line: 154
    -- upvalues: u44 (val), sharedFields (val), TelemetryService (val), u16 (val)
    -- types: a3: boolean
    local u3 = u44

    local function u4(a1) -- Line: 155; upvalues: a3 (val)
        a1.action = "Clicked"
        a1.toggleOn = a3
    end

    local success, err = pcall(function()
        -- Line: 84
        -- upvalues: sharedFields (upval), a1 (val), a2 (val), u4 (val), TelemetryService (upval), u3 (val), u16 (upval)
        local v1 = sharedFields(a1, a2)

        if u4 then
            u4(v1)
        end

        TelemetryService:LogEvent(
            u3,
            {standardizedFields = u16, customFields = v1}
        )
    end)

    if not success then
        warn((("InterstitialAdPlayer: couldn't send %*: %*"):format(u3.eventName, err)))
    end
end

function v1.logOverflowMenu(a1, a2, a3)
    -- Line: 161
    -- upvalues: u48 (val), sharedFields (val), TelemetryService (val), u16 (val)
    -- types: a3: string
    local u3 = u48

    local function u4(a1) -- Line: 166; upvalues: a3 (val)
        a1.action = a3
    end

    local success, err = pcall(function()
        -- Line: 84
        -- upvalues: sharedFields (upval), a1 (val), a2 (val), u4 (val), TelemetryService (upval), u3 (val), u16 (upval)
        local v1 = sharedFields(a1, a2)

        if u4 then
            u4(v1)
        end

        TelemetryService:LogEvent(
            u3,
            {standardizedFields = u16, customFields = v1}
        )
    end)

    if not success then
        warn((("InterstitialAdPlayer: couldn't send %*: %*"):format(u3.eventName, err)))
    end
end

function v1.logWhyThisAd(a1, a2, a3)
    -- Line: 171
    -- upvalues: u52 (val), sharedFields (val), TelemetryService (val), u16 (val)
    -- types: a3: string
    local u3 = u52

    local function u4(a1) -- Line: 176; upvalues: a3 (val)
        a1.action = a3
    end

    local success, err = pcall(function()
        -- Line: 84
        -- upvalues: sharedFields (upval), a1 (val), a2 (val), u4 (val), TelemetryService (upval), u3 (val), u16 (upval)
        local v1 = sharedFields(a1, a2)

        if u4 then
            u4(v1)
        end

        TelemetryService:LogEvent(
            u3,
            {standardizedFields = u16, customFields = v1}
        )
    end)

    if not success then
        warn((("InterstitialAdPlayer: couldn't send %*: %*"):format(u3.eventName, err)))
    end
end

function v1.logLearnMore(a1, a2)
    -- Line: 181
    -- upvalues: u56 (val), sharedFields (val), TelemetryService (val), u16 (val)
    local u2 = u56

    local function u3(a1) -- Line: 182
        a1.action = "Clicked"
    end

    local success, err = pcall(function()
        -- Line: 84
        -- upvalues: sharedFields (upval), a1 (val), a2 (val), u3 (val), TelemetryService (upval), u2 (val), u16 (upval)
        local v1 = sharedFields(a1, a2)

        if u3 then
            u3(v1)
        end

        TelemetryService:LogEvent(
            u2,
            {standardizedFields = u16, customFields = v1}
        )
    end)

    if not success then
        warn((("InterstitialAdPlayer: couldn't send %*: %*"):format(u2.eventName, err)))
    end
end

function v1.logReportAd(a1, a2, a3)
    -- Line: 187
    -- upvalues: u60 (val), sharedFields (val), TelemetryService (val), u16 (val)
    -- types: a3: string
    local u3 = u60

    local function u4(a1) -- Line: 192; upvalues: a3 (val)
        a1.action = a3
    end

    local success, err = pcall(function()
        -- Line: 84
        -- upvalues: sharedFields (upval), a1 (val), a2 (val), u4 (val), TelemetryService (upval), u3 (val), u16 (upval)
        local v1 = sharedFields(a1, a2)

        if u4 then
            u4(v1)
        end

        TelemetryService:LogEvent(
            u3,
            {standardizedFields = u16, customFields = v1}
        )
    end)

    if not success then
        warn((("InterstitialAdPlayer: couldn't send %*: %*"):format(u3.eventName, err)))
    end
end

function v1.logPlusUpsell(a1, a2, a3, a4)
    -- Line: 197
    -- upvalues: u64 (val), u19 (val), sharedFields (val), TelemetryService (val), u16 (val)
    -- types: a3: string, a4: string?
    local u4 = u64

    local function u5(a1) -- Line: 204; upvalues: a3 (val), a4 (val), u19 (upval)
        a1.action = a3
        a1.upsellSource = if not a4 then nil else u19[a4]
    end

    local success, err = pcall(function()
        -- Line: 84
        -- upvalues: sharedFields (upval), a1 (val), a2 (val), u5 (val), TelemetryService (upval), u4 (val), u16 (upval)
        local v1 = sharedFields(a1, a2)

        if u5 then
            u5(v1)
        end

        TelemetryService:LogEvent(
            u4,
            {standardizedFields = u16, customFields = v1}
        )
    end)

    if not success then
        warn((("InterstitialAdPlayer: couldn't send %*: %*"):format(u4.eventName, err)))
    end
end

function v1.logClickout(a1, a2, a3)
    -- Line: 210
    -- upvalues: u68 (val), sharedFields (val), TelemetryService (val), u16 (val)
    -- types: a3: string
    local u3 = u68

    local function u4(a1) -- Line: 215; upvalues: a3 (val)
        a1.action = a3
    end

    local success, err = pcall(function()
        -- Line: 84
        -- upvalues: sharedFields (upval), a1 (val), a2 (val), u4 (val), TelemetryService (upval), u3 (val), u16 (upval)
        local v1 = sharedFields(a1, a2)

        if u4 then
            u4(v1)
        end

        TelemetryService:LogEvent(
            u3,
            {standardizedFields = u16, customFields = v1}
        )
    end)

    if not success then
        warn((("InterstitialAdPlayer: couldn't send %*: %*"):format(u3.eventName, err)))
    end
end

function v1.logEndCard(a1, a2)
    -- Line: 220
    -- upvalues: u72 (val), sharedFields (val), TelemetryService (val), u16 (val)
    local u2 = u72

    local function u3(a1) -- Line: 221
        a1.action = "Shown"
    end

    local success, err = pcall(function()
        -- Line: 84
        -- upvalues: sharedFields (upval), a1 (val), a2 (val), u3 (val), TelemetryService (upval), u2 (val), u16 (upval)
        local v1 = sharedFields(a1, a2)

        if u3 then
            u3(v1)
        end

        TelemetryService:LogEvent(
            u2,
            {standardizedFields = u16, customFields = v1}
        )
    end)

    if not success then
        warn((("InterstitialAdPlayer: couldn't send %*: %*"):format(u2.eventName, err)))
    end
end

function v1.logAppBackgrounded(a1, a2)
    -- Line: 226
    -- upvalues: u76 (val), sharedFields (val), TelemetryService (val), u16 (val)
    local u2 = u76
    local u3 = nil
    local success, err = pcall(function()
        -- Line: 84
        -- upvalues: sharedFields (upval), a1 (val), a2 (val), u3 (val), TelemetryService (upval), u2 (val), u16 (upval)
        local v1 = sharedFields(a1, a2)

        if u3 then
            u3(v1)
        end

        TelemetryService:LogEvent(
            u2,
            {standardizedFields = u16, customFields = v1}
        )
    end)

    if not success then
        warn((("InterstitialAdPlayer: couldn't send %*: %*"):format(u2.eventName, err)))
    end
end

function v1.logAppForegrounded(a1, a2)
    -- Line: 230
    -- upvalues: u80 (val), sharedFields (val), TelemetryService (val), u16 (val)
    local u2 = u80
    local u3 = nil
    local success, err = pcall(function()
        -- Line: 84
        -- upvalues: sharedFields (upval), a1 (val), a2 (val), u3 (val), TelemetryService (upval), u2 (val), u16 (upval)
        local v1 = sharedFields(a1, a2)

        if u3 then
            u3(v1)
        end

        TelemetryService:LogEvent(
            u2,
            {standardizedFields = u16, customFields = v1}
        )
    end)

    if not success then
        warn((("InterstitialAdPlayer: couldn't send %*: %*"):format(u2.eventName, err)))
    end
end

return v1