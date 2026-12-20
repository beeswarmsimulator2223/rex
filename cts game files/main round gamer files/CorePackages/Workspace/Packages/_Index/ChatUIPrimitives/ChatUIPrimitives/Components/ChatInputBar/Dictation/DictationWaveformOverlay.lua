-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatUIPrimitives.ChatUIPrimitives.Components.ChatInputBar.Dictation.DictationWaveformOverlay
-- Decompile time: 1.44 ms

local Parent = script:FindFirstAncestor("ChatUIPrimitives").Parent
local React = require(Parent.React)
local ReactIs = require(Parent.ReactIs)
local Foundation = require(Parent.Foundation)
local Components = require(Parent.DictationCore.Components)

return React.memo(function(a1)
    -- Line: 23
    -- upvalues: React (val), Foundation (val), Components (val), ReactIs (val)
    -- types: a1: table
    return React.createElement(
        Foundation.View,
        {
            tag = "position-center-left anchor-center-left",
            ZIndex = 3,
            Size = UDim2.new(1, 0, 0, a1.lineHeight),
            Visible = a1.isAudioActiveBinding,
        },
        {
            Waveform = React.createElement(
                Components.Waveform,
                {
                    isActive = a1.isAudioActive,
                    audioDeviceInput = a1.audioDeviceInput,
                    onSample = a1.onWaveformSample,
                    transcribedSamplesBinding = a1.transcribedSamplesBinding,
                    transparencyValue = if not ReactIs.isBinding(a1.transparencyValue) then
                        nil
                    else
                        a1.transparencyValue,
                }
            ),
        }
    )
end)