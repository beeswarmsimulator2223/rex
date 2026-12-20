-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.ChatInput.UI.ChatInputBar.Waveform.WaveformAudio
-- Decompile time: 89.30 ms

local useAudioAnalyzer = require(script.Parent.useAudioAnalyzer)
local u6 = Random.new()

return {
    BAR_WIDTH = 2,
    BAR_GAP = 2,
    ITEM_WIDTH = 4,
    RENDER_INTERVAL = 0.1,
    amplitudeToDecibels = function(a1) -- Line: 13; types: a1: number
        if a1 <= 0 then
            return (-1 / 0)
        end

        return math.log10(a1) * 20
    end,
    amplitudeToNormalized = function(a1) -- Line: 20; types: a1: number
        local v1

        if (if not (a1 <= 0) then math.log10(a1) * 20 else (-1 / 0)) == (-1 / 0) then
            return 0
        end

        return (math.clamp((v1 - -60) / 60, 0, 1))
    end,
    sampleVolume = function(a1, a2, a3) -- Line: 33; upvalues: u6 (val); types: a1: userdata?, a2: table, a3: boolean
        if not a1 then
            return u6:NextNumber(0, 1)
        end

        local RmsLevel = a1.RmsLevel
        local v1 = if not (RmsLevel <= 0) then math.log10(RmsLevel) * 20 else (-1 / 0)
        local v2 = if v1 ~= (-1 / 0) then math.clamp((v1 - -60) / 60, 0, 1) else 0
        local v3 = math.max(a2.current * 0.95, v2)
        a2.current = v3

        if not a3 then
            return v2
        end

        if v3 > 0.01 then
            return v2 / v3
        end

        return v2
    end,
    useAudioAnalyzer = useAudioAnalyzer,
}