-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCreation.MomentsCreation.Hooks.useAudioPlayback
-- Decompile time: 10.52 ms

local MomentsCreation = script:FindFirstAncestor("MomentsCreation")
local Parent = MomentsCreation.Parent
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local MomentsCommon = require(Parent.MomentsCommon)
local React = require(Parent.React)
local fadeVolume = require(MomentsCreation.Audio.fadeVolume)
local startAudioOnLoad = require(MomentsCreation.Audio.startAudioOnLoad)
local GetFFlagMomentsTTSAudioOverlay = require(MomentsCreation.Flags.GetFFlagMomentsTTSAudioOverlay)
local useCallback = React.useCallback
local useEffect = React.useEffect
local useMemo = React.useMemo
local useRef = React.useRef
local useState = React.useState
local useToggleState = MomentsCommon.Hooks.useToggleState
local LocalPlayer = Players.LocalPlayer

local function assetIdAsContent(a1) -- Line: 67; types: a1: number?
    if a1 == nil then
        return nil
    end

    return (("rbxassetid://%*"):format(a1))
end

return function(a1, a2, a3)
    -- Line: 74
    -- upvalues: useRef (val), useToggleState (val), useState (val), useMemo (val), useCallback (val), useEffect (val)
    -- upvalues: startAudioOnLoad (val), LocalPlayer (val), GetFFlagMomentsTTSAudioOverlay (val), fadeVolume (val)
    -- upvalues: RunService (val)
    -- types: a1: boolean, a2: number?, a3: table?
    local v1 = a3 or {}
    local autoplay = if v1.autoplay == nil then false else v1.autoplay
    local looping = if v1.looping == nil then false else v1.looping
    local playbackRegion = v1.playbackRegion

    if not playbackRegion then
        playbackRegion = NumberRange.new(0, (1 / 0))
    end

    local duckScalar = if v1.duckScalar == nil then 1 else v1.duckScalar
    local u25 = useRef(nil)
    local u32 = useToggleState(autoplay)
    local u35 = useToggleState(false)
    local u38 = useRef(u32.enabled)
    u38.current = u32.enabled
    local u42, u43 = useState(0)
    local v2, u47 = useState(0)
    local v3, u51 = useState(0)
    local v4, u55 = useState(0)
    local v5 = {a2}
    local u65 = useMemo(
        function() -- Line: 100; upvalues: a2 (val)
            if a2 == nil then
                return nil
            end

            return (("rbxassetid://%*"):format(a2))
        end,
        v5
    )
    local v6 = {u42, playbackRegion}
    local v7 = useCallback(
        function(a1) -- Line: 104; upvalues: u25 (val), playbackRegion (val), u42 (val); types: a1: number
            local current = u25.current

            if current then
                current.TimePosition = math.clamp(a1 + playbackRegion.Min, 0, u42)
            end
        end,
        v6
    )
    local v8 = {a1, playbackRegion}
    local u84 = useCallback(
        function() -- Line: 111; upvalues: a1 (val), u25 (val), u55 (val), playbackRegion (val), u47 (val)
            if not a1 then
                return
            end

            local current = u25.current

            if current then
                u55(current.TimePosition - playbackRegion.Min)
                u47(current.TimePosition)
            end
        end,
        v8
    )
    local v9 = {u65}

    useEffect(
        function()
            -- Line: 125
            -- upvalues: u65 (val), playbackRegion (val), looping (val), u43 (val), u25 (val), startAudioOnLoad (upval)
            -- upvalues: u38 (val), LocalPlayer (upval)
            if u65 == nil then
                return
            end

            local Folder = Instance.new("Folder")
            Folder.Name = ("AudioPlayback_%*"):format(u65)
            local AudioPlayer = Instance.new("AudioPlayer")
            AudioPlayer.Asset = u65
            AudioPlayer.PlaybackRegion = playbackRegion
            AudioPlayer.Looping = looping
            AudioPlayer.Parent = Folder
            AudioPlayer.Volume = 0.2

            ;(AudioPlayer:GetPropertyChangedSignal("TimeLength")):Connect(function()
                -- Line: 140
                -- upvalues: u43 (upval), AudioPlayer (val)
                u43(AudioPlayer.TimeLength)
            end)

            u43(AudioPlayer.TimeLength)

            local AudioDeviceOutput = Instance.new("AudioDeviceOutput")
            AudioDeviceOutput.Parent = Folder
            local Wire = Instance.new("Wire")
            Wire.SourceInstance = AudioPlayer
            Wire.TargetInstance = AudioDeviceOutput
            Wire.Parent = Folder
            u25.current = AudioPlayer
            local u38_2 = startAudioOnLoad(
                AudioPlayer,
                function() -- Line: 155; upvalues: u38 (upval)
                    return u38.current
                end
            )
            local u39 = false

            task.spawn(function() -- Line: 161; upvalues: LocalPlayer (upval), u39 (ref), Folder (val)
                local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")

                if u39 then
                    return
                end

                Folder.Parent = PlayerGui
            end)

            return function() -- Line: 169; upvalues: u39 (ref), u38_2 (val), Folder (val)
                u39 = true

                if u38_2 ~= nil then
                    u38_2:Disconnect()
                end

                Folder:Destroy()
            end
        end,
        v9
    )

    v9 = {playbackRegion}
    useEffect(
        function() -- Line: 178; upvalues: u25 (val), playbackRegion (val)
            local current = u25.current

            if current then
                current.PlaybackRegion = playbackRegion

                if current.IsReady then
                    current.TimePosition = playbackRegion.Min
                end
            end
        end,
        v9
    )

    v9 = {u42, playbackRegion}
    useEffect(
        function() -- Line: 188; upvalues: u51 (val), playbackRegion (val), u42 (val)
            u51((math.min(playbackRegion.Max - playbackRegion.Min, u42)))
        end,
        v9
    )

    v9 = {u32.enabled, u65}
    useEffect(
        function() -- Line: 195; upvalues: u25 (val), u32 (val)
            local current = u25.current

            if current then
                if not current.IsReady then
                    current.PlaybackSpeed = 0
                    return
                end

                if not u32.enabled then
                    current.PlaybackSpeed = 0

                    if current.IsPlaying then
                        current:Stop()
                    end
                else
                    current.PlaybackSpeed = 1

                    if not current.IsPlaying then
                        current:Play()
                    end
                end
            end
        end,
        v9
    )

    v9 = {u35.enabled, u32.enabled}
    useEffect(
        function() -- Line: 218; upvalues: GetFFlagMomentsTTSAudioOverlay (upval), u25 (val), u35 (val), u32 (val)
            if GetFFlagMomentsTTSAudioOverlay then
                return
            end

            local current = u25.current

            if current ~= nil then
                current.Volume = if u35.enabled then 0 else if u32.enabled then 0.2 else 0
            end
        end,
        v9
    )

    v9 = {u35.enabled, u32.enabled, duckScalar, u65}
    useEffect(
        function()
            -- Line: 230
            -- upvalues: GetFFlagMomentsTTSAudioOverlay (upval), u25 (val), u35 (val), u32 (val), fadeVolume (upval)
            -- upvalues: duckScalar (val)
            if not GetFFlagMomentsTTSAudioOverlay then
                return
            end

            local current = u25.current

            if current == nil then
                return
            end

            if not u35.enabled and u32.enabled then
                fadeVolume(current, 0.2 * duckScalar)
                return
            end

            fadeVolume(current, 0, true)
        end,
        v9
    )

    local u128 = useCallback(
        function() -- Line: 246; upvalues: u32 (val)
            u32.disable()
        end,
        {}
    )
    local v10 = {u84, u128, u65}

    useEffect(
        function() -- Line: 253; upvalues: u25 (val), RunService (upval), u84 (val), u128 (val)
            local u0 = {}
            local current = u25.current

            if current then
                table.insert(u0, (RunService.RenderStepped:Connect(u84)))
                table.insert(u0, (current.Ended:Connect(u128)))
            end

            return function() -- Line: 261; upvalues: u0 (val)
                for i, j in u0 do
                    j:Disconnect()
                end
            end
        end,
        v10
    )

    return {
        timeline = {
            duration = v3,
            elapsed = v4,
            seek = v7,
            timeLength = u42,
            timePosition = v2,
        },
        playback = {
            isPlaying = u32.enabled,
            pause = u32.disable,
            play = u32.enable,
            toggle = u32.toggle,
        },
        volume = {
            isMuted = u35.enabled,
            mute = u35.enable,
            unmute = u35.disable,
            toggle = u35.toggle,
        },
        ref = u25,
    }
end