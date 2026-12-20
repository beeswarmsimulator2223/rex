-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceCatalog.AvatarExperienceCatalog.Components.AnimationAutoplay.AnimationAutoplayTuning
-- Decompile time: 2.92 ms

require(script.Parent.Types)

local function seconds(a1) -- Line: 8; types: a1: number
    return math.max(a1, 0) / 1000
end

local function fraction(a1) -- Line: 12; types: a1: number
    return math.max(a1, 0) / 100
end

local v1 = game:DefineFastInt("AXAutoplayWarmUpMs", 300)
local v2 = game:DefineFastInt("AXAutoplayCrossfadeMs", 350)
local v3 = game:DefineFastInt("AXAutoplayTrackBlendMs", 100)
local v4 = game:DefineFastInt("AXAutoplayMinLoopedPlayMs", 2000)
local v5 = game:DefineFastInt("AXAutoplayUnknownLengthPlayMs", 2000)
local v6 = game:DefineFastInt("AXAutoplayAnimationLengthTimeoutMs", 3000)
local v7 = game:DefineFastInt("AXAutoplayAnimationLengthPollMs", 50)
local v8 = game:DefineFastInt("AXAutoplayRequestedAnimationTimeoutMs", 5000)
local v9 = game:DefineFastInt("AXAutoplayFailedTileSkipMs", 0)
local v10 = game:DefineFastInt("AXAutoplaySpinPeriodMs", 5000)
local v11 = game:DefineFastInt("AXAutoplayCameraFieldOfView", 30)
local v12 = game:DefineFastInt("AXAutoplayCameraPitchDegrees", 5)
local v13 = game:DefineFastInt("AXAutoplayCameraYawDegrees", 0)
local v14 = game:DefineFastInt("AXAutoplaySpinFramingPaddingPercent", 105)
local v15 = game:DefineFastInt("AXAutoplayAnimationFramingPaddingPercent", 125)
local v16 = game:DefineFastInt("AXAutoplayRowRefreshMs", 100)
local v17 = game:DefineFastInt("AXAutoplayCarouselMinVisiblePercent", 50)
local v18 = game:DefineFastInt("AXAutoplayRowAdvanceDelayMs", 0)
local v19 = game:DefineFastInt("AXAutoplayStartDelayMs", 250)
local v20 = game:DefineFastInt("AXAutoplayTelemetrySampleRate", 0)

return {
    warmUpSeconds = math.max(v1, 0) / 1000,
    crossfadeSeconds = math.max(v2, 0) / 1000,
    trackBlendSeconds = math.max(v3, 0) / 1000,
    minLoopedPlaySeconds = math.max(v4, 0) / 1000,
    unknownLengthPlaySeconds = math.max(v5, 0) / 1000,
    animationLengthTimeoutSeconds = math.max(v6, 0) / 1000,
    animationLengthPollSeconds = math.max(math.max(v7, 0) / 1000, 0.01),
    requestedAnimationTimeoutSeconds = math.max(v8, 0) / 1000,
    failedTileSkipSeconds = math.max(v9, 0) / 1000,
    spinPeriodSeconds = math.max(math.max(v10, 0) / 1000, 0.1),
    cameraFieldOfView = math.clamp(v11, 1, 120),
    cameraPitch = math.rad(v12),
    cameraYaw = math.rad(v13),
    spinFramingPadding = math.max(v14, 0) / 100,
    animationFramingPadding = math.max(v15, 0) / 100,
    rowRefreshSeconds = math.max(v16, 0) / 1000,
    carouselMinVisibleFraction = math.max(v17, 0) / 100,
    rowAdvanceDelaySeconds = math.max(v18, 0) / 1000,
    startDelaySeconds = math.max(v19, 0) / 1000,
    telemetrySampleRate = math.clamp(v20, 0, 1000),
}