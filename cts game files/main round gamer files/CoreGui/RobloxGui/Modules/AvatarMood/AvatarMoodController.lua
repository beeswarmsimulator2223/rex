-- Script path: game:GetService("CoreGui").RobloxGui.Modules.AvatarMood.AvatarMoodController
-- Decompile time: 29.50 ms

local u0 = {
    EmoteStopped = "currentEmoteTrackStopped",
    EmoteKeyframeReached = "emoteKeyframeReached",
    AnimationInstanceChanged = "animationInstanceChanged",
    EmoteTriggered = "localEmote",
    AnimateScriptAdded = "animateScriptAdded",
    AnimateScriptMoodAdded = "animateScriptMoodAdded",
    AnimateScriptMoodRemoved = "animateScriptMoodRemoved",
    MoodChildAdded = "moodChildAdded",
    HeadChildAdded = "headChildAdded",
    CharacterHumanoidAdded = "characterHumanoidAdded",
    HumanoidAnimatorAdded = "humanoidAnimatorAdded",
    CharacterChildAdded = "characterChildAdded",
    CharacterChildRemoved = "characterChildRemoved",
    DescendantAdded = "DescendantAdded",
    DescendantRemoving = "DescendantRemoving",
    AnimationStreamTrackPlayed = "AnimationStreamTrackPlayed",
    StreamTrackStopped = "StreamTrackStopped",
}
local u1 = {
    wave = true,
    point = true,
    dance = true,
    dance2 = true,
    dance3 = true,
    laugh = true,
    cheer = true,
}

