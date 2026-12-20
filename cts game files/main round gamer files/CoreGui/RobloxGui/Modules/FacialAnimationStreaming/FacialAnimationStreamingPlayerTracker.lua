-- Script path: game:GetService("CoreGui").RobloxGui.Modules.FacialAnimationStreaming.FacialAnimationStreamingPlayerTracker
-- Decompile time: 29.69 ms

local EngineFeature = game:GetEngineFeature("LoadStreamAnimationReplaceErrorsWithTelemetryFeature")
local Flags = script.Parent.Parent.Flags
local FFlagFacialAnimationStreamingClearTrackImprovementsV2 = require(Flags.FFlagFacialAnimationStreamingClearTrackImprovementsV2)
local FFlagFacialAnimationStreamingValidateAnimatorBeforeRemoving = require(Flags.FFlagFacialAnimationStreamingValidateAnimatorBeforeRemoving)
local FFlagFacialAnimationStreamingSearchForReplacementWhenRemovingAnimator = require(Flags.FFlagFacialAnimationStreamingSearchForReplacementWhenRemovingAnimator)
local FFlagStopStreamTrackOnDeath = require(Flags.FFlagStopStreamTrackOnDeath)
local FFlagFacialAnimationStreamingClearAllConnectionsFix2 = require(Flags.FFlagFacialAnimationStreamingClearAllConnectionsFix2)
local FFlagFacialAnimationStreamingClearCharacterConnections = require(Flags.FFlagFacialAnimationStreamingClearCharacterConnections)
local FFlagFacialAnimationStreamingIfNoDynamicHeadDisableA2C = require(Flags.FFlagFacialAnimationStreamingIfNoDynamicHeadDisableA2C)
local u30 = {
    CharacterAdded = "CharacterAdded",
    CharacterRemoving = "CharacterRemoving",
    CharacterDescendantAdded = "CharacterDescendantAdded",
    CharacterDescendantRemoving = "CharacterDescendantRemoving",
    AnimatorDataModelReady = "AnimatorDataModelReady",
    PlayerEmoted = "PlayerEmoted",
    PlayerChatted = "PlayerChatted",
    EmoteFinished = "EmoteFinished",
    PlayerDied = "PlayerDied",
}
local u31 = {
    u30.CharacterDescendantAdded,
    u30.CharacterDescendantRemoving,
    u30.AnimatorDataModelReady,
    u30.PlayerEmoted,
    u30.EmoteFinished,
    u30.PlayerDied,
}
local u38 = FFlagFacialAnimationStreamingClearAllConnectionsFix2
    or FFlagFacialAnimationStreamingClearCharacterConnections

