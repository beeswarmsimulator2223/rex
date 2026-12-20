-- Script path: game:GetService("CoreGui").RobloxGui.Modules.AvatarMood.TestHelpers.FakeAvatar
-- Decompile time: 5.87 ms

local FakeInstance = require(script.Parent.FakeInstance)
local createFakeSignal = require(script.Parent.createFakeSignal)
local u10 = {}

function u10.createTrack(a1, a2) -- Line: 11; upvalues: createFakeSignal (val)
    local v1 = a2 or {}
    return {
        IsPlaying = false,
        destroyed = false,
        playCount = 0,
        stopCount = 0,
        Animation = a1,
        Looped = v1.looped or false,
        Stopped = createFakeSignal(),
        KeyframeReached = createFakeSignal(),
        _className = v1.className or "AnimationTrack",
        IsA = function(a1, a2) -- Line: 25
            return a2 == a1._className
        end,
        Play = function(a1) -- Line: 28
            a1.IsPlaying = true
            a1.playCount = a1.playCount + 1
        end,
        Stop = function(a1) -- Line: 32
            a1.IsPlaying = false
            a1.stopCount = a1.stopCount + 1
        end,
        Destroy = function(a1) -- Line: 36
            a1.destroyed = true
        end,
        finish = function(a1) -- Line: 40
            a1.IsPlaying = false
            a1.Stopped:Fire()
        end,
    }
end

function u10.createAnimator() -- Line: 47; upvalues: FakeInstance (val), createFakeSignal (val), u10 (val)
    local Animator = FakeInstance.new("Animator")
    Animator.loadedTracks = {}
    Animator.coreScriptTracks = {}
    Animator.AnimationStreamTrackPlayed = createFakeSignal()

    function Animator.LoadAnimation(a1, a2) -- Line: 52; upvalues: u10 (upval)
        local v1 = u10.createTrack(a2)
        table.insert(a1.loadedTracks, v1)

        return v1
    end

    function Animator.GetPlayingAnimationTracksCoreScript(a1) -- Line: 57
        return table.clone(a1.coreScriptTracks)
    end

    return Animator
end

function u10.createHumanoid() -- Line: 63; upvalues: FakeInstance (val), createFakeSignal (val)
    local Humanoid = FakeInstance.new("Humanoid")
    Humanoid.EmoteTriggered = createFakeSignal()
    Humanoid.playingTracks = {}

    function Humanoid.GetPlayingAnimationTracks(a1) -- Line: 67
        return table.clone(a1.playingTracks)
    end

    return Humanoid
end

function u10.createChatEmoteTrack(a1) -- Line: 75; upvalues: FakeInstance (val), u10 (val)
    local v1 = FakeInstance.new("StringValue", a1)
    local v2 = FakeInstance.new("Animation", a1 .. "Anim")

    v2:setParent(v1)

    local v3 = u10.createTrack(v2)
    v3.IsPlaying = true

    return v3
end

function u10.createMoodFolder(a1) -- Line: 84; upvalues: FakeInstance (val)
    local v1 = FakeInstance.new("StringValue", "mood")

    if a1 then
        (FakeInstance.new("Animation", a1)):setParent(v1)
    end

    return v1, nil
end

function u10.createCharacter(a1) -- Line: 98; upvalues: FakeInstance (val), u10 (val)
    local v1 = a1 or {}
    local v2 = FakeInstance.new("Model", "Character")
    local v3 = {model = v2, head = FakeInstance.new("MeshPart", "Head")}

    if v1.faceControls ~= false then
        v3.faceControls = FakeInstance.new("FaceControls")
        v3.faceControls:setParent(v3.head)
    end

    v3.head:setParent(v2)

    if v1.humanoid ~= false then
        v3.humanoid = u10.createHumanoid()

        if v1.animator ~= false then
            v3.animator = u10.createAnimator()
            v3.animator:setParent(v3.humanoid)
        end

        v3.humanoid:setParent(v2)
    end

    if v1.animate ~= false then
        v3.animate = FakeInstance.new("LocalScript", "Animate")

        if v1.moodsEnabled then
            (FakeInstance.new("BoolValue", "MoodsEnabled")):setParent(v3.animate)
        end

        if v1.mood ~= false then
            local v4, v5 = u10.createMoodFolder(v1.mood or "Mood")
            v3.moodFolder = v4
            v3.moodAnimation = v5

            v3.moodFolder:setParent(v3.animate)
        end

        v3.animate:setParent(v2)
    end

    return v3
end

function u10.createLocalPlayer() -- Line: 134
    return {UserId = 1, Name = "LocalPlayer"}
end

return u10