return {
    EMOTE_LOOP_TRANSITION_TIME = 0.3,
    MOOD_START_DELAY = 0.1,
    new = function(a1) -- Line: 55; upvalues: u0 (val), u1 (val); types: a1: table
        local checkEmotePlaying, updateCharacterMood
        local localPlayer = a1.localPlayer
        local wait_2 = a1.wait

        if not wait_2 then
            wait_2 = wait
        end

        local delay = a1.delay

        if not delay then
            delay = task.delay
        end

        local u7 = nil
        local u8 = nil
        local Core = Enum.AnimationPriority.Core
        local u10 = nil
        local u11 = true
        local u12 = false
        local u13 = {}

        local function getPlayerHumanoid(a1) -- Line: 69
            if a1.Character then
                return a1.Character:FindFirstChildOfClass("Humanoid")
            end

            return nil
        end

        local function getPlayerAnimator(a1) -- Line: 77
            local Humanoid = if not a1.Character then
                nil
            else
                a1.Character:FindFirstChildOfClass("Humanoid")

            if Humanoid then
                return Humanoid:FindFirstChildOfClass("Animator")
            end

            return nil
        end

        local function switchPriority(a1) -- Line: 86; upvalues: Core (ref), u8 (ref)
            if u8 then
                u8.Priority = a1
            end
        end

        local function disconnectAndRemoveConnection(a1) -- Line: 93; upvalues: u13 (val)
            if u13[a1] ~= nil then
                u13[a1]:Disconnect()

                u13[a1] = nil
            end
        end

        local function resumeMoodAfterEmote() -- Line: 100; upvalues: u10 (ref), u8 (ref), u13 (val)
            u10 = nil

            if u8 ~= nil then
                u8:Play()
            end

            if u13.currentEmoteTrackStopped ~= nil then
                u13.currentEmoteTrackStopped:Disconnect()

                u13.currentEmoteTrackStopped = nil
            end

            if u13.emoteKeyframeReached ~= nil then
                u13.emoteKeyframeReached:Disconnect()

                u13.emoteKeyframeReached = nil
            end
        end

        local function onEmoteTriggered(a1, a2)
            -- Line: 110
            -- upvalues: u11 (ref), u8 (ref), u10 (ref), u12 (ref), u13 (val), u0 (upval)
            if u11 and u8 ~= nil then
                if a1 and a2 then
                    u8:Stop()

                    u10 = a2
                    u12 = true

                    if u13.currentEmoteTrackStopped ~= nil then
                        u13.currentEmoteTrackStopped:Disconnect()

                        u13.currentEmoteTrackStopped = nil
                    end

                    if u13.emoteKeyframeReached ~= nil then
                        u13.emoteKeyframeReached:Disconnect()

                        u13.emoteKeyframeReached = nil
                    end

                    u13.currentEmoteTrackStopped = u10.Stopped:Connect(function()
                        -- Line: 122
                        -- upvalues: u10 (upval), u8 (upval), u0 (upval), u13 (upval), u12 (upval)
                        u10 = nil

                        if u8 ~= nil then
                            u8:Play()
                        end

                        local EmoteStopped = u0.EmoteStopped

                        if u13[EmoteStopped] ~= nil then
                            u13[EmoteStopped]:Disconnect()

                            u13[EmoteStopped] = nil
                        end

                        local EmoteKeyframeReached = u0.EmoteKeyframeReached

                        if u13[EmoteKeyframeReached] ~= nil then
                            u13[EmoteKeyframeReached]:Disconnect()

                            u13[EmoteKeyframeReached] = nil
                        end

                        u12 = false
                    end)
                    u13.emoteKeyframeReached = u10.KeyframeReached:Connect(function(a1)
                        -- Line: 128
                        -- upvalues: u10 (upval), u8 (upval), u0 (upval), u13 (upval), u12 (upval)
                        if a1 == "End" and not u10.Looped then
                            u10 = nil

                            if u8 ~= nil then
                                u8:Play()
                            end

                            local EmoteStopped = u0.EmoteStopped

                            if u13[EmoteStopped] ~= nil then
                                u13[EmoteStopped]:Disconnect()

                                u13[EmoteStopped] = nil
                            end

                            local EmoteKeyframeReached = u0.EmoteKeyframeReached

                            if u13[EmoteKeyframeReached] ~= nil then
                                u13[EmoteKeyframeReached]:Disconnect()

                                u13[EmoteKeyframeReached] = nil
                            end

                            u12 = false
                        end
                    end)
                end
            end
        end

        function checkEmotePlaying(a1)
            -- Line: 138
            -- upvalues: u1 (upval), u13 (val), u10 (ref), u12 (ref), u8 (ref), wait_2 (val), checkEmotePlaying (ref)
            -- upvalues: u0 (upval)
            local Name
            local v1 = false

            for k, v in pairs((a1:GetPlayingAnimationTracks())) do
                if v.IsPlaying and v.Animation.Parent then
                    Name = v.Animation.Parent.Name

                    if u1[Name] then
                        if u13.currentEmoteTrackStopped ~= nil then
                            u13.currentEmoteTrackStopped:Disconnect()

                            u13.currentEmoteTrackStopped = nil
                        end

                        if u13.emoteKeyframeReached ~= nil then
                            u13.emoteKeyframeReached:Disconnect()

                            u13.emoteKeyframeReached = nil
                        end

                        u10 = v
                        u12 = false

                        u8:Stop()

                        u13.currentEmoteTrackStopped = u10.Stopped:Connect(function()
                            -- Line: 157
                            -- upvalues: wait_2 (upval), checkEmotePlaying (upval), a1 (val), u12 (upval), u10 (upval)
                            -- upvalues: u8 (upval), u0 (upval), u13 (upval)
                            wait_2(0.3)

                            if not checkEmotePlaying(a1) and not u12 then
                                u10 = nil

                                if u8 ~= nil then
                                    u8:Play()
                                end

                                local EmoteStopped = u0.EmoteStopped

                                if u13[EmoteStopped] ~= nil then
                                    u13[EmoteStopped]:Disconnect()

                                    u13[EmoteStopped] = nil
                                end

                                local EmoteKeyframeReached = u0.EmoteKeyframeReached

                                if u13[EmoteKeyframeReached] ~= nil then
                                    u13[EmoteKeyframeReached]:Disconnect()

                                    u13[EmoteKeyframeReached] = nil
                                end
                            end
                        end)
                        u13.emoteKeyframeReached = u10.KeyframeReached:Connect(function(a1_2)
                            -- Line: 167
                            -- upvalues: wait_2 (upval), checkEmotePlaying (upval), a1 (val), u12 (upval), u10 (upval)
                            -- upvalues: u8 (upval), u0 (upval), u13 (upval)
                            if a1_2 == "End" then
                                wait_2(0.3)

                                if not checkEmotePlaying(a1) and not u12 then
                                    u10 = nil

                                    if u8 ~= nil then
                                        u8:Play()
                                    end

                                    local EmoteStopped = u0.EmoteStopped

                                    if u13[EmoteStopped] ~= nil then
                                        u13[EmoteStopped]:Disconnect()

                                        u13[EmoteStopped] = nil
                                    end

                                    local EmoteKeyframeReached = u0.EmoteKeyframeReached

                                    if u13[EmoteKeyframeReached] ~= nil then
                                        u13[EmoteKeyframeReached]:Disconnect()

                                        u13[EmoteKeyframeReached] = nil
                                    end
                                end
                            end
                        end)
                        v1 = true
                    end
                end
            end

            return v1
        end

        local function stopAndDestroyCurrentMoodTrack() -- Line: 207; upvalues: u8 (ref)
            if u8 ~= nil then
                u8:Stop()
                u8:Destroy()

                u8 = nil
            end
        end

        local function stopAndDestroyCurrentMoodTrackConnections()
            -- Line: 215
            -- upvalues: u8 (ref), u13 (val), u7 (ref)
            if u8 ~= nil then
                u8:Stop()
                u8:Destroy()

                u8 = nil
            end

            if u13.currentEmoteTrackStopped ~= nil then
                u13.currentEmoteTrackStopped:Disconnect()

                u13.currentEmoteTrackStopped = nil
            end

            if u13.emoteKeyframeReached ~= nil then
                u13.emoteKeyframeReached:Disconnect()

                u13.emoteKeyframeReached = nil
            end

            if u13.animationInstanceChanged ~= nil then
                u13.animationInstanceChanged:Disconnect()

                u13.animationInstanceChanged = nil
            end

            if u13.localEmote ~= nil then
                u13.localEmote:Disconnect()

                u13.localEmote = nil
            end

            u7 = nil
        end

        local function updateCharacterMoodOnAnimatorAdded(a1, a2, a3, a4)
            -- Line: 224
            -- upvalues: u8 (ref), u7 (ref), Core (ref), delay (val), u10 (ref), u13 (val), onEmoteTriggered (val)
            u8 = a4:LoadAnimation(u7)
            u8.Priority = Core

            delay(
                0.1,
                function()
                    -- Line: 231
                    -- upvalues: u10 (upval), u7 (upval), u8 (upval), a4 (val), Core (upval), u13 (upval), a3 (val)
                    -- upvalues: onEmoteTriggered (upval)
                    if u10 == nil and u7 then
                        if not u8 then
                            u8 = a4:LoadAnimation(u7)
                        end

                        if u8 then
                            u8.Priority = Core
                            u8:Play()
                        end
                    end

                    if u13.localEmote ~= nil then
                        u13.localEmote:Disconnect()

                        u13.localEmote = nil
                    end

                    u13.localEmote = a3.EmoteTriggered:Connect(onEmoteTriggered)
                end
            )
        end

        local function updateCharacterMoodOnHumanoidAdded(a1, a2, a3)
            -- Line: 251
            -- upvalues: u8 (ref), u7 (ref), Core (ref), delay (val), u10 (ref), u13 (val), onEmoteTriggered (val)
            local Animator = a3:FindFirstChild("Animator")

            if Animator then
                u8 = Animator:LoadAnimation(u7)
                u8.Priority = Core

                delay(
                    0.1,
                    function()
                        -- Line: 231
                        -- upvalues: u10 (upval), u7 (upval), u8 (upval), Animator (val), Core (upval), u13 (upval)
                        -- upvalues: a3 (val), onEmoteTriggered (upval)
                        if u10 == nil and u7 then
                            if not u8 then
                                u8 = Animator:LoadAnimation(u7)
                            end

                            if u8 then
                                u8.Priority = Core
                                u8:Play()
                            end
                        end

                        if u13.localEmote ~= nil then
                            u13.localEmote:Disconnect()

                            u13.localEmote = nil
                        end

                        u13.localEmote = a3.EmoteTriggered:Connect(onEmoteTriggered)
                    end
                )
            end

            if u13.humanoidAnimatorAdded and u13.humanoidAnimatorAdded ~= nil then
                u13.humanoidAnimatorAdded:Disconnect()

                u13.humanoidAnimatorAdded = nil
            end

            u13.humanoidAnimatorAdded = a3.ChildAdded:Connect(function(a1_2)
                -- Line: 261
                -- upvalues: a1 (val), a2 (val), a3 (val), u8 (upval), u7 (upval), Core (upval), delay (upval)
                -- upvalues: u10 (upval), u13 (upval), onEmoteTriggered (upval)
                if a1_2.Name == "Animator" then
                    local u4 = a3
                    u8 = a1_2:LoadAnimation(u7)
                    u8.Priority = Core

                    delay(
                        0.1,
                        function()
                            -- Line: 231
                            -- upvalues: u10 (upval), u7 (upval), u8 (upval), a1_2 (val), Core (upval), u13 (upval)
                            -- upvalues: u4 (val), onEmoteTriggered (upval)
                            if u10 == nil and u7 then
                                if not u8 then
                                    u8 = a1_2:LoadAnimation(u7)
                                end

                                if u8 then
                                    u8.Priority = Core
                                    u8:Play()
                                end
                            end

                            if u13.localEmote ~= nil then
                                u13.localEmote:Disconnect()

                                u13.localEmote = nil
                            end

                            u13.localEmote = u4.EmoteTriggered:Connect(onEmoteTriggered)
                        end
                    )
                end
            end)
        end

        function updateCharacterMood(a1, a2)
            -- Line: 269
            -- upvalues: u11 (ref), u13 (val), u8 (ref), u7 (ref), updateCharacterMood (ref)
            -- upvalues: updateCharacterMoodOnHumanoidAdded (val)
            if a1 ~= nil and a2 ~= nil and u11 then
                if u13.animationInstanceChanged and u13.animationInstanceChanged ~= nil then
                    u13.animationInstanceChanged:Disconnect()

                    u13.animationInstanceChanged = nil
                end

                if u13.characterHumanoidAdded and u13.characterHumanoidAdded ~= nil then
                    u13.characterHumanoidAdded:Disconnect()

                    u13.characterHumanoidAdded = nil
                end

                if u8 ~= nil then
                    u8:Stop()
                    u8:Destroy()

                    u8 = nil
                end

                u13.animationInstanceChanged = a2.Changed:Connect(function(a1_2)
                    -- Line: 286
                    -- upvalues: updateCharacterMood (upval), a1 (val), a2 (val)
                    updateCharacterMood(a1, a2)
                end)
                local Humanoid = a1:FindFirstChildWhichIsA("Humanoid")

                if Humanoid then
                    updateCharacterMoodOnHumanoidAdded(a1, a2, Humanoid)
                end

                u13.characterHumanoidAdded = a1.ChildAdded:Connect(function(a1_2)
                    -- Line: 296
                    -- upvalues: updateCharacterMoodOnHumanoidAdded (upval), a1 (val), a2 (val), Humanoid (val)
                    if a1_2:IsA("Humanoid") then
                        updateCharacterMoodOnHumanoidAdded(a1, a2, Humanoid)
                    end
                end)
            end
        end

        local function initAvatarMood(a1)
            -- Line: 303
            -- upvalues: u13 (val), u11 (ref), updateCharacterMood (ref), localPlayer (val), u8 (ref), u0 (upval)
            -- upvalues: u7 (ref)
            local MoodsEnabled = a1:FindFirstChild("MoodsEnabled")

            if u13.animateScriptMoodAdded ~= nil then
                u13.animateScriptMoodAdded:Disconnect()

                u13.animateScriptMoodAdded = nil
            end

            if u13.animateScriptMoodRemoved ~= nil then
                u13.animateScriptMoodRemoved:Disconnect()

                u13.animateScriptMoodRemoved = nil
            end

            if MoodsEnabled then
                u11 = false
                return
            end

            local mood = a1:FindFirstChild("mood")

            if not mood then
                if u8 ~= nil then
                    u8:Stop()
                    u8:Destroy()

                    u8 = nil
                end

                local EmoteStopped = u0.EmoteStopped

                if u13[EmoteStopped] ~= nil then
                    u13[EmoteStopped]:Disconnect()

                    u13[EmoteStopped] = nil
                end

                local EmoteKeyframeReached = u0.EmoteKeyframeReached

                if u13[EmoteKeyframeReached] ~= nil then
                    u13[EmoteKeyframeReached]:Disconnect()

                    u13[EmoteKeyframeReached] = nil
                end

                local AnimationInstanceChanged = u0.AnimationInstanceChanged

                if u13[AnimationInstanceChanged] ~= nil then
                    u13[AnimationInstanceChanged]:Disconnect()

                    u13[AnimationInstanceChanged] = nil
                end

                local EmoteTriggered = u0.EmoteTriggered

                if u13[EmoteTriggered] ~= nil then
                    u13[EmoteTriggered]:Disconnect()

                    u13[EmoteTriggered] = nil
                end

                u7 = nil
            else
                if #mood:GetChildren() > 0 then
                    updateCharacterMood(localPlayer.Character, mood:FindFirstChildWhichIsA("Animation"))
                end

                if u13.moodChildAdded ~= nil then
                    u13.moodChildAdded:Disconnect()

                    u13.moodChildAdded = nil
                end

                u13.moodChildAdded = mood.ChildAdded:Connect(function(a1)
                    -- Line: 325
                    -- upvalues: updateCharacterMood (upval), localPlayer (upval)
                    if a1:IsA("Animation") then
                        updateCharacterMood(localPlayer.Character, a1)
                    end
                end)
            end

            u13.animateScriptMoodAdded = a1.ChildAdded:Connect(function(a1)
                -- Line: 334
                -- upvalues: updateCharacterMood (upval), localPlayer (upval), u13 (upval), u11 (upval)
                if a1.Name ~= "mood" then
                    if a1.Name == "MoodsEnabled" then
                        u11 = false
                    end

                    return
                end

                local v1 = #a1:GetChildren()

                if v1 > 0 then
                    v1 = a1:GetChildren()[1]
                    updateCharacterMood(localPlayer.Character, v1)
                end

                if u13.moodChildAdded ~= nil then
                    u13.moodChildAdded:Disconnect()

                    u13.moodChildAdded = nil
                end

                u13.moodChildAdded = a1.ChildAdded:Connect(function(a1)
                    -- Line: 344
                    -- upvalues: updateCharacterMood (upval), localPlayer (upval)
                    updateCharacterMood(localPlayer.Character, a1)
                end)
            end)
            u13.animateScriptMoodRemoved = a1.ChildRemoved:Connect(function(a1_2)
                -- Line: 352
                -- upvalues: a1 (val), updateCharacterMood (upval), localPlayer (upval), u8 (upval), u0 (upval)
                -- upvalues: u13 (upval), u7 (upval)
                if a1_2.Name == "mood" then
                    local mood = a1:FindFirstChild("mood")

                    if mood then
                        updateCharacterMood(localPlayer.Character, mood:FindFirstChildWhichIsA("Animation"))
                        return
                    end

                    if u8 ~= nil then
                        u8:Stop()
                        u8:Destroy()

                        u8 = nil
                    end

                    local EmoteStopped = u0.EmoteStopped

                    if u13[EmoteStopped] ~= nil then
                        u13[EmoteStopped]:Disconnect()

                        u13[EmoteStopped] = nil
                    end

                    local EmoteKeyframeReached = u0.EmoteKeyframeReached

                    if u13[EmoteKeyframeReached] ~= nil then
                        u13[EmoteKeyframeReached]:Disconnect()

                        u13[EmoteKeyframeReached] = nil
                    end

                    local AnimationInstanceChanged = u0.AnimationInstanceChanged

                    if u13[AnimationInstanceChanged] ~= nil then
                        u13[AnimationInstanceChanged]:Disconnect()

                        u13[AnimationInstanceChanged] = nil
                    end

                    local EmoteTriggered = u0.EmoteTriggered

                    if u13[EmoteTriggered] ~= nil then
                        u13[EmoteTriggered]:Disconnect()

                        u13[EmoteTriggered] = nil
                    end

                    u7 = nil
                end
            end)
        end

        local function waitForAnimateScript()
            -- Line: 364
            -- upvalues: localPlayer (val), initAvatarMood (val), u13 (val)
            local Animate = localPlayer.Character:FindFirstChild("Animate")

            if Animate then
                initAvatarMood(Animate)
            end

            if u13.animateScriptAdded ~= nil then
                u13.animateScriptAdded:Disconnect()

                u13.animateScriptAdded = nil
            end

            u13.animateScriptAdded = localPlayer.Character.ChildAdded:Connect(function(a1)
                -- Line: 371
                -- upvalues: initAvatarMood (upval)
                if a1.Name == "Animate" then
                    initAvatarMood(a1)
                end
            end)
        end

        local function onHeadAdded(a1) -- Line: 379; upvalues: waitForAnimateScript (val), u13 (val)
            if a1:FindFirstChildWhichIsA("FaceControls") then
                waitForAnimateScript()
            end

            if u13.headChildAdded ~= nil then
                u13.headChildAdded:Disconnect()

                u13.headChildAdded = nil
            end

            u13.headChildAdded = a1.ChildAdded:Connect(function(a1)
                -- Line: 386
                -- upvalues: waitForAnimateScript (upval)
                if a1:IsA("FaceControls") then
                    waitForAnimateScript()
                end
            end)
        end

        local function syncWithStreamTrack(a1) -- Line: 393; upvalues: u13 (val), Core (ref), u8 (ref)
            if u13.StreamTrackStopped ~= nil then
                u13.StreamTrackStopped:Disconnect()

                u13.StreamTrackStopped = nil
            end

            Core = Enum.AnimationPriority.Idle

            if u8 then
                u8.Priority = Core
            end

            u13.StreamTrackStopped = a1.Stopped:Connect(function()
                -- Line: 401
                -- upvalues: u13 (upval), Core (upval), u8 (upval)
                if u13.StreamTrackStopped ~= nil then
                    u13.StreamTrackStopped:Disconnect()

                    u13.StreamTrackStopped = nil
                end

                Core = Enum.AnimationPriority.Core

                if u8 then
                    u8.Priority = Core
                end
            end)
        end

        local function onAnimatorAdded(a1) -- Line: 409; upvalues: u13 (val), u0 (upval), Core (ref), u8 (ref)
            if u13.AnimationStreamTrackPlayed ~= nil then
                u13.AnimationStreamTrackPlayed:Disconnect()

                u13.AnimationStreamTrackPlayed = nil
            end

            u13.AnimationStreamTrackPlayed = a1.AnimationStreamTrackPlayed:Connect(function(a1)
                -- Line: 414
                -- upvalues: u0 (upval), u13 (upval), Core (upval), u8 (upval)
                local StreamTrackStopped = u0.StreamTrackStopped

                if u13[StreamTrackStopped] ~= nil then
                    u13[StreamTrackStopped]:Disconnect()

                    u13[StreamTrackStopped] = nil
                end

                Core = Enum.AnimationPriority.Idle

                if u8 then
                    u8.Priority = Core
                end

                u13[u0.StreamTrackStopped] = (a1.Stopped:Connect(function()
                    -- Line: 401
                    -- upvalues: u13 (upval), Core (upval), u8 (upval)
                    if u13.StreamTrackStopped ~= nil then
                        u13.StreamTrackStopped:Disconnect()

                        u13.StreamTrackStopped = nil
                    end

                    Core = Enum.AnimationPriority.Core

                    if u8 then
                        u8.Priority = Core
                    end
                end))
            end)
            local v1 = nil

            for i, j in (a1:GetPlayingAnimationTracksCoreScript()) do
                if j:IsA("AnimationStreamTrack") then
                    v1 = j
                    break
                end
            end

            if not v1 then
                Core = Enum.AnimationPriority.Core

                if u8 then
                    u8.Priority = Core
                end

                return
            end

            local StreamTrackStopped = u0.StreamTrackStopped

            if u13[StreamTrackStopped] ~= nil then
                u13[StreamTrackStopped]:Disconnect()

                u13[StreamTrackStopped] = nil
            end

            Core = Enum.AnimationPriority.Idle

            if u8 then
                u8.Priority = Core
            end

            u13[u0.StreamTrackStopped] = (v1.Stopped:Connect(function()
                -- Line: 401
                -- upvalues: u13 (upval), Core (upval), u8 (upval)
                if u13.StreamTrackStopped ~= nil then
                    u13.StreamTrackStopped:Disconnect()

                    u13.StreamTrackStopped = nil
                end

                Core = Enum.AnimationPriority.Core

                if u8 then
                    u8.Priority = Core
                end
            end))
        end

        local function onAnimatorRemoving(a1, a2)
            -- Line: 436
            -- upvalues: u13 (val), Core (ref), u8 (ref), onAnimatorAdded (val)
            if u13.AnimationStreamTrackPlayed ~= nil then
                u13.AnimationStreamTrackPlayed:Disconnect()

                u13.AnimationStreamTrackPlayed = nil
            end

            if u13.StreamTrackStopped ~= nil then
                u13.StreamTrackStopped:Disconnect()

                u13.StreamTrackStopped = nil
            end

            Core = Enum.AnimationPriority.Core

            if u8 then
                u8.Priority = Core
            end

            local Humanoid = if not a1.Character then
                nil
            else
                a1.Character:FindFirstChildOfClass("Humanoid")
            local v1 = if not Humanoid then nil else Humanoid:FindFirstChildOfClass("Animator")

            if v1 then
                onAnimatorAdded(v1)
            end
        end

        local function onCharacterAdded(a1, a2)
            -- Line: 451
            -- upvalues: onHeadAdded (val), u13 (val), u8 (ref), onAnimatorAdded (val), u0 (upval), Core (ref)
            local Head = a2:FindFirstChild("Head")

            if Head then
                onHeadAdded(Head)
            end

            u13.characterChildAdded = a2.ChildAdded:Connect(function(a1) -- Line: 457; upvalues: onHeadAdded (upval)
                if a1.Name == "Head" then
                    onHeadAdded(a1)
                end
            end)
            u13.characterChildRemoved = a2.ChildRemoved:Connect(function(a1)
                -- Line: 463
                -- upvalues: u8 (upval), a2 (val), onHeadAdded (upval)
                if a1.Name == "Head" then
                    if u8 ~= nil then
                        u8:Stop()
                        u8:Destroy()

                        u8 = nil
                    end

                    local Head = a2:FindFirstChild("Head")

                    if Head then
                        onHeadAdded(Head)
                    end
                end
            end)
            u13.DescendantAdded = a2.DescendantAdded:Connect(function(a1)
                -- Line: 473
                -- upvalues: onAnimatorAdded (upval)
                if a1:IsA("Animator") then
                    onAnimatorAdded(a1)
                end
            end)
            local Animator = a2:FindFirstChildWhichIsA("Animator", true)

            if Animator then
                onAnimatorAdded(Animator)
            end

            u13.DescendantRemoving = a2.DescendantRemoving:Connect(function(a1_2)
                -- Line: 483
                -- upvalues: a1 (val), u0 (upval), u13 (upval), Core (upval), u8 (upval), onAnimatorAdded (upval)
                if a1_2:IsA("Animator") then
                    local v1 = a1
                    local AnimationStreamTrackPlayed = u0.AnimationStreamTrackPlayed

                    if u13[AnimationStreamTrackPlayed] ~= nil then
                        u13[AnimationStreamTrackPlayed]:Disconnect()

                        u13[AnimationStreamTrackPlayed] = nil
                    end

                    local StreamTrackStopped = u0.StreamTrackStopped

                    if u13[StreamTrackStopped] ~= nil then
                        u13[StreamTrackStopped]:Disconnect()

                        u13[StreamTrackStopped] = nil
                    end

                    Core = Enum.AnimationPriority.Core

                    if u8 then
                        u8.Priority = Core
                    end

                    local Humanoid = if not v1.Character then
                        nil
                    else
                        v1.Character:FindFirstChildOfClass("Humanoid")
                    local v2 = if not Humanoid then nil else Humanoid:FindFirstChildOfClass("Animator")

                    if v2 then
                        onAnimatorAdded(v2)
                    end
                end
            end)
        end

        return {
            onCharacterAdded = function(a1) -- Line: 502; upvalues: onCharacterAdded (val), localPlayer (val)
                onCharacterAdded(localPlayer, a1)
            end,
            onCharacterRemoving = function(a1) -- Line: 490; upvalues: u8 (ref), u13 (val)
                if u8 ~= nil then
                    u8:Stop()
                    u8:Destroy()

                    u8 = nil
                end

                for k, v in pairs(u13) do
                    if v then
                        v:Disconnect()
                    end
                end

                table.clear(u13)
            end,
            onChatted = function(a1)
                -- Line: 184
                -- upvalues: u11 (ref), u8 (ref), localPlayer (val), u1 (upval), wait_2 (val), checkEmotePlaying (ref)
                if u11 and u8 ~= nil then
                    if localPlayer.Character then
                        local Humanoid = localPlayer.Character:FindFirstChildWhichIsA("Humanoid")

                        if Humanoid then
                            local v1 = ""

                            if string.sub(a1, 1, 3) == "/e " then
                                v1 = string.sub(a1, 4)
                            elseif string.sub(a1, 1, 7) == "/emote " then
                                v1 = string.sub(a1, 8)
                            end

                            if u1[v1] then
                                wait_2(0.3)
                                checkEmotePlaying(Humanoid)
                            end
                        end
                    end
                end
            end,
            getMoodTrack = function() -- Line: 509; upvalues: u8 (ref)
                return u8
            end,
            getMoodPriority = function() -- Line: 512; upvalues: Core (ref)
                return Core
            end,
            isEnabled = function() -- Line: 515; upvalues: u11 (ref)
                return u11
            end,
            getConnectionCount = function() -- Line: 518; upvalues: u13 (val)
                local v1 = 0

                for i in u13 do
                    v1 = v1 + 1
                end

                return v1
            end,
        }
    end,
}