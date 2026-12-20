-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCreation.MomentsCreation.Preview.createCapturePreviewController
-- Decompile time: 6.23 ms

local MomentsCreation = script:FindFirstAncestor("MomentsCreation")
local Parent = MomentsCreation.Parent
local Signals = require(Parent.Signals)

require(MomentsCreation.Types.CreationFlowTypes)

local createSignal = Signals.createSignal

return function(a1, a2, a3) -- Line: 63; upvalues: createSignal (val); types: a1: table
    local u5, u6 = createSignal(0)
    local u9, v1 = createSignal(0)
    local u13, v2 = createSignal(0)
    local u17, u18 = createSignal(true)
    local u21, u22 = createSignal(false)
    local Loading, Loading_2 = createSignal("Loading")
    local u29, v3 = createSignal(nil)
    local u31 = nil

    local function play() -- Line: 168; upvalues: u29 (val), u17 (val), u18 (val), u31 (ref)
        local v1 = u29(false)

        if v1 ~= nil then
            if not v1.getState(false).isPlaying then
                v1.play()
            end

            return
        end

        if u17(false) then
            return
        end

        u18(true)

        if u31 ~= nil then
            u31.play()
        end
    end

    return {
        getCapture = a1.getSelectedCapture,
        getReadiness = function(a1) -- Line: 160; upvalues: u29 (val), Loading (val)
            local v1 = u29(a1)

            if v1 ~= nil then
                return v1.getState(a1).readiness
            end

            return Loading(a1)
        end,
        playback = {
            getPosition = function(a1) -- Line: 131; upvalues: u29 (val), a2 (val), u5 (val)
                local v1 = u29(a1)

                if v1 ~= nil then
                    return v1.getPosition(a1)
                end

                local v2 = if a2 == nil then nil else a2(a1)

                if v2 ~= nil then
                    return (math.clamp((u5(a1)) - v2.startTime, 0, (math.max(0, v2.endTime - v2.startTime))))
                end

                return u5(a1)
            end,
            getDuration = function(a1) -- Line: 108; upvalues: u29 (val), a2 (val), u9 (val)
                local v1 = u29(a1)

                if v1 ~= nil then
                    return v1.getState(a1).duration
                end

                local v2 = if a2 == nil then nil else a2(a1)

                if v2 ~= nil then
                    return (math.max(0, v2.endTime - v2.startTime))
                end

                return u9(a1)
            end,
            getTimeLength = function(a1) -- Line: 121; upvalues: u29 (val), u13 (val)
                local v1 = u29(a1)

                if v1 ~= nil then
                    return v1.getState(a1).timeLength
                end

                return u13(a1)
            end,
            getRegion = function(a1) -- Line: 97; upvalues: a2 (val)
                if a2 ~= nil then
                    return (a2(a1))
                end

                return nil
            end,
            getMusic = function(a1) -- Line: 102; upvalues: a3 (val)
                if a3 ~= nil then
                    return (a3(a1))
                end

                return nil
            end,
            getIsPlaying = function(a1) -- Line: 144; upvalues: u29 (val), u17 (val)
                local v1 = u29(a1)

                if v1 ~= nil then
                    return v1.getState(a1).isPlaying
                end

                return u17(a1)
            end,
            getIsMuted = function(a1) -- Line: 152; upvalues: u29 (val), u21 (val)
                local v1 = u29(a1)

                if v1 ~= nil then
                    return v1.getState(a1).isMuted
                end

                return u21(a1)
            end,
            play = play,
            pause = function() -- Line: 187; upvalues: u29 (val), u17 (val), u18 (val), u31 (ref)
                local v1 = u29(false)

                if v1 ~= nil then
                    v1.pause()
                    return
                end

                if not u17(false) then
                    return
                end

                u18(false)

                if u31 ~= nil then
                    u31.pause()
                end
            end,
            toggle = function() -- Line: 202; upvalues: u29 (val), u17 (val), u18 (val), u31 (ref), play (val)
                local v1 = u29(false)

                if v1 ~= nil then
                    v1.toggle()
                    return
                end

                if not u17(false) then
                    play()
                    return
                end

                local v2 = u29(false)

                if v2 ~= nil then
                    v2.pause()
                    return
                end

                if not u17(false) then
                    return
                end

                u18(false)

                if u31 == nil then
                    return
                end

                u31.pause()
            end,
            seek = function(a1) -- Line: 231; upvalues: u29 (val), a2 (val), u6 (val), u31 (ref); types: a1: number
                local v1 = u29(false)

                if v1 ~= nil then
                    v1.seek(a1)
                    return
                end

                local v2 = if a2 == nil then nil else a2(false)
                local v3 = a1 + (if v2 == nil then 0 else v2.startTime)

                u6(v3)

                if u31 ~= nil then
                    u31.seek(v3)
                end
            end,
            setMuted = function(a1) -- Line: 215; upvalues: u29 (val), u22 (val), u31 (ref); types: a1: boolean
                local v1 = u29(false)

                if v1 ~= nil then
                    v1.audio.setMasterMuted(a1)
                    return
                end

                u22(a1)

                if u31 ~= nil and u31.setMuted ~= nil then
                    u31.setMuted(a1)
                end
            end,
            toggleMute = function() -- Line: 227; upvalues: u29 (val), u21 (val), u22 (val), u31 (ref)
                local v1 = u29(false)
                local v2 = not (if v1 == nil then u21(false) else v1.getState(false).isMuted)
                local v3 = u29(false)

                if v3 ~= nil then
                    v3.audio.setMasterMuted(v2)
                    return
                end

                u22(v2)

                if u31 ~= nil and u31.setMuted ~= nil then
                    u31.setMuted(v2)
                end
            end,
        },
        setMediaController = v3,
        setRegion = function(a1) -- Line: 252; upvalues: u29 (val); types: a1: table?
            local v1 = u29(false)

            if v1 ~= nil then
                v1.setRegion(a1)
            end
        end,
        bindEngine = function(a1) -- Line: 85; upvalues: u31 (ref), u17 (val); types: a1: table?
            u31 = a1

            if a1 ~= nil then
                if u17(false) then
                    a1.play()
                    return
                end

                a1.pause()
            end
        end,
        setPosition = u6,
        setDuration = v1,
        setTimeLength = v2,
        setIsPlaying = u18,
        setReadiness = Loading_2,
    }
end