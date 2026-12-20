-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExperienceStateReplay.ExperienceStateReplay.UI.ExperienceStateReplayMain
-- Decompile time: 6.10 ms

local u0 = {}
local EngineFeature = game:GetEngineFeature("DmctPlaybackClientApp")
local FFlagDmctVideoCapturePlaybackClientEnabled = require(script.Parent.Parent.Flags.FFlagDmctVideoCapturePlaybackClientEnabled)
local FFlagAnonymizeExperienceStatePlayback = require(script.Parent.Parent.Flags.FFlagAnonymizeExperienceStatePlayback)
local v1 = EngineFeature and FFlagDmctVideoCapturePlaybackClientEnabled

if not game:GetEngineFeature("RecordingServicePlaybackApiLua") then
    return u0
end

if not EngineFeature and game.PlaceId ~= 123012592984338 then
    return u0
end

local failureReason = nil

if v1 and FFlagAnonymizeExperienceStatePlayback then
    local PlaybackAnonymizer = require(script.Parent.PlaybackAnonymizer)
    local success, err = pcall(PlaybackAnonymizer.start)

    if not success then
        warn("[VIDEOCAPTURE] failed reason=playback anonymizer failed to start: " .. tostring(err))
        return u0
    end

    failureReason = PlaybackAnonymizer.failureReason
end

local RobloxGui = game:GetService("CoreGui"):WaitForChild("RobloxGui")
local Parent = script.Parent
u0.state = require(Parent.PlaybackState).new(false, false, false)
u0.screenGui = Instance.new("ScreenGui")
u0.screenGui.Parent = RobloxGui

require(Parent.CreateControlBar).createControlBar(u0)
require(Parent.CreateLoadingOverlay).createLoadingOverlay(u0)
require(Parent.CreateButtonsTime).createButtonsTime(u0)
require(Parent.CreateScrubber).createScrubber(u0)
require(Parent.CreateHelpText).createHelpText(u0)
require(Parent.ControlButtonsTime).setupControl(u0)
require(Parent.ControlVisibility).setupControl(u0)

local LoadSlices = require(Parent.LoadSlices)

if not EngineFeature then
    LoadSlices.experienceCallback(u0)
end

require(Parent.ControlScrubber).setupControl(u0)
require(Parent.ListenPlaybackStatusUpdated).setupListener(u0)
require(Parent.CreateSpectatorCamera).createSpectatorCamera(u0)

if v1 then
    local GetFStringPlaybackGuid = require(Parent.Parent.Flags.GetFStringPlaybackGuid)
    ;(require(Parent.VideoCapturePlaybackController)).start(
        u0,
        GetFStringPlaybackGuid(),
        {anonymizationFailure = failureReason}
    )

    return u0
end

if EngineFeature then
    (require(Parent.ReplaySelector)).create(
        u0,
        function(a1) -- Line: 83; upvalues: LoadSlices (val), u0 (val)
            LoadSlices.loadGUID(u0, a1)
        end
    )
end

return u0