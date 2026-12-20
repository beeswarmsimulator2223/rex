-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.VideoUtils.VideoUtils.createVideoEditPlayback
-- Decompile time: 10.72 ms

local createVideoEditMusic = require(script.Parent.createVideoEditMusic)
local getVideoEdits = require(script.Parent.getVideoEdits)

return function(a1, a2, a3, a4, a5)
    -- Line: 16
    -- upvalues: createVideoEditMusic (val), getVideoEdits (val)
    -- types: a1: userdata, a3: boolean, a4: function, a5: table?
    local step = if not a5 then game:GetService("RunService").RenderStepped else a5.step
    local createMusic = if not a5 then createVideoEditMusic else a5.createMusic
    local u15 = {}
    local u16 = nil
    local u17 = true
    local u18 = false
    local u19 = false
    local u20 = false
    local u95 = 0
    local u22 = 0

    local function musicPosition() -- Line: 34; upvalues: a2 (val), a1 (val), u95 (ref)
        return (if not a2.music then 0 else a2.music.startTime)
            + math.max(0, a1.TimePosition - u95)
    end

    local function syncMusic() -- Line: 38; upvalues: u16 (ref), a2 (val), a1 (val), u95 (ref)
        if u16 then
            u16.setPosition((if not a2.music then 0 else a2.music.startTime) + math.max(0, a1.TimePosition - u95))
        end
    end

    local function updateMusic()
        -- Line: 44
        -- upvalues: u17 (ref), u18 (ref), a1 (val), u19 (ref), a2 (val), u16 (ref), createMusic (val)
        -- upvalues: musicPosition (val), u95 (ref)
        if not u17 and u18 and a1.Playing and not u19 and a2.music and u16 == nil then
            u16 = createMusic(a2.music.assetId, musicPosition)

            if u16 then
                u16.setPosition((if not a2.music then 0 else a2.music.startTime) + math.max(0, a1.TimePosition - u95))
            end
        end

        if u16 then
            u16.setPlaying(not u17 and u18 and a1.Playing and not u19)
        end
    end

    local function finish() -- Line: 54; upvalues: u19 (ref), a1 (val), updateMusic (val), a4 (val)
        if u19 then
            return
        end

        u19 = true
        a1:Pause()
        updateMusic()

        local onEnded = a4().onEnded

        if onEnded then
            onEnded()
        end
    end

    table.insert(
        u15,
        (a1.Loaded:Connect(function()
            -- Line: 76
            -- upvalues: u18 (ref), u95 (ref), u22 (ref), getVideoEdits (upval), a1 (val), a2 (val), u19 (ref)
            -- upvalues: updateMusic (val), a4 (val)
            if u18 then
                return
            end

            u18 = true
            local v1, v2 = getVideoEdits.getPlaybackRange(a1.TimeLength, a2.trim)
            u95 = v1
            a1.TimePosition = u95

            if not (v2 <= u95) then
                a1:Play()
                return
            end

            if u19 then
                return
            end

            u19 = true
            a1:Pause()
            updateMusic()

            local onEnded = a4().onEnded

            if not onEnded then
                return
            end

            onEnded()
        end))
    )

    table.insert(
        u15,
        (a1.Played:Connect(function()
            -- Line: 93
            -- upvalues: u19 (ref), a1 (val), u95 (ref), u16 (ref), a2 (val), updateMusic (val)
            if u19 then
                u19 = false
                a1.TimePosition = u95
            end

            if u16 then
                u16.setPosition((if not a2.music then 0 else a2.music.startTime) + math.max(0, a1.TimePosition - u95))
            end

            updateMusic()
        end))
    )

    table.insert(u15, (a1.Paused:Connect(updateMusic)))

    table.insert(
        u15,
        (a1.Ended:Connect(function()
            -- Line: 105
            -- upvalues: a3 (val), a2 (val), u22 (ref), u95 (ref), u19 (ref), a1 (val), u16 (ref), updateMusic (val)
            -- upvalues: a4 (val)
            if a3 and a2.trim and u95 < u22 and not u19 then
                a1.TimePosition = u95

                if u16 then
                    u16.setPosition((if not a2.music then 0 else a2.music.startTime) + math.max(0, a1.TimePosition - u95))
                end

                updateMusic()

                local onLooped = a4().onLooped

                if onLooped then
                    onLooped()
                end

                a1:Play()

                return
            end

            if u19 then
                return
            end

            u19 = true
            a1:Pause()
            updateMusic()

            local onEnded = a4().onEnded

            if onEnded then
                onEnded()
            end
        end))
    )

    table.insert(
        u15,
        (a1.DidLoop:Connect(function()
            -- Line: 67
            -- upvalues: u16 (ref), a2 (val), a1 (val), u95 (ref), updateMusic (val), a4 (val)
            if u16 then
                u16.setPosition((if not a2.music then 0 else a2.music.startTime) + math.max(0, a1.TimePosition - u95))
            end

            updateMusic()

            local onLooped = a4().onLooped

            if onLooped then
                onLooped()
            end
        end))
    )

    table.insert(
        u15,
        (step:Connect(function()
            -- Line: 118
            -- upvalues: u18 (ref), a1 (val), u19 (ref), a2 (val), u22 (ref), a3 (val), u95 (ref), u16 (ref)
            -- upvalues: updateMusic (val), a4 (val)
            if u18 and a1.Playing and not u19 and a2.trim then
                local TimePosition = a1.TimePosition

                if u22 <= TimePosition then
                    if not a3 then
                        a1.TimePosition = u22

                        if u19 then
                            return
                        end

                        u19 = true
                        a1:Pause()
                        updateMusic()

                        local onEnded = a4().onEnded

                        if onEnded then
                            onEnded()
                        end
                    else
                        a1.TimePosition = u95

                        if u16 then
                            u16.setPosition((if not a2.music then 0 else a2.music.startTime) + math.max(0, a1.TimePosition - u95))
                        end

                        updateMusic()

                        local onLooped = a4().onLooped

                        if onLooped then
                            onLooped()
                        end
                    end
                end
            end
        end))
    )

    if a1.IsLoaded and not u18 then
        u18 = true
        local v1, v2 = getVideoEdits.getPlaybackRange(a1.TimeLength, a2.trim)
        u95 = v1
        a1.TimePosition = u95

        if not (v2 <= u95) then
            a1:Play()
        elseif not u19 then
            u19 = true
            a1:Pause()
            updateMusic()

            local onEnded = a4().onEnded

            if onEnded then
                onEnded()
            end
        end
    end

    return {
        setMuted = function(a1_2)
            -- Line: 135
            -- upvalues: u17 (ref), u16 (ref), a2 (val), a1 (val), u95 (ref), updateMusic (val)
            -- types: a1_2: boolean
            if not a1_2 and u16 then
                u16.setPosition((if not a2.music then 0 else a2.music.startTime) + math.max(0, a1.TimePosition - u95))
            end

            updateMusic()
        end,
        destroy = function() -- Line: 142; upvalues: u20 (ref), u15 (val), a1 (val), u16 (ref)
            if u20 then
                return
            end

            u20 = true

            for i, j in u15 do
                j:Disconnect()
            end

            a1:Pause()

            if u16 then
                u16.destroy()
            end
        end,
    }
end