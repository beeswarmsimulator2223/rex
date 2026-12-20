-- Script path: game:GetService("CorePackages").Packages._Index.MomentScenes.MomentScenes.Builders._Utils.createPlayhead
-- Decompile time: 8.05 ms

local RunService = game:GetService("RunService")
require(script.Parent.Parent.Parent.Types)

local function defaultClipLength(a1) -- Line: 33; types: a1: table
    local Length = 0

    for i, j in a1 do
        if Length < j.Length then
            Length = j.Length
        end
    end

    return Length
end

local function wrapAction(a1, a2) -- Line: 43; types: a1: function, a2: function?
    if a2 == nil then
        return a1
    end

    return function() -- Line: 47; upvalues: a2 (val), a1 (val)
        a2(a1)
    end
end

local function wrapSeek(a1, a2) -- Line: 52; types: a1: function, a2: function?
    if a2 == nil then
        return a1
    end

    return function(a1_2) -- Line: 59; upvalues: a2 (val), a1 (val); types: a1_2: number
        a2(a1, a1_2)
    end
end

local function wrapBool(a1, a2) -- Line: 64; types: a1: function, a2: function?
    if a2 == nil then
        return a1
    end

    return function() -- Line: 68; upvalues: a2 (val), a1 (val)
        return a2(a1)
    end
end

local function wrapNumber(a1, a2) -- Line: 73; types: a1: function, a2: function?
    if a2 == nil then
        return a1
    end

    return function() -- Line: 77; upvalues: a2 (val), a1 (val)
        return a2(a1)
    end
end

