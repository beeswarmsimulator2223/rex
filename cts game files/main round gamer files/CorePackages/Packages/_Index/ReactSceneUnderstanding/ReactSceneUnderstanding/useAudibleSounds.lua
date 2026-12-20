-- Script path: game:GetService("CorePackages").Packages._Index.ReactSceneUnderstanding.ReactSceneUnderstanding.useAudibleSounds
-- Decompile time: 2.71 ms

local ReactSceneUnderstanding = script:FindFirstAncestor("ReactSceneUnderstanding")
local React = require(ReactSceneUnderstanding.Parent.React)
local ReactUtils = require(ReactSceneUnderstanding.Parent.ReactUtils)
local SceneAnalysisContext = require(ReactSceneUnderstanding.SceneAnalysisContext)
local enums = require(ReactSceneUnderstanding.enums)
local useCameraState = require(ReactSceneUnderstanding.useCameraState)
local sortByAudibleVolume = require(ReactSceneUnderstanding.audio.sortByAudibleVolume)
local useAudioSources = require(ReactSceneUnderstanding.audio.useAudioSources)
local useTimedLoop = require(ReactSceneUnderstanding.useTimedLoop)
local useCallback = React.useCallback
local useEffect = React.useEffect
local usePrevious = ReactUtils.usePrevious

return function()
    -- Line: 31
    -- upvalues: SceneAnalysisContext (val), useAudioSources (val), useCameraState (val), usePrevious (val)
    -- upvalues: useCallback (val), sortByAudibleVolume (val), useTimedLoop (val), useEffect (val), enums (val)
    local u2 = SceneAnalysisContext.use()
    local u4 = useAudioSources()
    local u6 = useCameraState()
    local u9 = usePrevious(u6)
    local v1 = {u4, u2.setAudibleSounds}
    local u15 = useCallback(
        function() -- Line: 37; upvalues: u2 (val), sortByAudibleVolume (upval), u4 (val)
            u2.setAudibleSounds(sortByAudibleVolume(u4))
        end,
        v1
    )

    useTimedLoop(
        1,
        function() -- Line: 56; upvalues: u15 (val)
            u15()
        end
    )

    local v2 = {#u2.audibleSounds, #u4, u15}
    useEffect(
        function() -- Line: 60; upvalues: u2 (val), u4 (val), u15 (val)
            if #u2.audibleSounds == 0 and #u4 > 0 then
                u15()
            end
        end,
        v2
    )

    v2 = {u6, u9, u15}
    useEffect(
        function() -- Line: 66; upvalues: u6 (val), u9 (val), enums (upval), u15 (val)
            if u6 ~= u9 and u6 == enums.CameraState.Idle then
                u15()
            end
        end,
        v2
    )

    return u2.audibleSounds
end