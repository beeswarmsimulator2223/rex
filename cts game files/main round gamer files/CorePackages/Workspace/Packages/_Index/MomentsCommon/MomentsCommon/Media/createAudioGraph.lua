-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCommon.MomentsCommon.Media.createAudioGraph
-- Decompile time: 5.58 ms

local MomentsCommon = script:FindFirstAncestor("MomentsCommon")
local audioDuckingFastInts = require(MomentsCommon.Media.audioDuckingFastInts)

return function(a1, a2, a3)
    -- Line: 54
    -- upvalues: audioDuckingFastInts (val)
    -- types: a1: userdata, a2: userdata, a3: table?
    local v1 = a3 or {}
    local masterVolume = if v1.masterVolume == nil then 0.2 else v1.masterVolume
    local u12 = v1.enableDucking == true
    local AudioFader = Instance.new("AudioFader")
    AudioFader.Name = "MasterFader"
    AudioFader.Volume = masterVolume
    AudioFader.Parent = a1
    local Wire = Instance.new("Wire")
    Wire.SourceInstance = AudioFader
    Wire.TargetInstance = a2
    Wire.Parent = AudioFader
    local u42 = nil

    if u12 then
        local v2 = audioDuckingFastInts.getCompressorParams()
        local AudioCompressor = Instance.new("AudioCompressor")
        AudioCompressor.Name = "DuckCompressor"
        AudioCompressor.Threshold = v2.threshold
        AudioCompressor.Ratio = v2.ratio
        AudioCompressor.Attack = v2.attack
        AudioCompressor.Release = v2.release
        AudioCompressor.MakeupGain = v2.makeupGain
        AudioCompressor.Parent = a1
        u42 = AudioCompressor
        local Wire_2 = Instance.new("Wire")
        Wire_2.SourceInstance = AudioCompressor
        Wire_2.TargetInstance = AudioFader
        Wire_2.Parent = AudioCompressor
    end

    local u46 = {}
    local u47 = false
    local u48 = false

    local function applyStem(a1) -- Line: 99; types: a1: table
        a1.fader.Volume = if not a1.muted then a1.targetVolume else 0
    end

    local function removeStem(a1) -- Line: 103; upvalues: u46 (val); types: a1: string
        local v1 = u46[a1]

        if not v1 then
            return
        end

        u46[a1] = nil
        v1.fader:Destroy()
    end

    return {
        addStem = function(a1_2, a2, a3, a4)
            -- Line: 114
            -- upvalues: u48 (ref), u46 (val), a1 (val), u12 (val), AudioFader (val), u42 (ref)
            -- types: a1_2: string, a2: userdata, a3: number?, a4: string?
            local Wire_4, Wire_5
            assert(not u48, "createAudioGraph: addStem after dispose")
            assert(not u46[a1_2], (("createAudioGraph: stem \"%*\" already added"):format(a1_2)))

            local v1 = a3 or 1
            local AudioFader_2 = Instance.new("AudioFader")
            AudioFader_2.Name = ("Stem_%*"):format(a1_2)
            AudioFader_2.Volume = v1
            AudioFader_2.Parent = a1
            local Wire = Instance.new("Wire")
            Wire.SourceInstance = a2
            Wire.TargetInstance = AudioFader_2
            Wire.Parent = AudioFader_2

            if not u12 then
                if not u12 then
                    Wire_5 = Instance.new("Wire")
                    Wire_5.SourceInstance = AudioFader_2
                    Wire_5.TargetInstance = AudioFader
                    Wire_5.Parent = AudioFader_2
                else
                    Wire_4 = Instance.new("Wire")
                    Wire_4.SourceInstance = AudioFader_2
                    Wire_4.TargetInstance = u42
                    Wire_4.Parent = AudioFader_2
                end
            elseif (a4 or "input") == "sidechain" then
                local Wire_2 = Instance.new("Wire")
                Wire_2.SourceInstance = AudioFader_2
                Wire_2.TargetInstance = AudioFader
                Wire_2.Parent = AudioFader_2
                local Wire_3 = Instance.new("Wire")
                Wire_3.SourceInstance = a2
                Wire_3.TargetInstance = u42
                Wire_3.TargetName = "Sidechain"
                Wire_3.Parent = AudioFader_2
            elseif not u12 then
                Wire_5 = Instance.new("Wire")
                Wire_5.SourceInstance = AudioFader_2
                Wire_5.TargetInstance = AudioFader
                Wire_5.Parent = AudioFader_2
            else
                Wire_4 = Instance.new("Wire")
                Wire_4.SourceInstance = AudioFader_2
                Wire_4.TargetInstance = u42
                Wire_4.Parent = AudioFader_2
            end

            u46[a1_2] = {muted = false, fader = AudioFader_2, targetVolume = v1}

            return function() -- Line: 167; upvalues: a1_2 (val), u46 (upval)
                local v1 = u46[a1_2]

                if not v1 then
                    return
                end

                u46[a1_2] = nil
                v1.fader:Destroy()
            end
        end,
        setVolume = function(a1, a2) -- Line: 172; upvalues: u48 (ref), u46 (val); types: a1: string, a2: number
            assert(not u48, "createAudioGraph: setVolume after dispose")

            local v1 = u46[a1]
            assert(v1, (("createAudioGraph: no stem \"%*\""):format(a1)))

            v1.targetVolume = a2
            v1.fader.Volume = if not v1.muted then v1.targetVolume else 0
        end,
        setMuted = function(a1, a2) -- Line: 180; upvalues: u48 (ref), u46 (val); types: a1: string, a2: boolean
            assert(not u48, "createAudioGraph: setMuted after dispose")

            local v1 = u46[a1]
            assert(v1, (("createAudioGraph: no stem \"%*\""):format(a1)))

            v1.muted = a2
            v1.fader.Volume = if not v1.muted then v1.targetVolume else 0
        end,
        setMasterMuted = function(a1)
            -- Line: 188
            -- upvalues: u48 (ref), u47 (ref), AudioFader (val), masterVolume (val)
            -- types: a1: boolean
            assert(not u48, "createAudioGraph: setMasterMuted after dispose")

            u47 = a1
            AudioFader.Volume = if not a1 then masterVolume else 0
        end,
        getMasterMuted = function() -- Line: 194; upvalues: u47 (ref)
            return u47
        end,
        getOutput = function() -- Line: 198; upvalues: a2 (val)
            return a2
        end,
        dispose = function() -- Line: 202; upvalues: u48 (ref), u46 (val), u42 (ref), AudioFader (val)
            if u48 then
                return
            end

            u48 = true

            for i, j in u46 do
                j.fader:Destroy()
            end

            table.clear(u46)

            if u42 ~= nil then
                u42:Destroy()
            end

            AudioFader:Destroy()
        end,
    }
end