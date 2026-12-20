-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InterstitialAdPlayer.InterstitialAdPlayer.MeasurementTelemetry
-- Decompile time: 4.25 ms

local Parent = script.Parent
require(Parent.types)

local FFlagLuaAppInterstitialAdEndCard = require(Parent.Flags.FFlagLuaAppInterstitialAdEndCard)
local FFlagLuaAppInterstitialAdMeasurementSentCounter = require(Parent.Flags.FFlagLuaAppInterstitialAdMeasurementSentCounter)
local u18 = game:DefineFastInt("LuaAppInterstitialAdMeasurementThrottleHundredthsPercent", 10000)
local u19 = {Enum.TelemetryStandardizedField.AddOsInfo}

local function makeConfig(a1, a2) -- Line: 44; upvalues: u18 (val); types: a1: string, a2: string
    return {
        eventName = a1,
        backends = {"EventIngest"},
        throttlingPercentage = u18,
        lastUpdated = {26, 11, 10},
        description = a2,
    }
end

local u28 = {}

for i, j in {
    ImmersiveAdLoad = "An interstitial ad's video is downloaded and ready to play.",
    ImmersiveAdVideoProgress = "An interstitial ad reached 0 (impression), 25, 50, 75 or 100 percent of its video.",
    ImmersiveAdViewableImpression = "An interstitial ad played on screen for 2 continuous seconds.",
    ImmersiveAdVideoMute = "The user muted an interstitial ad.",
    ImmersiveAdVideoUnmute = "The user unmuted an interstitial ad.",
    ImmersiveAdVideoPause = "The user paused an interstitial ad.",
    ImmersiveAdVideoResume = "The user resumed an interstitial ad.",
    ImmersiveAdClickCTA = "The user tapped a clickable element of an interstitial ad.",
    ImmersiveAdVideoGenericError = "An interstitial ad failed to load, render or play.",
    ImmersiveAdUnload = "An interstitial ad left the screen.",
    ImmersiveAdEndCardClose = if not FFlagLuaAppInterstitialAdEndCard then
        nil
    else
        "An interstitial ad's end card closed: the user left it, or it joined the game by itself.",
} do
    u28[i] = (makeConfig(i, j))
end

local u39 = {
    eventName = "InterstitialAdMeasurementSentCounter",
    description = "Counts the interstitial ad's measurement events the player sends, by event name.",
    backends = {"RobloxTelemetryCounter"},
    lastUpdated = {26, 12, 3},
}
local u46 = {}

function u46.fieldsFor(a1, a2, a3, a4) -- Line: 72; types: a4: number
    local v1 = {
        ad_format = "Video2D",
        ad_instance_name = "InterstitialAd",
        universeid = string.format("%d", a3.universeId),
        placeid = string.format("%d", a3.placeId),
        client_event_timestamp = a4,
        encrypted_ad_tracking_data = a2.trackingData.encryptedAdTrackingData,
        encryption_metadata = a2.trackingData.encryptionMetadata,
    }

    if a3.playSessionId then
        v1.play_session_id = a3.playSessionId
    end

    for i, j in a1.fields do
        v1[i] = j
    end

    return v1
end

function u46.createSink(a1, a2)
    -- Line: 97
    -- upvalues: u28 (val), makeConfig (val), u19 (val), u46 (val)
    -- upvalues: FFlagLuaAppInterstitialAdMeasurementSentCounter (val), u39 (val)
    -- types: a1: userdata, a2: function
    return function(a1_2, a2_2, a3)
        -- Line: 98
        -- upvalues: a1 (val), u28 (upval), makeConfig (upval), u19 (upval), u46 (upval), a2 (val)
        -- upvalues: FFlagLuaAppInterstitialAdMeasurementSentCounter (upval), u39 (upval)
        a1:LogEvent(
            u28[a1_2.name] or makeConfig(a1_2.name, a1_2.name),
            {
                standardizedFields = u19,
                customFields = u46.fieldsFor(a1_2, a2_2, a3, a2()),
            }
        )

        if FFlagLuaAppInterstitialAdMeasurementSentCounter then
            a1:LogCounter(
                u39,
                {customFields = {event_name = a1_2.name}},
                1
            )
        end
    end
end

return u46