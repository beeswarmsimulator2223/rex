-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarWorkshop.AvatarWorkshop.Components.AvatarPreview.createPreviewAnimationPlayer
-- Decompile time: 29.57 ms

local AvatarAnimationLoader = require(script.Parent.AvatarAnimationLoader)
local AvatarPreviewUtils = require(script.Parent.AvatarPreviewUtils)

require(script.Parent.Parent.Parent.Stores.Creators.createUiStateStore)

local u19 = {"idle", "walk", "run", "jump", "fall", "climb", "swim"}

local function waitForTrackLength(a1) -- Line: 47; types: a1: userdata
    local v1 = 0

    while a1.Length <= 0 do
        if not (v1 < 5) then
            break
        end

        task.wait(0.1)

        v1 = v1 + 0.1
    end

    return 0 < a1.Length
end

local u28 = {kind = "Pack", animation = "idle"}

local function pickAnimation(a1) -- Line: 59; types: a1: userdata?
    local Value, Weight

    if not a1 then
        return nil
    end

    local v1 = nil
    local v2 = (-1 / 0)

    for i, j in a1:GetChildren() do
        if j:IsA("Animation") then
            Weight = j:FindFirstChild("Weight")
            Value = if not Weight then
                1
            else
                if not Weight:IsA("NumberValue") then 1 else Weight.Value

            if Value > 0 and v2 < Value then
                v1 = j
                v2 = Value
            end
        end
    end

    return v1
end

