-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCommon.MomentsCommon.Media.Nodes.createTtsNode
-- Decompile time: 10.10 ms

local MomentsCommon = script:FindFirstAncestor("MomentsCommon")
local HttpService = game:GetService("HttpService")

require(MomentsCommon.Media.MediaTypes)
require(MomentsCommon.Media.mediaNodeRegistry)

local audioDuckingFastInts = require(MomentsCommon.Media.audioDuckingFastInts)
local FFlagMomentsVideoPermissionContextFix = require(MomentsCommon.Flags.FFlagMomentsVideoPermissionContextFix)

local function toAssetUri(a1, a2, a3) -- Line: 59; upvalues: HttpService (val); types: a2: string?, a3: boolean?
    if typeof(a1) == "string" and string.find(a1, "://") ~= nil then
        return a1
    end

    local v1 = ("rbxassetid://%*"):format(a1)

    if a2 ~= nil and a2 ~= "" then
        local v2 = ("%*&accessContext=%*"):format(v1, (HttpService:UrlEncode(a2)))

        if a3 then
            return v2
        end

        return (("%*&permissionContext=ignoreUniverse"):format(v2))
    end

    return v1
end

local function defaultLoadSpeech(a1) -- Line: 85; types: a1: userdata
    if not game:GetEngineFeature("TextToSpeechPlatformPreview") then
        return Enum.AssetFetchStatus.Failure
    end

    return a1:LoadPlatformAsync()
end

