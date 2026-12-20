-- Script path: game:GetService("CoreGui").RobloxGui.Modules.FacialAnimationStreaming.TestHelpers.FakeCharacters
-- Decompile time: 3.41 ms

local FakeInstance = require(script.Parent.FakeInstance)
local createFakeSignal = require(script.Parent.createFakeSignal)
local u10 = {}

function u10.createStreamTrack() -- Line: 9
    return {
        playing = false,
        paused = false,
        destroyed = false,
        stopCount = 0,
        adjustWeightCalls = {},
        Play = function(a1, a2, a3) -- Line: 19
            a1.playing = true
            a1.weight = a3
        end,
        Stop = function(a1) -- Line: 23
            a1.playing = false
            a1.stopCount = a1.stopCount + 1
        end,
        AdjustWeight = function(a1, a2) -- Line: 27
            a1.weight = a2
            table.insert(a1.adjustWeightCalls, a2)
        end,
        TogglePause = function(a1, a2) -- Line: 31
            a1.paused = a2
        end,
        Destroy = function(a1) -- Line: 34
            a1.destroyed = true
        end,
    }
end

function u10.createAnimator() -- Line: 40; upvalues: FakeInstance (val), u10 (val)
    local Animator = FakeInstance.new("Animator")
    Animator.loadedTracks = {}

    local function load() -- Line: 43; upvalues: u10 (upval), Animator (val)
        local v1 = u10.createStreamTrack()
        table.insert(Animator.loadedTracks, v1)

        return v1
    end

    function Animator.LoadStreamAnimation(a1, a2) -- Line: 48; upvalues: u10 (upval), Animator (val)
        local v1 = u10.createStreamTrack()
        table.insert(Animator.loadedTracks, v1)

        return v1
    end

    function Animator.LoadStreamAnimationV2(a1, a2, a3) -- Line: 51; upvalues: u10 (upval), Animator (val)
        local v1 = u10.createStreamTrack()
        table.insert(Animator.loadedTracks, v1)

        return v1
    end

    return Animator
end

function u10.createHumanoid() -- Line: 57; upvalues: FakeInstance (val), createFakeSignal (val)
    local Humanoid = FakeInstance.new("Humanoid")
    Humanoid.EmoteTriggered = createFakeSignal()
    Humanoid.Died = createFakeSignal()

    return Humanoid
end

function u10.createCharacter(a1) -- Line: 67; upvalues: FakeInstance (val), u10 (val)
    local v1 = a1 or {}
    local v2 = FakeInstance.new("Model", "Character")
    local v3 = FakeInstance.new("MeshPart", "Head")

    v3:setParent(v2)

    if v1.faceControls then
        (FakeInstance.new("FaceControls")):setParent(v3)
    end

    local v4 = nil

    if v1.humanoid ~= false then
        v4 = u10.createHumanoid()
        v4:setParent(v2)

        if v1.animator ~= false then
            (u10.createAnimator()):setParent(v4)
        end
    end

    return {
        model = v2,
        head = v3,
        faceControls = nil,
        humanoid = v4,
        animator = nil,
    }
end

function u10.createPlayer(a1, a2) -- Line: 98; upvalues: createFakeSignal (val)
    return {
        UserId = a1,
        Name = a2 or "Player" .. tostring(a1),
        CharacterAdded = createFakeSignal(),
        CharacterRemoving = createFakeSignal(),
        Chatted = createFakeSignal(),
    }
end

function u10.spawn(a1, a2, a3) -- Line: 111
    a2.model:setParent(a3)

    a1.Character = a2.model
    a1.CharacterAdded:Fire(a2.model)
end

function u10.despawn(a1) -- Line: 118
    local Character = a1.Character

    if Character then
        a1.CharacterRemoving:Fire(Character)

        a1.Character = nil
        Character:setParent(nil)
    end
end

function u10.createPlayersService() -- Line: 127; upvalues: createFakeSignal (val)
    return {
        _players = {},
        PlayerAdded = createFakeSignal(),
        PlayerRemoving = createFakeSignal(),
        GetPlayers = function(a1) -- Line: 134
            return table.clone(a1._players)
        end,
        addPlayer = function(a1, a2) -- Line: 137
            table.insert(a1._players, a2)
            a1.PlayerAdded:Fire(a2)
        end,
        removePlayer = function(a1, a2) -- Line: 141
            a1.PlayerRemoving:Fire(a2)

            local v1 = table.find(a1._players, a2)

            if v1 then
                table.remove(a1._players, v1)
            end
        end,
    }
end

return u10