return function(a1) -- Line: 82; upvalues: RunService (val); types: a1: table
    local root = a1.root
    local tracks = a1.tracks

    if not tracks then
        tracks = {}
    end

    local getClipLength = a1.getClipLength

    if not getClipLength then
        function getClipLength() -- Line: 86; upvalues: tracks (val)
            local Length = 0

            for i, j in tracks do
                if Length < j.Length then
                    Length = j.Length
                end
            end

            return Length
        end
    end

    local u11 = a1.getDuration or getClipLength
    local syncVisuals = a1.syncVisuals
    local animator = a1.animator
    local canPlay = a1.canPlay

    if not canPlay then
        function canPlay() -- Line: 92; upvalues: u11 (val)
            return 0 < u11()
        end
    end

    local u16 = 0
    local u17 = false
    local u18 = false
    local u19 = nil

    local function stopClock() -- Line: 101; upvalues: u19 (ref)
        if u19 ~= nil then
            u19:Disconnect()

            u19 = nil
        end
    end

    local function poseRig() -- Line: 117; upvalues: animator (val), RunService (upval)
        if animator ~= nil and not RunService:IsRunning() then
            animator:StepAnimations(0)
        end
    end

    local function applyPlayhead(a1)
        -- Line: 123
        -- upvalues: u11 (val), getClipLength (val), u16 (ref), animator (val), RunService (upval), syncVisuals (val)
        -- upvalues: tracks (val)
        -- types: a1: number
        local v1 = u11()
        local v2 = getClipLength()

        if v1 <= 0 then
            u16 = 0

            if animator ~= nil and not RunService:IsRunning() then
                animator:StepAnimations(0)
            end

            if syncVisuals ~= nil then
                syncVisuals(u16)
            end

            return
        end

        u16 = math.clamp(a1, 0, v1)

        if v2 > 0 then
            for i, j in tracks do
                j.TimePosition = u16 % v2
            end
        end

        if animator ~= nil and not RunService:IsRunning() then
            animator:StepAnimations(0)
        end

        if syncVisuals ~= nil then
            syncVisuals(u16)
        end
    end

    local function startClock()
        -- Line: 146
        -- upvalues: u19 (ref), u18 (ref), RunService (upval), u17 (ref), u11 (val), applyPlayhead (val), u16 (ref)
        if u19 == nil and not u18 then
            u19 = RunService.Heartbeat:Connect(function(a1)
                -- Line: 150
                -- upvalues: u18 (upval), u17 (upval), u11 (upval), applyPlayhead (upval), u16 (upval)
                -- types: a1: number
                if not u18 and u17 then
                    local v1 = u11()

                    if v1 <= 0 then
                        return
                    end

                    applyPlayhead((u16 + a1) % v1)
                end
            end)
        end
    end

    local function u30()
        -- Line: 162
        -- upvalues: u18 (ref), canPlay (val), u17 (ref), syncVisuals (val), u16 (ref), tracks (val)
        -- upvalues: applyPlayhead (val), u19 (ref), RunService (upval), u11 (val)
        if u18 then
            return
        end

        if not canPlay() then
            u17 = false
            return
        end

        if syncVisuals ~= nil then
            syncVisuals(u16)
        end

        for i, j in tracks do
            j:AdjustSpeed(1)

            if not j.IsPlaying then
                j:Play(0)
            end
        end

        applyPlayhead(u16)

        u17 = true

        if u19 == nil then
            if u18 then
                return
            end

            u19 = RunService.Heartbeat:Connect(function(a1)
                -- Line: 150
                -- upvalues: u18 (upval), u17 (upval), u11 (upval), applyPlayhead (upval), u16 (upval)
                -- types: a1: number
                if not u18 and u17 then
                    local v1 = u11()

                    if v1 <= 0 then
                        return
                    end

                    applyPlayhead((u16 + a1) % v1)
                end
            end)
        end
    end

    local function u32() -- Line: 188; upvalues: u18 (ref), u19 (ref), tracks (val), u17 (ref)
        if u18 then
            return
        end

        if u19 ~= nil then
            u19:Disconnect()

            u19 = nil
        end

        for i, j in tracks do
            j:AdjustSpeed(0)
        end

        u17 = false
    end

    local function u33(a1) -- Line: 199; upvalues: u18 (ref), applyPlayhead (val); types: a1: number
        if u18 then
            return
        end

        applyPlayhead(a1)
    end

    local function u34() -- Line: 206; upvalues: u18 (ref), u17 (ref), u19 (ref), tracks (val), root (val)
        if u18 then
            return
        end

        u18 = true
        u17 = false

        if u19 ~= nil then
            u19:Disconnect()

            u19 = nil
        end

        for i, j in tracks do
            j:AdjustSpeed(0)
            j:Stop(0)
        end

        table.clear(tracks)
        root:Destroy()
    end

    applyPlayhead(0)

    local v1 = {}
    local play = a1.play
    v1.play = if play ~= nil then
        function() -- Line: 47; upvalues: play (val), u30 (val)
            play(u30)
        end
    else
        u30
    local pause = a1.pause
    v1.pause = if pause ~= nil then
        function() -- Line: 47; upvalues: pause (val), u32 (val)
            pause(u32)
        end
    else
        u32
    local seek = a1.seek
    v1.seek = if seek ~= nil then
        function(a1) -- Line: 59; upvalues: seek (val), u33 (val); types: a1: number
            seek(u33, a1)
        end
    else
        u33
    local dispose = a1.dispose
    v1.dispose = if dispose ~= nil then
        function() -- Line: 47; upvalues: dispose (val), u34 (val)
            dispose(u34)
        end
    else
        u34

    local function u72() -- Line: 229; upvalues: u17 (ref)
        return u17
    end

    local getIsPlaying = a1.getIsPlaying
    v1.getIsPlaying = if getIsPlaying ~= nil then
        function() -- Line: 68; upvalues: getIsPlaying (val), u72 (val)
            return getIsPlaying(u72)
        end
    else
        u72

    local function u83() -- Line: 232; upvalues: u16 (ref)
        return u16
    end

    local getPosition = a1.getPosition
    v1.getPosition = if getPosition ~= nil then
        function() -- Line: 77; upvalues: getPosition (val), u83 (val)
            return getPosition(u83)
        end
    else
        u83
    v1.getDuration = u11

    return v1
end