-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Server.EmoteSkinning.EmoteSkinningController
-- Decompile time: 10.48 ms

local Flags = script.Parent.Parent.Parent.Common.Flags
local FFlagEmoteSkinningDisableUseClassLookup = require(Flags.FFlagEmoteSkinningDisableUseClassLookup)
local FFlagEmoteSkinningDisableCleanupCharacterConnections = require(Flags.FFlagEmoteSkinningDisableCleanupCharacterConnections)
local FIntUGCEmoteSkinningDisableTranslationThresholdMillistuds = require(Flags.FIntUGCEmoteSkinningDisableTranslationThresholdMillistuds)

return {
    new = function(a1)
        -- Line: 23
        -- upvalues: FIntUGCEmoteSkinningDisableTranslationThresholdMillistuds (val)
        -- upvalues: FFlagEmoteSkinningDisableCleanupCharacterConnections (val)
        -- upvalues: FFlagEmoteSkinningDisableUseClassLookup (val)
        -- types: a1: table
        local Players = a1.Players
        local InsertService = a1.InsertService
        local spawn = a1.spawn

        if not spawn then
            spawn = task.spawn
        end

        local translationThreshold = a1.translationThreshold

        if not translationThreshold then
            translationThreshold = FIntUGCEmoteSkinningDisableTranslationThresholdMillistuds * 0.001
        end

        local u9 = {}

        local function getClipMetadata(a1) -- Line: 31; upvalues: u9 (val), InsertService (val); types: a1: string
            if u9[a1] then
                return u9[a1]
            end

            local u10 = tonumber((a1:match("%d+")))

            if not u10 then
                return nil
            end

            local success, err = pcall(function() -- Line: 41; upvalues: InsertService (upval), u10 (val)
                return InsertService:LoadAsset(u10)
            end)

            if success and err then
                local AnimationClip = err:FindFirstChildWhichIsA("AnimationClip", true)

                if not AnimationClip then
                    err:Destroy()
                    return nil
                end

                local Attribute = AnimationClip:GetAttribute("isUGCEmote")
                local Attribute_2 = AnimationClip:GetAttribute("maxPartTranslation")

                err:Destroy()

                local v1 = {isUGCEmote = Attribute == true}
                v1.maxTranslation = not (typeof(Attribute_2) ~= "number") and Attribute_2 or 0
                u9[a1] = v1

                return v1
            end

            return nil
        end

        local function setAllJointsSkinning(a1, a2) -- Line: 68; types: a2: boolean
            for i, j in a1:GetDescendants() do
                if j:IsA("Motor6D")
                    or j:IsA("AnimationConstraint")
                    or j:IsA("BallSocketConstraint")
                    or j:IsA("Weld")
                    or j:IsA("RigidConstraint") then
                    j.EnableSkinning = a2
                end
            end
        end

        local u14 = {}
        local u15 = {}

        local function clearActiveEmoteConnection(a1) -- Line: 85; upvalues: u14 (val)
            if u14[a1] then
                u14[a1]:Disconnect()

                u14[a1] = nil
            end
        end

        local function clearAnimationPlayedConnection(a1) -- Line: 92; upvalues: u15 (val)
            if u15[a1] then
                u15[a1]:Disconnect()

                u15[a1] = nil
            end
        end

        local function onCharacterRemoving(a1)
            -- Line: 99
            -- upvalues: u14 (val), FFlagEmoteSkinningDisableCleanupCharacterConnections (upval), u15 (val)
            if u14[a1] then
                u14[a1]:Disconnect()

                u14[a1] = nil
            end

            if FFlagEmoteSkinningDisableCleanupCharacterConnections and u15[a1] then
                u15[a1]:Disconnect()

                u15[a1] = nil
            end
        end

        local function onAnimationPlayed(a1, a2)
            -- Line: 106
            -- upvalues: spawn (val), getClipMetadata (val), translationThreshold (val), u14 (val)
            -- upvalues: setAllJointsSkinning (val)
            local Animation = a2.Animation

            if not Animation then
                return
            end

            local AnimationId = Animation.AnimationId

            if AnimationId == "" then
                return
            end

            spawn(function()
                -- Line: 117
                -- upvalues: getClipMetadata (upval), AnimationId (val), translationThreshold (upval), a2 (val)
                -- upvalues: a1 (val), u14 (upval), setAllJointsSkinning (upval)
                local v1 = getClipMetadata(AnimationId)

                if v1 and v1.isUGCEmote then
                    if v1.maxTranslation <= translationThreshold or not a2.IsPlaying then
                        return
                    end

                    local v2 = a1

                    if u14[v2] then
                        u14[v2]:Disconnect()

                        u14[v2] = nil
                    end

                    setAllJointsSkinning(a1, false)

                    local v3 = a1
                    u14[v3] = (a2.Stopped:Connect(function()
                        -- Line: 133
                        -- upvalues: setAllJointsSkinning (upval), a1 (upval), u14 (upval)
                        setAllJointsSkinning(a1, true)

                        local v1 = a1

                        if u14[v1] then
                            u14[v1]:Disconnect()

                            u14[v1] = nil
                        end
                    end))
                end
            end)
        end

        local function onCharacterAdded(a1)
            -- Line: 140
            -- upvalues: FFlagEmoteSkinningDisableUseClassLookup (upval), spawn (val), getClipMetadata (val)
            -- upvalues: translationThreshold (val), u14 (val), setAllJointsSkinning (val)
            -- upvalues: FFlagEmoteSkinningDisableCleanupCharacterConnections (upval), u15 (val)
            local v1

            if not FFlagEmoteSkinningDisableUseClassLookup then
                v1 = (a1:WaitForChild("Humanoid"):WaitForChild("Animator")).AnimationPlayed:Connect(function(a1_2)
                    -- Line: 157
                    -- upvalues: a1 (val), spawn (upval), getClipMetadata (upval), translationThreshold (upval)
                    -- upvalues: u14 (upval), setAllJointsSkinning (upval)
                    local u1 = a1
                    local Animation = a1_2.Animation

                    if not Animation then
                        return
                    end

                    local AnimationId = Animation.AnimationId

                    if AnimationId == "" then
                        return
                    end

                    spawn(function()
                        -- Line: 117
                        -- upvalues: getClipMetadata (upval), AnimationId (val), translationThreshold (upval)
                        -- upvalues: a1_2 (val), u1 (val), u14 (upval), setAllJointsSkinning (upval)
                        local v1 = getClipMetadata(AnimationId)

                        if v1 and v1.isUGCEmote then
                            if v1.maxTranslation <= translationThreshold or not a1_2.IsPlaying then
                                return
                            end

                            local v2 = u1

                            if u14[v2] then
                                u14[v2]:Disconnect()

                                u14[v2] = nil
                            end

                            setAllJointsSkinning(u1, false)

                            local v3 = u1
                            u14[v3] = (a1_2.Stopped:Connect(function()
                                -- Line: 133
                                -- upvalues: setAllJointsSkinning (upval), u1 (upval), u14 (upval)
                                setAllJointsSkinning(u1, true)

                                local v1 = u1

                                if u14[v1] then
                                    u14[v1]:Disconnect()

                                    u14[v1] = nil
                                end
                            end))
                        end
                    end)
                end)

                if FFlagEmoteSkinningDisableCleanupCharacterConnections then
                    if u15[a1] then
                        u15[a1]:Disconnect()

                        u15[a1] = nil
                    end

                    u15[a1] = v1
                end

                return
            end

            local Humanoid = a1:FindFirstChildOfClass("Humanoid")

            if not Humanoid then
                return
            end

            local v2 = Humanoid:FindFirstChildOfClass("Animator")

            if not v2 then
                return
            end

            v1 = v2.AnimationPlayed:Connect(function(a1_2)
                -- Line: 157
                -- upvalues: a1 (val), spawn (upval), getClipMetadata (upval), translationThreshold (upval), u14 (upval)
                -- upvalues: setAllJointsSkinning (upval)
                local u1 = a1
                local Animation = a1_2.Animation

                if not Animation then
                    return
                end

                local AnimationId = Animation.AnimationId

                if AnimationId == "" then
                    return
                end

                spawn(function()
                    -- Line: 117
                    -- upvalues: getClipMetadata (upval), AnimationId (val), translationThreshold (upval), a1_2 (val)
                    -- upvalues: u1 (val), u14 (upval), setAllJointsSkinning (upval)
                    local v1 = getClipMetadata(AnimationId)

                    if v1 and v1.isUGCEmote then
                        if v1.maxTranslation <= translationThreshold or not a1_2.IsPlaying then
                            return
                        end

                        local v2 = u1

                        if u14[v2] then
                            u14[v2]:Disconnect()

                            u14[v2] = nil
                        end

                        setAllJointsSkinning(u1, false)

                        local v3 = u1
                        u14[v3] = (a1_2.Stopped:Connect(function()
                            -- Line: 133
                            -- upvalues: setAllJointsSkinning (upval), u1 (upval), u14 (upval)
                            setAllJointsSkinning(u1, true)

                            local v1 = u1

                            if u14[v1] then
                                u14[v1]:Disconnect()

                                u14[v1] = nil
                            end
                        end))
                    end
                end)
            end)

            if FFlagEmoteSkinningDisableCleanupCharacterConnections then
                if u15[a1] then
                    u15[a1]:Disconnect()

                    u15[a1] = nil
                end

                u15[a1] = v1
            end
        end

        local function onPlayerAdded(a1) -- Line: 167; upvalues: onCharacterAdded (val), onCharacterRemoving (val)
            if a1.Character then
                onCharacterAdded(a1.Character)
            end

            a1.CharacterAdded:Connect(onCharacterAdded)
            a1.CharacterRemoving:Connect(onCharacterRemoving)
        end

        return {
            start = function() -- Line: 177; upvalues: Players (val), spawn (val), onPlayerAdded (val)
                for i, j in Players:GetPlayers() do
                    spawn(onPlayerAdded, j)
                end

                Players.PlayerAdded:Connect(onPlayerAdded)
            end,
            onPlayerAdded = onPlayerAdded,
            onCharacterAdded = onCharacterAdded,
            onCharacterRemoving = onCharacterRemoving,
            getClipMetadata = getClipMetadata,
            hasActiveEmote = function(a1) -- Line: 190; upvalues: u14 (val)
                return u14[a1] ~= nil
            end,
            hasAnimationPlayedConnection = function(a1) -- Line: 193; upvalues: u15 (val)
                return u15[a1] ~= nil
            end,
        }
    end,
}