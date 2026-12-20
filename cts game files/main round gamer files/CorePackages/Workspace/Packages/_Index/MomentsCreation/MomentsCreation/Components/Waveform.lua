-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCreation.MomentsCreation.Components.Waveform
-- Decompile time: 2.59 ms

local MomentsCreation = script:FindFirstAncestor("MomentsCreation")
local Parent = MomentsCreation.Parent
local Dash = require(Parent.Dash)
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local View = Foundation.View
local useAudioWaveform = require(MomentsCreation.Hooks.useAudioWaveform)
local useTokens = Foundation.Hooks.useTokens
local Constants = require(MomentsCreation.Constants)
local WaveformWidth = Constants.AudioWaveform.WaveformWidth
local WaveformPadding = Constants.AudioWaveform.WaveformPadding
local WaveformMinHeight = Constants.AudioWaveform.WaveformMinHeight

return React.forwardRef(function(a1, a2)
    -- Line: 33
    -- upvalues: useTokens (val), useAudioWaveform (val), React (val), View (val), WaveformPadding (val), Dash (val)
    -- upvalues: WaveformWidth (val), WaveformMinHeight (val)
    -- types: a1: table
    local u3 = useTokens()
    local u7 = useAudioWaveform(a1.audioAssetId, a1.videoDuration)
    local useEffect = React.useEffect
    local v1 = {a1.audioAssetId, a1.onWaveformReady, u7}

    useEffect(
        function() -- Line: 37; upvalues: u7 (val), a1 (val)
            if u7 and #u7 > 0 then
                a1.onWaveformReady()
            end
        end,
        v1
    )

    return React.createElement(
        View,
        {
            tag = "align-x-left align-y-center anchor-center-left auto-x size-0-full row",
            Position = a1.position,
            ZIndex = a1.zIndex,
            layout = {
                FillDirection = Enum.FillDirection.Horizontal,
                Padding = UDim.new(0, WaveformPadding),
            },
            ref = a2,
        },
        Dash.map(
            u7,
            function(a1, a2)
                -- Line: 55
                -- upvalues: React (upval), View (upval), WaveformWidth (upval), WaveformMinHeight (upval), u3 (val)
                -- types: a1: number, a2: number
                return React.createElement(
                    View,
                    {
                        tag = "radius-circle",
                        key = a2,
                        LayoutOrder = a2,
                        Size = UDim2.new(0, WaveformWidth, a1, WaveformMinHeight),
                        backgroundStyle = u3.Color.Content.Muted,
                    }
                )
            end
        )
    )
end)