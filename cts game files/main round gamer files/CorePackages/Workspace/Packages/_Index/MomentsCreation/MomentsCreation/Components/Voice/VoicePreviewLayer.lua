-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCreation.MomentsCreation.Components.Voice.VoicePreviewLayer
-- Decompile time: 9.15 ms

local MomentsCreation = script:FindFirstAncestor("MomentsCreation")
local Parent = MomentsCreation.Parent
local React = require(Parent.React)
local Signals = require(Parent.Signals)

require(MomentsCreation.Types.CreationFlowTypes)

local GetFFlagMomentsTTSStartTimePositioning = require(MomentsCreation.Flags.GetFFlagMomentsTTSStartTimePositioning)
local useEffect = React.useEffect
local useRef = React.useRef
local useState = React.useState

return function(a1)
    -- Line: 26
    -- upvalues: useState (val), useEffect (val), Signals (val), useRef (val)
    -- upvalues: GetFFlagMomentsTTSStartTimePositioning (val)
    -- types: a1: table
    local controller = a1.controller
    local ttsAudio = controller.ttsAudio

    assert(ttsAudio ~= nil, "VoicePreviewLayer requires controller.ttsAudio")

    local v1, u15 = useState(controller.getActiveTool(false))
    local u20, u21 = useState(controller.getEffectiveTTS(false))
    local v2, u28 = useState(ttsAudio.getIsLoaded(false))
    local v3 = {controller, ttsAudio}

    useEffect(
        function()
            -- Line: 36
            -- upvalues: Signals (upval), u15 (val), controller (val), u21 (val), u28 (val), ttsAudio (val)
            return Signals.createEffect(function(a1)
                -- Line: 37
                -- upvalues: u15 (upval), controller (upval), u21 (upval), u28 (upval), ttsAudio (upval)
                u15(controller.getActiveTool(a1))
                u21(controller.getEffectiveTTS(a1))
                u28(ttsAudio.getIsLoaded(a1))
            end)
        end,
        v3
    )

    local u37 = useRef(false)
    local u40 = useRef(0)
    local u44 = false

    if v1 ~= nil then
        u44 = v1.kind == "voice"
    end

    local u49 = not u44

    if u49 then
        u49 = u20 ~= nil
    end

    local v4 = if u20 == nil then "" else ("%*:%*"):format(u20.text, u20.voiceId)
    local v5 = not (u20 == nil) and u20.startTime or 0
    local v6 = {u49, v4}

    useEffect(
        function() -- Line: 59; upvalues: u49 (val), u20 (val), ttsAudio (val)
            if u49 and u20 ~= nil then
                ttsAudio.generate(u20.text, u20.voiceId)
            end
        end,
        v6
    )

    v6 = {u44}
    useEffect(
        function() -- Line: 68; upvalues: u44 (val), u37 (val), ttsAudio (val)
            if u44 and u37.current then
                ttsAudio.pause()

                u37.current = false
            end
        end,
        v6
    )

    local u100, u101 = useState(controller.preview.playback.getIsPlaying(false))
    local v7 = {controller}

    useEffect(
        function() -- Line: 77; upvalues: Signals (upval), u101 (val), controller (val)
            return Signals.createEffect(function(a1) -- Line: 78; upvalues: u101 (upval), controller (upval)
                u101(controller.preview.playback.getIsPlaying(a1))
            end)
        end,
        v7
    )

    v7 = {u49, v4, v5, u100, v2}
    useEffect(
        function()
            -- Line: 84
            -- upvalues: u49 (val), u20 (val), ttsAudio (val), controller (val), u100 (val), u37 (val)
            -- upvalues: GetFFlagMomentsTTSStartTimePositioning (upval)
            if u49 and u20 ~= nil then
                if not ttsAudio.getIsLoaded(false) then
                    return
                end

                local v1 = ttsAudio.getTimeLength(false)

                if v1 <= 0 then
                    return
                end

                local v2 = u20.startTime or 0
                local v3 = v2 + v1
                local v4 = controller.preview.playback.getPosition(false)

                if not u100 or not (v2 <= v4) then
                    if not u100 then
                        if u37.current then
                            ttsAudio.pause()

                            u37.current = false
                        end
                    elseif GetFFlagMomentsTTSStartTimePositioning and u37.current then
                        ttsAudio.pause()

                        u37.current = false
                    end
                elseif v4 < v3 then
                    local v5 = v4 - v2

                    if 0.1 < (math.abs((ttsAudio.getTimePosition(false)) - v5)) then
                        ttsAudio.seek(v5)
                    end

                    ttsAudio.play()

                    u37.current = true
                elseif not u100 then
                    if u37.current then
                        ttsAudio.pause()

                        u37.current = false
                    end
                elseif GetFFlagMomentsTTSStartTimePositioning and u37.current then
                    ttsAudio.pause()

                    u37.current = false
                end

                return function() -- Line: 117; upvalues: u37 (upval), ttsAudio (upval)
                    if u37.current then
                        ttsAudio.pause()

                        u37.current = false
                    end
                end
            end
        end,
        v7
    )

    v7 = {u49, v4, v5}
    useEffect(
        function()
            -- Line: 128
            -- upvalues: u49 (val), u20 (val), Signals (upval), controller (val), u40 (val), ttsAudio (val), u37 (val)
            -- upvalues: GetFFlagMomentsTTSStartTimePositioning (upval)
            if u49 and u20 ~= nil then
                local u4 = u20.startTime or 0
                return Signals.createEffect(function(a1)
                    -- Line: 135
                    -- upvalues: controller (upval), u40 (upval), ttsAudio (upval), u4 (val), u37 (upval)
                    -- upvalues: GetFFlagMomentsTTSStartTimePositioning (upval)
                    local v1 = controller.preview.playback.getPosition(a1)
                    local current = u40.current
                    u40.current = v1

                    if ttsAudio.getIsLoaded(false)
                        and controller.preview.playback.getIsPlaying(false) then
                        local v2 = ttsAudio.getTimeLength(false)

                        if v2 <= 0 then
                            return
                        end

                        local v3 = u4 + v2
                        local v4 = false

                        if u4 <= v1 then
                            v4 = v1 < v3
                        end

                        if not (0.5 < current - v1) then
                            if GetFFlagMomentsTTSStartTimePositioning and current < u4 and v4 then
                                ttsAudio.seek(v1 - u4)
                                ttsAudio.play()

                                u37.current = true
                            end

                            return
                        end

                        if v4 then
                            ttsAudio.seek(v1 - u4)
                            ttsAudio.play()

                            u37.current = true

                            return
                        end

                        if not GetFFlagMomentsTTSStartTimePositioning then
                            return
                        end

                        ttsAudio.pause()

                        u37.current = false
                    end
                end)
            end
        end,
        v7
    )

    return nil
end