-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.ChatInput.UI.ChatInputBar.Waveform.useAudioAnalyzer
-- Decompile time: 1.41 ms

local Parent = (script:FindFirstAncestor("ExpChat")).Parent
local React = require(Parent.React)

return function(a1) -- Line: 10; upvalues: React (val); types: a1: userdata?
    local u4 = React.useRef(nil)
    local v1 = {a1}

    React.useEffect(
        function() -- Line: 13; upvalues: a1 (val), u4 (val)
            if not a1 then
                return
            end

            local AudioAnalyzer = Instance.new("AudioAnalyzer")
            AudioAnalyzer.SpectrumEnabled = false
            AudioAnalyzer.Name = "WaveformAnalyzer"
            AudioAnalyzer.Parent = a1.Parent
            u4.current = AudioAnalyzer
            local Wire = Instance.new("Wire")
            Wire.SourceInstance = a1
            Wire.TargetInstance = AudioAnalyzer
            Wire.Parent = a1.Parent

            return function() -- Line: 29; upvalues: Wire (val), AudioAnalyzer (val), u4 (upval)
                Wire:Destroy()
                AudioAnalyzer:Destroy()

                u4.current = nil
            end
        end,
        v1
    )

    return u4
end