return function(a1)
    -- Line: 78
    -- upvalues: AvatarAnimationLoader (val), waitForTrackLength (val), AvatarPreviewUtils (val), u19 (val)
    -- upvalues: pickAnimation (val), u28 (val)
    -- types: a1: table?
    local loader = if not a1 then
        AvatarAnimationLoader
    else
        if not a1.loader then AvatarAnimationLoader else a1.loader
    local delay = if not a1 then
        function(a1, a2) -- Line: 82
            return task.delay(a1, a2)
        end
    else
        if not a1.delay then
            function(a1, a2) -- Line: 82
                return task.delay(a1, a2)
            end
        else
            a1.delay
    local cancel = if not a1 then
        function(a1) -- Line: 87
            task.cancel(a1)
        end
    else
        if not a1.cancel then
            function(a1) -- Line: 87
                task.cancel(a1)
            end
        else
            a1.cancel
    local waitForLoad = if not a1 then
        waitForTrackLength
    else
        if not a1.waitForLoad then waitForTrackLength else a1.waitForLoad
    local warn_2 = if not a1 then warn else if not a1.warn then warn else a1.warn
    local u24 = 0
    local u25 = {}
    local u26 = nil
    local u27 = {}
    local u28_2 = {}

    local function warnOnce(a1, a2, a3)
        -- Line: 106
        -- upvalues: u27 (val), warn_2 (val)
        -- types: a1: string, a2: string
        if not u27[a1] then
            u27[a1] = true
            warn_2(a2, a3)
        end
    end

    local function destroyTracks() -- Line: 113; upvalues: u25 (val)
        for i, j in u25 do
            pcall(function() -- Line: 115; upvalues: j (val)
                j:Stop(0)
                j:Destroy()
            end)
        end

        table.clear(u25)
    end

    local function destroyEmoteAnimations() -- Line: 123; upvalues: u28_2 (val)
        for i, j in u28_2 do
            pcall(function() -- Line: 125; upvalues: j (val)
                j:Destroy()
            end)

            u28_2[i] = nil
        end
    end

    local function supersede() -- Line: 134; upvalues: u24 (ref), u26 (ref), cancel (val)
        u24 = u24 + 1

        if u26 then
            cancel(u26)

            u26 = nil
        end
    end

    local function getAnimator(a1) -- Line: 147; types: a1: userdata
        local Humanoid = a1:FindFirstChildOfClass("Humanoid")

        if Humanoid then
            return (Humanoid:FindFirstChildOfClass("Animator"))
        end

        return nil
    end

    local function stopPlayingTracks(a1) -- Line: 153; types: a1: userdata
        for i, j in a1:GetPlayingAnimationTracks() do
            j:Stop(0)
        end
    end

    local function playAnimation(a1, a2) -- Line: 159; upvalues: u25 (val); types: a1: userdata, a2: userdata
        local v1 = a1:LoadAnimation(a2)
        table.insert(u25, v1)

        v1.Looped = true
        v1:Play(0.1)

        return v1
    end

    local function retireOtherTracks(a1, a2) -- Line: 167; upvalues: u25 (val); types: a1: userdata, a2: userdata
        for i = #u25, 1, -1 do
            local u10 = u25[i]

            if u10 ~= a2 then
                pcall(function() -- Line: 171; upvalues: u10 (val)
                    u10:Stop(0)
                    u10:Destroy()
                end)

                table.remove(u25, i)
            end
        end

        pcall(function() -- Line: 178; upvalues: a1 (val), a2 (val)
            for i, j in a1:GetPlayingAnimationTracks() do
                if j ~= a2 then
                    j:Stop(0)
                end
            end
        end)
    end

    local function fallBackToIdle(a1, a2)
        -- Line: 187
        -- upvalues: u27 (val), warn_2 (val), destroyTracks (val), AvatarPreviewUtils (upval), u25 (val)
        -- types: a1: userdata
        if not u27.animation then
            u27.animation = true
            warn_2("AvatarPreview could not play the animation, playing idle instead:", a2)
        end

        destroyTracks()

        local success, err = pcall(AvatarPreviewUtils.playIdleAnimation, a1)

        if success then
            if not err then
                return
            end

            table.insert(u25, err)

            return
        end

        if not u27.idle then
            u27.idle = true
            warn_2("AvatarPreview could not play the idle animation:", err)
        end
    end

    local function playPack(a1, a2, a3, a4)
        -- Line: 200
        -- upvalues: u19 (upval), pickAnimation (upval), u27 (val), warn_2 (val), destroyTracks (val)
        -- upvalues: AvatarPreviewUtils (upval), u25 (val), u24 (ref), u26 (ref), playAnimation (val), waitForLoad (val)
        -- upvalues: delay (val)
        -- types: a1: userdata, a2: userdata, a3: string, a4: number
        local v1
        local Animate = a1:FindFirstChild("Animate")
        local u77 = {}
        local v2 = if a3 ~= "all" then {a3} else u19
        local v3 = nil
        local v4 = nil

        for i, j in v2, v3, v4 do
            v1 = pickAnimation(if not Animate then nil else Animate:FindFirstChild(j))

            if v1 then
                table.insert(u77, v1)
            end
        end

        if #u77 ~= 0 then
            local playNext
            local u61 = 0

            function playNext()
                -- Line: 216
                -- upvalues: a4 (val), u24 (upval), u26 (upval), destroyTracks (upval), u61 (ref), u77 (val)
                -- upvalues: playAnimation (upval), a2 (val), a1 (val), u27 (upval), warn_2 (upval)
                -- upvalues: AvatarPreviewUtils (upval), u25 (upval), waitForLoad (upval), a3 (val), delay (upval)
                -- upvalues: playNext (val)
                if a4 ~= u24 then
                    return
                end

                u26 = nil
                destroyTracks()

                u61 = u61 % #u77 + 1
                local success, err = pcall(playAnimation, a2, u77[u61])

                if success then
                    task.spawn(function()
                        -- Line: 228
                        -- upvalues: waitForLoad (upval), err (val), a4 (upval), u24 (upval), a1 (upval), a3 (upval)
                        -- upvalues: u27 (upval), warn_2 (upval), destroyTracks (upval), AvatarPreviewUtils (upval)
                        -- upvalues: u25 (upval), u77 (upval), u26 (upval), delay (upval), playNext (upval)
                        local v1 = waitForLoad(err)

                        if a4 ~= u24 then
                            return
                        end

                        if v1 then
                            if #u77 > 1 then
                                u26 = delay(math.max(err.Length, 2), playNext)
                            end

                            return
                        end

                        local v2 = ("the %* animation did not load"):format(a3)

                        if not u27.animation then
                            u27.animation = true
                            warn_2("AvatarPreview could not play the animation, playing idle instead:", v2)
                        end

                        destroyTracks()

                        local success, err_2 = pcall(AvatarPreviewUtils.playIdleAnimation, a1)

                        if success then
                            if not err_2 then
                                return
                            end

                            table.insert(u25, err_2)

                            return
                        end

                        if u27.idle then
                            return
                        end

                        u27.idle = true
                        warn_2("AvatarPreview could not play the idle animation:", err_2)
                    end)
                    return
                end

                if not u27.animation then
                    u27.animation = true
                    warn_2("AvatarPreview could not play the animation, playing idle instead:", err)
                end

                destroyTracks()

                local success_2, err_2 = pcall(AvatarPreviewUtils.playIdleAnimation, a1)

                if success_2 then
                    if not err_2 then
                        return
                    end

                    table.insert(u25, err_2)

                    return
                end

                if not u27.idle then
                    u27.idle = true
                    warn_2("AvatarPreview could not play the idle animation:", err_2)
                end
            end

            playNext()

            return
        end

        v2 = ("the avatar has no %* animation"):format(a3)

        if not u27.animation then
            u27.animation = true
            warn_2("AvatarPreview could not play the animation, playing idle instead:", v2)
        end

        destroyTracks()

        local success, err = pcall(AvatarPreviewUtils.playIdleAnimation, a1)

        if success then
            if not err then
                return
            end

            table.insert(u25, err)

            return
        end

        if not u27.idle then
            u27.idle = true
            warn_2("AvatarPreview could not play the idle animation:", err)
        end
    end

    local function playEmote(a1, a2, a3, a4)
        -- Line: 243
        -- upvalues: u28_2 (val), loader (val), u24 (ref), u27 (val), warn_2 (val), destroyTracks (val)
        -- upvalues: AvatarPreviewUtils (upval), u25 (val), playAnimation (val), waitForLoad (val)
        -- upvalues: retireOtherTracks (val)
        -- types: a1: userdata, a2: userdata, a3: number, a4: number
        task.spawn(function()
            -- Line: 244
            -- upvalues: u28_2 (upval), a3 (val), loader (upval), a4 (val), u24 (upval), a1 (val), u27 (upval)
            -- upvalues: warn_2 (upval), destroyTracks (upval), AvatarPreviewUtils (upval), u25 (upval)
            -- upvalues: playAnimation (upval), a2 (val), waitForLoad (upval), retireOtherTracks (upval)
            local v1 = true
            local v2 = u28_2[a3]

            if not v2 then
                local success, err_2 = pcall(loader.loadEmoteAnimation, a3)
                v1 = success
                v2 = err_2
            end

            if v1 and v2 then
                u28_2[a3] = v2
            end

            if a4 ~= u24 then
                return
            end

            if v1 and v2 then
                local success_2, err = pcall(playAnimation, a2, v2)

                if not success_2 then
                    if not u27.animation then
                        u27.animation = true
                        warn_2("AvatarPreview could not play the animation, playing idle instead:", err)
                    end

                    destroyTracks()

                    local success_3, err_3 = pcall(AvatarPreviewUtils.playIdleAnimation, a1)

                    if success_3 then
                        if not err_3 then
                            return
                        end

                        table.insert(u25, err_3)

                        return
                    end

                    if not u27.idle then
                        u27.idle = true
                        warn_2("AvatarPreview could not play the idle animation:", err_3)
                    end

                    return
                end

                local v3 = waitForLoad(err)

                if a4 ~= u24 then
                    pcall(function() -- Line: 270; upvalues: err (val)
                        err:Stop(0)
                        err:Destroy()
                    end)

                    local v4 = table.find(u25, err)

                    if v4 then
                        table.remove(u25, v4)
                    end

                    return
                end

                if v3 then
                    retireOtherTracks(a2, err)
                    return
                end

                local v5 = ("emote %* did not load"):format(a3)

                if not u27.animation then
                    u27.animation = true
                    warn_2("AvatarPreview could not play the animation, playing idle instead:", v5)
                end

                destroyTracks()

                local success_5, err_4 = pcall(AvatarPreviewUtils.playIdleAnimation, a1)

                if success_5 then
                    if not err_4 then
                        return
                    end

                    table.insert(u25, err_4)

                    return
                end

                if not u27.idle then
                    u27.idle = true
                    warn_2("AvatarPreview could not play the idle animation:", err_4)
                end

                return
            end

            local v6 = if not v1 then v2 else ("emote %* has no animation"):format(a3)

            if not u27.animation then
                u27.animation = true
                warn_2("AvatarPreview could not play the animation, playing idle instead:", v6)
            end

            destroyTracks()

            local success_6, err_5 = pcall(AvatarPreviewUtils.playIdleAnimation, a1)

            if success_6 then
                if not err_5 then
                    return
                end

                table.insert(u25, err_5)

                return
            end

            if not u27.idle then
                u27.idle = true
                warn_2("AvatarPreview could not play the idle animation:", err_5)
            end
        end)
    end

    return {
        play = function(a1, a2)
            -- Line: 289
            -- upvalues: u24 (ref), u26 (ref), cancel (val), destroyTracks (val), u28 (upval), stopPlayingTracks (val)
            -- upvalues: u27 (val), warn_2 (val), AvatarPreviewUtils (upval), u25 (val), u28_2 (val), loader (val)
            -- upvalues: playAnimation (val), waitForLoad (val), retireOtherTracks (val), playPack (val)
            u24 = u24 + 1

            if u26 then
                cancel(u26)

                u26 = nil
            end

            local Humanoid = a1:FindFirstChildOfClass("Humanoid")
            local u19 = if not Humanoid then nil else Humanoid:FindFirstChildOfClass("Animator")

            if not u19 then
                destroyTracks()
                return
            end

            local u23 = u24
            local v1 = a2 or u28

            if v1.kind ~= "Emote" then
                destroyTracks()
                pcall(stopPlayingTracks, u19)
            end

            if v1.kind ~= "Emote" then
                playPack(a1, u19, v1.animation, u23)
                return
            end

            local Humanoid_2 = a1:FindFirstChildOfClass("Humanoid")

            if Humanoid_2 and Humanoid_2.RigType == Enum.HumanoidRigType.R6 then
                if not u27.animation then
                    u27.animation = true
                    warn_2("AvatarPreview could not play the animation, playing idle instead:", "emotes do not play on R6 avatars")
                end

                destroyTracks()

                local success_2, err = pcall(AvatarPreviewUtils.playIdleAnimation, a1)

                if success_2 then
                    if not err then
                        return
                    end

                    table.insert(u25, err)

                    return
                end

                if not u27.idle then
                    u27.idle = true
                    warn_2("AvatarPreview could not play the idle animation:", err)
                end

                return
            end

            local assetId = v1.assetId
            task.spawn(function()
                -- Line: 244
                -- upvalues: u28_2 (upval), assetId (val), loader (upval), u23 (val), u24 (upval), a1 (val), u27 (upval)
                -- upvalues: warn_2 (upval), destroyTracks (upval), AvatarPreviewUtils (upval), u25 (upval)
                -- upvalues: playAnimation (upval), u19 (val), waitForLoad (upval), retireOtherTracks (upval)
                local v1 = true
                local v2 = u28_2[assetId]

                if not v2 then
                    local success, err_2 = pcall(loader.loadEmoteAnimation, assetId)
                    v1 = success
                    v2 = err_2
                end

                if v1 and v2 then
                    u28_2[assetId] = v2
                end

                if u23 ~= u24 then
                    return
                end

                if v1 and v2 then
                    local success_2, err = pcall(playAnimation, u19, v2)

                    if not success_2 then
                        if not u27.animation then
                            u27.animation = true
                            warn_2("AvatarPreview could not play the animation, playing idle instead:", err)
                        end

                        destroyTracks()

                        local success_3, err_3 = pcall(AvatarPreviewUtils.playIdleAnimation, a1)

                        if success_3 then
                            if not err_3 then
                                return
                            end

                            table.insert(u25, err_3)

                            return
                        end

                        if not u27.idle then
                            u27.idle = true
                            warn_2("AvatarPreview could not play the idle animation:", err_3)
                        end

                        return
                    end

                    local v3 = waitForLoad(err)

                    if u23 ~= u24 then
                        pcall(function() -- Line: 270; upvalues: err (val)
                            err:Stop(0)
                            err:Destroy()
                        end)

                        local v4 = table.find(u25, err)

                        if v4 then
                            table.remove(u25, v4)
                        end

                        return
                    end

                    if v3 then
                        retireOtherTracks(u19, err)
                        return
                    end

                    local v5 = ("emote %* did not load"):format(assetId)

                    if not u27.animation then
                        u27.animation = true
                        warn_2("AvatarPreview could not play the animation, playing idle instead:", v5)
                    end

                    destroyTracks()

                    local success_5, err_4 = pcall(AvatarPreviewUtils.playIdleAnimation, a1)

                    if success_5 then
                        if not err_4 then
                            return
                        end

                        table.insert(u25, err_4)

                        return
                    end

                    if not u27.idle then
                        u27.idle = true
                        warn_2("AvatarPreview could not play the idle animation:", err_4)
                    end

                    return
                end

                local v6 = if not v1 then v2 else ("emote %* has no animation"):format(assetId)

                if not u27.animation then
                    u27.animation = true
                    warn_2("AvatarPreview could not play the animation, playing idle instead:", v6)
                end

                destroyTracks()

                local success_6, err_5 = pcall(AvatarPreviewUtils.playIdleAnimation, a1)

                if success_6 then
                    if not err_5 then
                        return
                    end

                    table.insert(u25, err_5)

                    return
                end

                if not u27.idle then
                    u27.idle = true
                    warn_2("AvatarPreview could not play the idle animation:", err_5)
                end
            end)
        end,
        stop = function() -- Line: 142; upvalues: u24 (ref), u26 (ref), cancel (val), destroyTracks (val)
            u24 = u24 + 1

            if u26 then
                cancel(u26)

                u26 = nil
            end

            destroyTracks()
        end,
        destroy = function()
            -- Line: 315
            -- upvalues: u24 (ref), u26 (ref), cancel (val), destroyTracks (val), destroyEmoteAnimations (val)
            u24 = u24 + 1

            if u26 then
                cancel(u26)

                u26 = nil
            end

            destroyTracks()
            destroyEmoteAnimations()
        end,
    }
end