return {
    kind = "tts",
    create = function(a1, a2)
        -- Line: 94
        -- upvalues: audioDuckingFastInts (val), toAssetUri (val), FFlagMomentsVideoPermissionContextFix (val)
        -- upvalues: defaultLoadSpeech (val)
        local parent = a1.parent
        assert(parent ~= nil, "createTtsNode: spec.parent (the item media folder) is required")

        local assetId = a1.assetId
        local assetAccessContext = a1.assetAccessContext
        local u13 = a1.startTime or 0
        local u14 = {startTime = u13}
        local volume = a1.volume or audioDuckingFastInts.getTtsVolume()
        local u27 = if assetId == nil then
            nil
        else
            Content.fromUri((toAssetUri(assetId, assetAccessContext)))
        local v1 = u27

        if FFlagMomentsVideoPermissionContextFix and game.GameId == 0 and assetId ~= nil then
            v1 = Content.fromUri((toAssetUri(assetId, assetAccessContext, true)))
        end

        local u82 = nil

        if v1 ~= nil then
            local AudioPlayer = Instance.new("AudioPlayer")
            AudioPlayer.Name = ("Tts_%*"):format(a1.id)
            AudioPlayer.AudioContent = v1
            AudioPlayer.PlaybackSpeed = 0
            AudioPlayer.TimePosition = 0
            AudioPlayer.Parent = parent
            u82 = AudioPlayer
        end

        local text = a1.text
        local u81 = nil

        if u82 == nil and text ~= nil and text ~= "" then
            local AudioTextToSpeech = Instance.new("AudioTextToSpeech")
            AudioTextToSpeech.Name = ("Tts_%*"):format(a1.id)
            AudioTextToSpeech.Text = text
            AudioTextToSpeech.VoiceId = tostring(a1.voiceId)
            AudioTextToSpeech.PlaybackSpeed = 0
            AudioTextToSpeech.TimePosition = 0
            AudioTextToSpeech.Parent = parent
            u81 = AudioTextToSpeech
            u82 = AudioTextToSpeech
        end

        local loadSpeech = a2.loadSpeech

        if not loadSpeech then
            loadSpeech = defaultLoadSpeech
        end

        local u94 = u81 == nil
        local u95 = false
        local u96 = false
        local u110 = false
        local u111 = false
        local u112 = nil
        local v2 = {
            kind = "tts",
            usesDecoder = false,
            id = a1.id,
            assets = function() -- Line: 154; upvalues: u27 (val)
                if u27 ~= nil then
                    return {u27}
                end

                return {}
            end,
            download = function()
                -- Line: 158
                -- upvalues: u96 (ref), u81 (ref), u95 (ref), loadSpeech (val), u94 (ref), u27 (val), a2 (val)
                if u96 then
                    return
                end

                if u81 ~= nil and not u95 then
                    u95 = true
                    task.spawn(function()
                        -- Line: 166
                        -- upvalues: loadSpeech (upval), u81 (upval), u96 (upval), u94 (upval)
                        local success, err = pcall(loadSpeech, u81)

                        if not u96 and success and err == Enum.AssetFetchStatus.Success then
                            u94 = true
                        end
                    end)
                end

                if u27 == nil then
                    return
                end

                a2.contentProvider:PreloadAsync({u27.Uri})
            end,
            play = function() -- Line: 190; upvalues: u96 (ref), u82 (ref), u110 (ref)
                if not u96 and u82 ~= nil then
                    u110 = true
                end
            end,
            pause = function() -- Line: 198; upvalues: u96 (ref), u82 (ref), u110 (ref), u111 (ref)
                if not u96 and u82 ~= nil then
                    u110 = false
                    u111 = false
                    u82.PlaybackSpeed = 0
                end
            end,
            seek = function(a1) -- Line: 209; upvalues: u96 (ref), u82 (ref), u13 (val); types: a1: number
                if not u96 and u82 ~= nil then
                    local v1 = math.max(0, a1 - u13)
                    local TimeLength = u82.TimeLength

                    if TimeLength > 0 then
                        v1 = math.clamp(v1, 0, TimeLength)
                    end

                    u82.TimePosition = v1
                end
            end,
            realignToRegionStart = function() -- Line: 222; upvalues: u96 (ref), u82 (ref), u111 (ref)
                if not u96 and u82 ~= nil then
                    u82.PlaybackSpeed = 0
                    u82.TimePosition = 0
                    u111 = false
                end
            end,
            syncToClock = function(a1)
                -- Line: 233
                -- upvalues: u96 (ref), u82 (ref), u110 (ref), u94 (ref), u112 (ref), u13 (val), u111 (ref)
                -- types: a1: number
                if not u96 and u82 ~= nil and u110 and u94 then
                    local v1
                    local v2 = u112
                    u112 = a1
                    local v3 = false

                    if v2 ~= nil then
                        v3 = v2 < a1
                    end

                    if not (u13 <= a1) then
                        if u111 then
                            u82.PlaybackSpeed = 0
                            u82.TimePosition = 0
                            u111 = false
                        end

                        return
                    end

                    local v4 = math.max(0, a1 - u13)

                    if u111 then
                        local TimeLength_2 = u82.TimeLength
                        v1 = true

                        if not (TimeLength_2 <= 0) then
                            v1 = v4 < TimeLength_2
                        end

                        if v1 then
                            v1 = v4 - u82.TimePosition

                            if not (v1 > 0.1) and not (v1 < -0.5) then
                                return
                            end

                            u82.TimePosition = v4

                            return
                        end

                        return
                    end

                    if not v3 then
                        return
                    end

                    local TimeLength = u82.TimeLength
                    v1 = true

                    if not (TimeLength <= 0) then
                        v1 = v4 < TimeLength
                    end

                    if not v1 then
                        return
                    end

                    u82.TimePosition = v4
                    u82.PlaybackSpeed = 1

                    if not u82.IsPlaying then
                        u82:Play()
                    end

                    u111 = true
                end
            end,
            getRegion = function() -- Line: 275; upvalues: u14 (val)
                return u14
            end,
            dispose = function() -- Line: 279; upvalues: u96 (ref), u82 (ref)
                if u96 then
                    return
                end

                u96 = true

                if u82 ~= nil then
                    u82:Destroy()
                end
            end,
        }

        if u82 ~= nil then
            function v2.getAudioSource() -- Line: 307; upvalues: u82 (ref)
                return u82
            end

            v2.audioStem = {role = "sidechain", stemId = a1.id, defaultVolume = volume}
        end

        return v2
    end,
    hasAudioRemaining = function(a1, a2) -- Line: 73; types: a1: number, a2: number
        local v1 = true

        if not (a2 <= 0) then
            v1 = a1 < a2
        end

        return v1
    end,
}