return {
    Connections = u30,
    new = function(a1)
        -- Line: 68
        -- upvalues: u38 (val), u30 (val), FFlagFacialAnimationStreamingClearTrackImprovementsV2 (val)
        -- upvalues: EngineFeature (val), FFlagFacialAnimationStreamingValidateAnimatorBeforeRemoving (val)
        -- upvalues: FFlagStopStreamTrackOnDeath (val), FFlagFacialAnimationStreamingIfNoDynamicHeadDisableA2C (val)
        -- upvalues: FFlagFacialAnimationStreamingSearchForReplacementWhenRemovingAnimator (val)
        -- upvalues: FFlagFacialAnimationStreamingClearCharacterConnections (val), u31 (val)
        -- upvalues: FFlagFacialAnimationStreamingClearAllConnectionsFix2 (val)
        -- types: a1: table
        local Players = a1.Players
        local FaceAnimatorService = a1.FaceAnimatorService
        local EmoteHelper = a1.EmoteHelper
        local VoiceChatServiceManager = a1.VoiceChatServiceManager
        local log = a1.log
        local wait_2 = a1.wait

        if not wait_2 then
            wait_2 = wait
        end

        local createStreamAnimation = a1.createStreamAnimation

        if not createStreamAnimation then
            function createStreamAnimation() -- Line: 76
                return Instance.new("TrackerStreamAnimation")
            end
        end

        local u11 = {}
        local u12 = {}
        local u13 = {}
        local u14 = {}
        local u15 = {}
        local u16 = {}

        local function playerTrace(a1, a2) -- Line: 90; upvalues: log (val)
            local v1 = ""
            local Name = ""

            if a2 then
                if a2.UserId then
                    v1 = tostring(a2.UserId)
                end

                if a2.Name then
                    Name = a2.Name
                end
            end

            log:trace((string.format("%s {id: %s, name: %s}.", a1, v1, Name)))
        end

        local function clearConnection(a1, a2) -- Line: 104; upvalues: u13 (val)
            if u13[a1.UserId] and u13[a1.UserId][a2] then
                u13[a1.UserId][a2]:Disconnect()

                local v1 = u13[a1.UserId]
                v1[a2] = nil
            end
        end

        local function clearAllConnections(a1) -- Line: 111; upvalues: u38 (upval), u30 (upval), u13 (val)
            local v1

            if not u38 then
                for i, v in ipairs(u30) do
                    if u13[a1.UserId] and u13[a1.UserId][v] then
                        u13[a1.UserId][v]:Disconnect()

                        v1 = u13[a1.UserId]
                        v1[v] = nil
                    end
                end
            else
                for k, i2 in pairs(u30) do
                    if u13[a1.UserId] and u13[a1.UserId][i2] then
                        u13[a1.UserId][i2]:Disconnect()

                        v1 = u13[a1.UserId]
                        v1[i2] = nil
                    end
                end
            end

            u13[a1.UserId] = {}
        end

        local function clearCharacterAnimations(a1)
            -- Line: 125
            -- upvalues: log (val), u12 (val), FFlagFacialAnimationStreamingClearTrackImprovementsV2 (upval)
            local v1 = ""
            local Name = ""

            if a1 then
                if a1.UserId then
                    v1 = tostring(a1.UserId)
                end

                if a1.Name then
                    Name = a1.Name
                end
            end

            log:trace((string.format("%s {id: %s, name: %s}.", "clearCharacterAnimations", v1, Name)))

            if u12[a1.UserId] then
                if not FFlagFacialAnimationStreamingClearTrackImprovementsV2 then
                    if u12[a1.UserId].animation then
                        u12[a1.UserId].animation:Destroy()

                        v1 = u12[a1.UserId]
                        v1.animation = nil
                    end

                    if u12[a1.UserId].animationTrack then
                        u12[a1.UserId].animationTrack:Stop(0)
                        u12[a1.UserId].animationTrack:Destroy()

                        v1 = u12[a1.UserId]
                        v1.animationTrack = nil
                    end
                else
                    if u12[a1.UserId].animationTrack then
                        u12[a1.UserId].animationTrack:Stop(0)

                        v1 = u12[a1.UserId]
                        v1.animationTrack = nil
                    end

                    if u12[a1.UserId].animation then
                        v1 = u12[a1.UserId]
                        v1.animation = nil
                    end
                end

                u12[a1.UserId] = nil
            end
        end

        local function getPlayerFaceControls(a1) -- Line: 152
            if a1 and a1.Character then
                return a1.Character:FindFirstChildWhichIsA("FaceControls", true)
            end

            return nil
        end

        local function getPlayerHumanoid(a1) -- Line: 160
            if a1.Character then
                return a1.Character:FindFirstChildOfClass("Humanoid")
            end

            return nil
        end

        local function getPlayerAnimator(a1) -- Line: 168
            local Humanoid = if not a1.Character then
                nil
            else
                a1.Character:FindFirstChildOfClass("Humanoid")

            if Humanoid then
                return Humanoid:FindFirstChildOfClass("Animator")
            end

            return nil
        end

        local function pauseStreamingAnimationForPlayer(a1) -- Line: 177; upvalues: u12 (val), log (val)
            if u12[a1.UserId] and u12[a1.UserId].animationTrack then
                local v1 = ""
                local Name = ""

                if a1 then
                    if a1.UserId then
                        v1 = tostring(a1.UserId)
                    end

                    if a1.Name then
                        Name = a1.Name
                    end
                end

                log:trace((string.format("%s {id: %s, name: %s}.", "Pausing facial streaming animations...", v1, Name)))
                u12[a1.UserId].animationTrack:AdjustWeight(0.1, 0.5)
            end
        end

        local function resumeStreamingAnimationForPlayer(a1) -- Line: 188; upvalues: u12 (val), log (val)
            if u12[a1.UserId] and u12[a1.UserId].animationTrack then
                local v1 = ""
                local Name = ""

                if a1 then
                    if a1.UserId then
                        v1 = tostring(a1.UserId)
                    end

                    if a1.Name then
                        Name = a1.Name
                    end
                end

                log:trace((string.format("%s {id: %s, name: %s}.", "Resuming facial streaming animations...", v1, Name)))
                u12[a1.UserId].animationTrack:AdjustWeight(1, 0.5)
            end
        end

        local function handleEmote(a1, a2, a3)
            -- Line: 210
            -- upvalues: log (val), u30 (upval), u13 (val), u12 (val), EmoteHelper (val), FaceAnimatorService (val)
            local v1 = string.format("handleEmote {isChatTriggered:%s}", (tostring(a3)))
            local v2 = ""
            local Name = ""

            if a1 then
                if a1.UserId then
                    v2 = tostring(a1.UserId)
                end

                if a1.Name then
                    Name = a1.Name
                end
            end

            log:trace((string.format("%s {id: %s, name: %s}.", v1, v2, Name)))

            if a2 then
                local EmoteFinished = u30.EmoteFinished

                if u13[a1.UserId] and u13[a1.UserId][EmoteFinished] then
                    u13[a1.UserId][EmoteFinished]:Disconnect()

                    v2 = u13[a1.UserId]
                    v2[EmoteFinished] = nil
                end

                if u12[a1.UserId] and u12[a1.UserId].animationTrack then
                    v1 = ""
                    local Name_2 = ""

                    if a1 then
                        if a1.UserId then
                            v1 = tostring(a1.UserId)
                        end

                        if a1.Name then
                            Name_2 = a1.Name
                        end
                    end

                    log:trace((string.format("%s {id: %s, name: %s}.", "Pausing facial streaming animations...", v1, Name_2)))
                    u12[a1.UserId].animationTrack:AdjustWeight(0.1, 0.5)
                end

                v1 = u13[a1.UserId]
                v1[u30.EmoteFinished] = ((EmoteHelper.createEmoteFinishEvent(a1, a2, a3)):Connect(function()
                    -- Line: 225
                    -- upvalues: a1 (val), u30 (upval), u13 (upval), FaceAnimatorService (upval), u12 (upval)
                    -- upvalues: log (upval)
                    local v1, v2
                    local EmoteFinished = u30.EmoteFinished

                    if u13[a1.UserId] and u13[a1.UserId][EmoteFinished] then
                        u13[a1.UserId][EmoteFinished]:Disconnect()

                        v2 = u13[a1.UserId]
                        v2[EmoteFinished] = nil
                    end

                    local AudioAnimationEnabled = FaceAnimatorService.AudioAnimationEnabled
                        or FaceAnimatorService.VideoAnimationEnabled

                    if not AudioAnimationEnabled then
                        v1 = a1

                        if u12[v1.UserId] and u12[v1.UserId].animationTrack then
                            v2 = ""
                            local Name_2 = ""

                            if v1 then
                                if v1.UserId then
                                    v2 = tostring(v1.UserId)
                                end

                                if v1.Name then
                                    Name_2 = v1.Name
                                end
                            end

                            log:trace((string.format("%s {id: %s, name: %s}.", "Pausing facial streaming animations...", v2, Name_2)))
                            u12[v1.UserId].animationTrack:AdjustWeight(0.1, 0.5)
                        end

                        return
                    end

                    v1 = a1

                    if u12[v1.UserId] and u12[v1.UserId].animationTrack then
                        v2 = ""
                        local Name = ""

                        if v1 then
                            if v1.UserId then
                                v2 = tostring(v1.UserId)
                            end

                            if v1.Name then
                                Name = v1.Name
                            end
                        end

                        log:trace((string.format("%s {id: %s, name: %s}.", "Resuming facial streaming animations...", v2, Name)))
                        u12[v1.UserId].animationTrack:AdjustWeight(1, 0.5)
                    end
                end))
            end
        end

        local function onPlayerChatted(a1, a2)
            -- Line: 241
            -- upvalues: EmoteHelper (val), wait_2 (val), handleEmote (val)
            if if not a1.Character then nil else a1.Character:FindFirstChildOfClass("Humanoid") then
                local v1 = nil

                if string.sub(a2, 1, 3) == "/e " then
                    v1 = string.sub(a2, 4)
                elseif string.sub(a2, 1, 7) == "/emote " then
                    v1 = string.sub(a2, 8)
                end

                if v1 and EmoteHelper.LegacyDefaultEmotes[v1] then
                    wait_2(EmoteHelper.EMOTE_LOOP_TRANSITION_WAIT_TIME)

                    local v2 = EmoteHelper.getAnyActiveDefaultChatTriggeredEmoteTrack(a1)

                    if v2 then
                        handleEmote(a1, v2, true)
                    end
                end
            end
        end

        local function onAnimatorAdded(a1, a2)
            -- Line: 264
            -- upvalues: u12 (val), log (val), u30 (upval), u13 (val), createStreamAnimation (val)
            -- upvalues: EngineFeature (upval), FaceAnimatorService (val), Players (val)
            -- upvalues: FFlagFacialAnimationStreamingValidateAnimatorBeforeRemoving (upval), u14 (val)
            if not a2 then
                return
            end

            if a2.Parent and a2.Parent:IsA("Humanoid") then
                local v1

                if u12[a1.UserId] then
                    local v2 = ""
                    local Name = ""

                    if a1 then
                        if a1.UserId then
                            v2 = tostring(a1.UserId)
                        end

                        if a1.Name then
                            Name = a1.Name
                        end
                    end

                    log:trace((string.format("%s {id: %s, name: %s}.", "onAnimatorAdded already done; skipping", v2, Name)))

                    return
                end

                local AnimatorDataModelReady = u30.AnimatorDataModelReady

                if u13[a1.UserId] and u13[a1.UserId][AnimatorDataModelReady] then
                    u13[a1.UserId][AnimatorDataModelReady]:Disconnect()

                    v1 = u13[a1.UserId]
                    v1[AnimatorDataModelReady] = nil
                end

                local function u55()
                    -- Line: 282
                    -- upvalues: createStreamAnimation (upval), a2 (val), a1 (val), EngineFeature (upval), u12 (upval)
                    -- upvalues: FaceAnimatorService (upval), Players (upval), log (upval)
                    -- upvalues: FFlagFacialAnimationStreamingValidateAnimatorBeforeRemoving (upval), u14 (upval)
                    local v1 = {animation = createStreamAnimation()}

                    if not game:GetEngineFeature("UseNewLoadStreamAnimationAPI") then
                        v1.animationTrack = a2:LoadStreamAnimation(v1.animation)
                    else
                        v1.animationTrack = a2:LoadStreamAnimationV2(v1.animation, a1)
                    end

                    if EngineFeature and not v1.animationTrack then
                        return
                    end

                    v1.animationTrack.Priority = Enum.AnimationPriority.Idle
                    v1.animationTrack:Play(0.1, 1)

                    u12[a1.UserId] = v1
                    local AudioAnimationEnabled = FaceAnimatorService.AudioAnimationEnabled
                        or FaceAnimatorService.VideoAnimationEnabled

                    if a1 == Players.LocalPlayer and not AudioAnimationEnabled then
                        local v2 = a1

                        if u12[v2.UserId] and u12[v2.UserId].animationTrack then
                            local v3 = ""
                            local Name = ""

                            if v2 then
                                if v2.UserId then
                                    v3 = tostring(v2.UserId)
                                end

                                if v2.Name then
                                    Name = v2.Name
                                end
                            end

                            log:trace((string.format("%s {id: %s, name: %s}.", "Pausing facial streaming animations...", v3, Name)))
                            u12[v2.UserId].animationTrack:AdjustWeight(0.1, 0.5)
                        end
                    end

                    if FFlagFacialAnimationStreamingValidateAnimatorBeforeRemoving then
                        u14[a1.UserId] = a2
                    end
                end

                if a2:IsDescendantOf(game) then
                    u55()
                    return
                end

                v1 = u13[a1.UserId]
                v1[u30.AnimatorDataModelReady] = (a2.AncestryChanged:Connect(function(a1_2, a2_2)
                    -- Line: 320
                    -- upvalues: a2 (val), a1 (val), u30 (upval), u13 (upval), u55 (val)
                    if a2:IsDescendantOf(game) then
                        local AnimatorDataModelReady = u30.AnimatorDataModelReady

                        if u13[a1.UserId] and u13[a1.UserId][AnimatorDataModelReady] then
                            u13[a1.UserId][AnimatorDataModelReady]:Disconnect()

                            local v1 = u13[a1.UserId]
                            v1[AnimatorDataModelReady] = nil
                        end

                        u55()
                    end
                end))
            end
        end

        local function onHumanoidAdded(a1, a2)
            -- Line: 332
            -- upvalues: u30 (upval), u13 (val), handleEmote (val), FFlagStopStreamTrackOnDeath (upval)
            -- upvalues: clearCharacterAnimations (val)
            local v1

            if not a2 then
                return
            end

            local PlayerEmoted = u30.PlayerEmoted

            if u13[a1.UserId] and u13[a1.UserId][PlayerEmoted] then
                u13[a1.UserId][PlayerEmoted]:Disconnect()

                v1 = u13[a1.UserId]
                v1[PlayerEmoted] = nil
            end

            local v2 = u13[a1.UserId]
            v2[u30.PlayerEmoted] = (a2.EmoteTriggered:Connect(function(a1_2, a2)
                -- Line: 340
                -- upvalues: handleEmote (upval), a1 (val)
                if a1_2 then
                    handleEmote(a1, a2, false)
                end
            end))

            if FFlagStopStreamTrackOnDeath then
                local PlayerDied = u30.PlayerDied

                if u13[a1.UserId] and u13[a1.UserId][PlayerDied] then
                    u13[a1.UserId][PlayerDied]:Disconnect()

                    v1 = u13[a1.UserId]
                    v1[PlayerDied] = nil
                end

                v2 = u13[a1.UserId]
                v2[u30.PlayerDied] = (a2.Died:Connect(function()
                    -- Line: 350
                    -- upvalues: clearCharacterAnimations (upval), a1 (val)
                    clearCharacterAnimations(a1)
                end))
            end
        end

        local function onFaceControlsAdded(a1, a2)
            -- Line: 356
            -- upvalues: FFlagFacialAnimationStreamingIfNoDynamicHeadDisableA2C (upval), Players (val), u15 (val)
            -- upvalues: VoiceChatServiceManager (val), log (val), FaceAnimatorService (val)
            local v1
            assert(FFlagFacialAnimationStreamingIfNoDynamicHeadDisableA2C)

            if a1 ~= Players.LocalPlayer then
                return
            end

            if u15[a1.UserId] ~= nil and a2 == u15[a1.UserId] then
                return
            end

            u15[a1.UserId] = a2

            if u15[a1.UserId] then
                local v2

                if not VoiceChatServiceManager or not (VoiceChatServiceManager.localMuted == false) then
                    v2 = ""
                    local Name_2 = ""

                    if a1 then
                        if a1.UserId then
                            v2 = tostring(a1.UserId)
                        end

                        if a1.Name then
                            Name_2 = a1.Name
                        end
                    end

                    log:trace((string.format("%s {id: %s, name: %s}.", "FaceControls found -> won't enable A2C (Mic is MUTED)...", v2, Name_2)))

                    return
                end

                v2 = ""
                local Name = ""

                if a1 then
                    if a1.UserId then
                        v2 = tostring(a1.UserId)
                    end

                    if a1.Name then
                        Name = a1.Name
                    end
                end

                log:trace((string.format("%s {id: %s, name: %s}.", "FaceControls found -> enabling A2C (Mic is ON)...", v2, Name)))

                FaceAnimatorService.AudioAnimationEnabled = true

                return
            end

            if not FaceAnimatorService.AudioAnimationEnabled then
                v1 = ""
                local Name_4 = ""

                if a1 then
                    if a1.UserId then
                        v1 = tostring(a1.UserId)
                    end

                    if a1.Name then
                        Name_4 = a1.Name
                    end
                end

                log:trace((string.format("%s {id: %s, name: %s}.", "FaceControls NOT found -> won't disable A2C (already is disabled)...", v1, Name_4)))

                return
            end

            v1 = ""
            local Name_3 = ""

            if a1 then
                if a1.UserId then
                    v1 = tostring(a1.UserId)
                end

                if a1.Name then
                    Name_3 = a1.Name
                end
            end

            log:trace((string.format("%s {id: %s, name: %s}.", "FaceControls NOT found -> disabling A2C...", v1, Name_3)))

            FaceAnimatorService.AudioAnimationEnabled = false
        end

        local function onCharacterDescendantAdded(a1, a2)
            -- Line: 392
            -- upvalues: onAnimatorAdded (val), onHumanoidAdded (val)
            -- upvalues: FFlagFacialAnimationStreamingIfNoDynamicHeadDisableA2C (upval), onFaceControlsAdded (val)
            -- upvalues: getPlayerFaceControls (val)
            if a2:IsDescendantOf(game) then
                if a2:IsA("Animator") then
                    onAnimatorAdded(a1, a2)
                    return
                end

                if a2:IsA("Humanoid") then
                    onHumanoidAdded(a1, a2)
                    return
                end

                if FFlagFacialAnimationStreamingIfNoDynamicHeadDisableA2C
                    and a2:IsA("MeshPart")
                    and a2.Name == "Head" then
                    onFaceControlsAdded(a1, getPlayerFaceControls(a1))
                    return
                end

                if FFlagFacialAnimationStreamingIfNoDynamicHeadDisableA2C and a2:IsA("FaceControls") then
                    onFaceControlsAdded(a1, a2)
                end
            end
        end

        local function onCharacterDescendantRemoving(a1, a2)
            -- Line: 410
            -- upvalues: FFlagFacialAnimationStreamingValidateAnimatorBeforeRemoving (upval), u14 (val), u30 (upval)
            -- upvalues: u13 (val), clearCharacterAnimations (val)
            -- upvalues: FFlagFacialAnimationStreamingSearchForReplacementWhenRemovingAnimator (upval)
            -- upvalues: onAnimatorAdded (val), FFlagStopStreamTrackOnDeath (upval)
            -- upvalues: FFlagFacialAnimationStreamingIfNoDynamicHeadDisableA2C (upval), onFaceControlsAdded (val)
            -- upvalues: getPlayerFaceControls (val)
            local v1

            if a2:IsA("Animator") then
                if not FFlagFacialAnimationStreamingValidateAnimatorBeforeRemoving then
                    local AnimatorDataModelReady_2 = u30.AnimatorDataModelReady

                    if u13[a1.UserId] and u13[a1.UserId][AnimatorDataModelReady_2] then
                        u13[a1.UserId][AnimatorDataModelReady_2]:Disconnect()

                        v1 = u13[a1.UserId]
                        v1[AnimatorDataModelReady_2] = nil
                    end

                    clearCharacterAnimations(a1)

                    return
                end

                if a2 == u14[a1.UserId] then
                    local AnimatorDataModelReady = u30.AnimatorDataModelReady

                    if u13[a1.UserId] and u13[a1.UserId][AnimatorDataModelReady] then
                        u13[a1.UserId][AnimatorDataModelReady]:Disconnect()

                        v1 = u13[a1.UserId]
                        v1[AnimatorDataModelReady] = nil
                    end

                    clearCharacterAnimations(a1)

                    u14[a1.UserId] = nil

                    if FFlagFacialAnimationStreamingSearchForReplacementWhenRemovingAnimator then
                        local Humanoid = if not a1.Character then
                            nil
                        else
                            a1.Character:FindFirstChildOfClass("Humanoid")
                        local v2 = if not Humanoid then nil else Humanoid:FindFirstChildOfClass("Animator")

                        if v2 then
                            onAnimatorAdded(a1, v2)
                            return
                        end
                    end
                end

                return
            end

            if not a2:IsA("Humanoid") then
                if FFlagFacialAnimationStreamingIfNoDynamicHeadDisableA2C then
                    if not a2:IsA("MeshPart") then
                        if a2:IsA("FaceControls") then
                            onFaceControlsAdded(a1, getPlayerFaceControls(a1))
                        end
                    elseif a2.Name == "Head" or a2:IsA("FaceControls") then
                        onFaceControlsAdded(a1, getPlayerFaceControls(a1))
                    end
                end

                return
            end

            local PlayerEmoted = u30.PlayerEmoted

            if u13[a1.UserId] and u13[a1.UserId][PlayerEmoted] then
                u13[a1.UserId][PlayerEmoted]:Disconnect()

                v1 = u13[a1.UserId]
                v1[PlayerEmoted] = nil
            end

            if FFlagStopStreamTrackOnDeath then
                local PlayerDied = u30.PlayerDied

                if u13[a1.UserId] and u13[a1.UserId][PlayerDied] then
                    u13[a1.UserId][PlayerDied]:Disconnect()

                    v1 = u13[a1.UserId]
                    v1[PlayerDied] = nil
                end
            end
        end

        local function onCharacterAdded(a1, a2)
            -- Line: 443
            -- upvalues: log (val), FFlagFacialAnimationStreamingClearCharacterConnections (upval), u16 (val)
            -- upvalues: u30 (upval), u13 (val), onCharacterDescendantAdded (val), onCharacterDescendantRemoving (val)
            -- upvalues: FFlagFacialAnimationStreamingIfNoDynamicHeadDisableA2C (upval), onFaceControlsAdded (val)
            -- upvalues: getPlayerFaceControls (val), onHumanoidAdded (val), getPlayerHumanoid (val)
            -- upvalues: onAnimatorAdded (val), getPlayerAnimator (val)
            local v1
            local v2 = ""
            local Name = ""

            if a1 then
                if a1.UserId then
                    v2 = tostring(a1.UserId)
                end

                if a1.Name then
                    Name = a1.Name
                end
            end

            log:trace((string.format("%s {id: %s, name: %s}.", "Player character added", v2, Name)))

            if FFlagFacialAnimationStreamingClearCharacterConnections then
                u16[a1.UserId] = a2
            end

            local CharacterDescendantAdded = u30.CharacterDescendantAdded

            if u13[a1.UserId] and u13[a1.UserId][CharacterDescendantAdded] then
                u13[a1.UserId][CharacterDescendantAdded]:Disconnect()

                v1 = u13[a1.UserId]
                v1[CharacterDescendantAdded] = nil
            end

            local CharacterDescendantRemoving = u30.CharacterDescendantRemoving

            if u13[a1.UserId] and u13[a1.UserId][CharacterDescendantRemoving] then
                u13[a1.UserId][CharacterDescendantRemoving]:Disconnect()

                v1 = u13[a1.UserId]
                v1[CharacterDescendantRemoving] = nil
            end

            v2 = u13[a1.UserId]
            v2[u30.CharacterDescendantAdded] = (a2.DescendantAdded:Connect(function(a1_2)
                -- Line: 456
                -- upvalues: onCharacterDescendantAdded (upval), a1 (val)
                onCharacterDescendantAdded(a1, a1_2)
            end))
            v2 = u13[a1.UserId]
            v2[u30.CharacterDescendantRemoving] = (a2.DescendantRemoving:Connect(function(a1_2)
                -- Line: 461
                -- upvalues: onCharacterDescendantRemoving (upval), a1 (val)
                onCharacterDescendantRemoving(a1, a1_2)
            end))

            if FFlagFacialAnimationStreamingIfNoDynamicHeadDisableA2C then
                onFaceControlsAdded(a1, getPlayerFaceControls(a1))
            end

            onHumanoidAdded(a1, getPlayerHumanoid(a1))
            onAnimatorAdded(a1, getPlayerAnimator(a1))
        end

        local function onCharacterRemoving(a1, a2)
            -- Line: 475
            -- upvalues: log (val), FFlagFacialAnimationStreamingClearCharacterConnections (upval), u16 (val)
            -- upvalues: u31 (upval), u13 (val), FFlagFacialAnimationStreamingClearAllConnectionsFix2 (upval)
            -- upvalues: u30 (upval), clearAllConnections (val), clearCharacterAnimations (val)
            local v1, v2
            local v3 = ""
            local Name = ""

            if a1 then
                if a1.UserId then
                    v3 = tostring(a1.UserId)
                end

                if a1.Name then
                    Name = a1.Name
                end
            end

            log:trace((string.format("%s {id: %s, name: %s}.", "Player character removing", v3, Name)))

            if not FFlagFacialAnimationStreamingClearCharacterConnections then
                if not FFlagFacialAnimationStreamingClearAllConnectionsFix2 then
                    clearAllConnections(a1)
                else
                    local CharacterDescendantAdded = u30.CharacterDescendantAdded

                    if u13[a1.UserId] and u13[a1.UserId][CharacterDescendantAdded] then
                        u13[a1.UserId][CharacterDescendantAdded]:Disconnect()

                        v1 = u13[a1.UserId]
                        v1[CharacterDescendantAdded] = nil
                    end

                    local CharacterDescendantRemoving = u30.CharacterDescendantRemoving

                    if u13[a1.UserId] and u13[a1.UserId][CharacterDescendantRemoving] then
                        u13[a1.UserId][CharacterDescendantRemoving]:Disconnect()

                        v1 = u13[a1.UserId]
                        v1[CharacterDescendantRemoving] = nil
                    end
                end

                clearCharacterAnimations(a1)

                return
            end

            v3 = u16[a1.UserId]

            if v3 ~= nil and a2 ~= v3 then
                v1 = ""
                local Name_2 = ""

                if a1 then
                    if a1.UserId then
                        v1 = tostring(a1.UserId)
                    end

                    if a1.Name then
                        Name_2 = a1.Name
                    end
                end

                log:trace((string.format("%s {id: %s, name: %s}.", "Ignoring removal of a character that is no longer bound", v1, Name_2)))

                return
            end

            u16[a1.UserId] = nil

            for i, j in u31 do
                if u13[a1.UserId] and u13[a1.UserId][j] then
                    u13[a1.UserId][j]:Disconnect()

                    v2 = u13[a1.UserId]
                    v2[j] = nil
                end
            end

            clearCharacterAnimations(a1)
        end

        local function playerUpdate(a1)
            -- Line: 502
            -- upvalues: log (val), u11 (val), u38 (upval), u12 (val), clearAllConnections (val), onCharacterAdded (val)
            -- upvalues: u13 (val), u30 (upval), onCharacterRemoving (val), onPlayerChatted (val)
            -- upvalues: clearCharacterAnimations (val), FFlagFacialAnimationStreamingClearCharacterConnections (upval)
            -- upvalues: u14 (val), u15 (val), u16 (val)
            local v1
            local v2 = ""
            local Name = ""

            if a1 then
                if a1.UserId then
                    v2 = tostring(a1.UserId)
                end

                if a1.Name then
                    Name = a1.Name
                end
            end

            log:trace((string.format("%s {id: %s, name: %s}.", "Player update", v2, Name)))

            v2 = u11[a1.UserId]

            if u38 and v2 and u12[a1.UserId] then
                v1 = ""
                local Name_2 = ""

                if a1 then
                    if a1.UserId then
                        v1 = tostring(a1.UserId)
                    end

                    if a1.Name then
                        Name_2 = a1.Name
                    end
                end

                log:trace((string.format("%s {id: %s, name: %s}.", "Player already setup", v1, Name_2)))

                return
            end

            clearAllConnections(a1)

            if not v2 then
                v1 = ""
                local Name_5 = ""

                if a1 then
                    if a1.UserId then
                        v1 = tostring(a1.UserId)
                    end

                    if a1.Name then
                        Name_5 = a1.Name
                    end
                end

                log:trace((string.format("%s {id: %s, name: %s}.", "Player update - left", v1, Name_5)))
                clearCharacterAnimations(a1)

                if FFlagFacialAnimationStreamingClearCharacterConnections then
                    u13[a1.UserId] = nil
                    u14[a1.UserId] = nil
                    u15[a1.UserId] = nil
                    u16[a1.UserId] = nil
                end

                return
            end

            if not u38 and u12[a1.UserId] then
                v1 = ""
                local Name_3 = ""

                if a1 then
                    if a1.UserId then
                        v1 = tostring(a1.UserId)
                    end

                    if a1.Name then
                        Name_3 = a1.Name
                    end
                end

                log:trace((string.format("%s {id: %s, name: %s}.", "Player already setup", v1, Name_3)))

                return
            end

            v1 = ""
            local Name_4 = ""

            if a1 then
                if a1.UserId then
                    v1 = tostring(a1.UserId)
                end

                if a1.Name then
                    Name_4 = a1.Name
                end
            end

            log:trace((string.format("%s {id: %s, name: %s}.", "Player update - joined", v1, Name_4)))

            if a1.Character then
                onCharacterAdded(a1, a1.Character)
            end

            v1 = u13[a1.UserId]
            v1[u30.CharacterAdded] = (a1.CharacterAdded:Connect(function(a1_2)
                -- Line: 531
                -- upvalues: onCharacterAdded (upval), a1 (val)
                onCharacterAdded(a1, a1_2)
            end))
            v1 = u13[a1.UserId]
            v1[u30.CharacterRemoving] = (a1.CharacterRemoving:Connect(function(a1_2)
                -- Line: 536
                -- upvalues: onCharacterRemoving (upval), a1 (val)
                onCharacterRemoving(a1, a1_2)
            end))
            v1 = u13[a1.UserId]
            v1[u30.PlayerChatted] = (a1.Chatted:Connect(function(a1_2)
                -- Line: 540
                -- upvalues: onPlayerChatted (upval), a1 (val)
                onPlayerChatted(a1, a1_2)
            end))
        end

        local u51 = {}

        function u51.setPlayerJoinedGame(a1, a2)
            -- Line: 565
            -- upvalues: u11 (val), playerUpdate (val)
            -- types: a2: boolean
            local v1 = if not a2 then nil else true
            u11[a1.UserId] = v1

            playerUpdate(a1)
        end

        function u51.joinAllExistingPlayers() -- Line: 570; upvalues: Players (val), u51 (val), log (val)
            for i, v in ipairs(Players:GetPlayers()) do
                u51.setPlayerJoinedGame(v, true)
            end

            Players.PlayerRemoving:Connect(function(a1) -- Line: 575; upvalues: log (upval), u51 (upval)
                local v1 = ""
                local Name = ""

                if a1 then
                    if a1.UserId then
                        v1 = tostring(a1.UserId)
                    end

                    if a1.Name then
                        Name = a1.Name
                    end
                end

                log:trace((string.format("%s {id: %s, name: %s}.", "Player leaving game", v1, Name)))
                u51.setPlayerJoinedGame(a1, false)
            end)

            Players.PlayerAdded:Connect(function(a1) -- Line: 580; upvalues: log (upval), u51 (upval)
                local v1 = ""
                local Name = ""

                if a1 then
                    if a1.UserId then
                        v1 = tostring(a1.UserId)
                    end

                    if a1.Name then
                        Name = a1.Name
                    end
                end

                log:trace((string.format("%s {id: %s, name: %s}.", "Player joining game", v1, Name)))
                u51.setPlayerJoinedGame(a1, true)
            end)
        end

        function u51.leaveAllPlayers() -- Line: 586; upvalues: Players (val), u51 (val)
            for i, v in ipairs(Players:GetPlayers()) do
                u51.setPlayerJoinedGame(v, false)
            end
        end

        u51.playerUpdate = playerUpdate

        function u51.toggleMute(a1, a2) -- Line: 557; upvalues: u12 (val)
            if u12[a1] and u12[a1].animationTrack then
                u12[a1].animationTrack:TogglePause(a2)
            end
        end

        function u51.updateStreamTrackStatus()
            -- Line: 195
            -- upvalues: Players (val), FaceAnimatorService (val), u12 (val), log (val)
            local v1
            local LocalPlayer = Players.LocalPlayer

            if not LocalPlayer then
                return
            end

            local AudioAnimationEnabled = FaceAnimatorService.AudioAnimationEnabled
                or FaceAnimatorService.VideoAnimationEnabled

            if not AudioAnimationEnabled then
                if u12[LocalPlayer.UserId] and u12[LocalPlayer.UserId].animationTrack then
                    v1 = ""
                    local Name_2 = ""

                    if LocalPlayer then
                        if LocalPlayer.UserId then
                            v1 = tostring(LocalPlayer.UserId)
                        end

                        if LocalPlayer.Name then
                            Name_2 = LocalPlayer.Name
                        end
                    end

                    log:trace((string.format("%s {id: %s, name: %s}.", "Pausing facial streaming animations...", v1, Name_2)))
                    u12[LocalPlayer.UserId].animationTrack:AdjustWeight(0.1, 0.5)
                end

                return
            end

            if u12[LocalPlayer.UserId] and u12[LocalPlayer.UserId].animationTrack then
                v1 = ""
                local Name = ""

                if LocalPlayer then
                    if LocalPlayer.UserId then
                        v1 = tostring(LocalPlayer.UserId)
                    end

                    if LocalPlayer.Name then
                        Name = LocalPlayer.Name
                    end
                end

                log:trace((string.format("%s {id: %s, name: %s}.", "Resuming facial streaming animations...", v1, Name)))
                u12[LocalPlayer.UserId].animationTrack:AdjustWeight(1, 0.5)
            end
        end

        u51.getPlayerFaceControls = getPlayerFaceControls

        function u51.getStreamTrack(a1) -- Line: 598; upvalues: u12 (val)
            local v1 = u12[a1]

            if v1 then
                return v1.animationTrack
            end

            return nil
        end

        function u51.getConnectionCount(a1) -- Line: 603; upvalues: u13 (val)
            local v1 = 0

            for i in u13[a1] or {} do
                v1 = v1 + 1
            end

            return v1
        end

        function u51.getTrackedAnimator(a1) -- Line: 611; upvalues: u14 (val)
            return u14[a1]
        end

        function u51.hasPlayerState(a1) -- Line: 615; upvalues: u13 (val), u14 (val), u15 (val), u16 (val), u12 (val)
            local v1 = true

            if u13[a1] == nil then
                v1 = true

                if u14[a1] == nil then
                    v1 = true

                    if u15[a1] == nil then
                        v1 = true

                        if u16[a1] == nil then
                            v1 = u12[a1] ~= nil
                        end
                    end
                end
            end

            return v1
        end

        return u51
    end,
}