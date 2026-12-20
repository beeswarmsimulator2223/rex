-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.ChatInput.UI.ChatInputBar.Dictation.DictationWaveform
-- Decompile time: 5.03 ms

local Parent = script:FindFirstAncestor("ExpChat").Parent
local React = require(Parent.React)
local useTokens = require(Parent.Foundation).Hooks.useTokens
local Waveform = require(script.Parent.Parent.Waveform)

require(script.Parent.useTranscribedSamples)

local u27 = React.createBinding({})

local function isItemTranscribed(a1, a2) -- Line: 34; types: a1: table, a2: number
    for i, j in a1 do
        if j.startIdx <= a2 and a2 <= j.endIdx then
            return true
        end
    end

    return false
end

local function fadeInTransparency(a1, a2) -- Line: 43; types: a1: number, a2: number
    if a2 <= a1 then
        return 0
    end

    return 1 - a1 / a2
end

local function compositeWithFade(a1, a2) -- Line: 50; types: a1: number, a2: number
    return a1 + a2 * (1 - a1)
end

return React.memo(function(a1)
    -- Line: 63
    -- upvalues: useTokens (val), u27 (val), React (val), Waveform (val)
    -- types: a1: table
    local v1 = useTokens()
    local Color3 = v1.Color.Content.Emphasis.Color3
    local Color3_2 = v1.Color.Content.Muted.Color3
    local Color3_3 = v1.Color.System.Success.Color3
    local transcribedSamplesBinding = a1.transcribedSamplesBinding

    if not transcribedSamplesBinding then
        transcribedSamplesBinding = u27
    end

    local transparencyValue = a1.transparencyValue
    local u20 = a1.fadeInTicks or 10

    return React.createElement(
        Waveform,
        {
            isActive = a1.isActive,
            audioDeviceInput = a1.audioDeviceInput,
            onSample = a1.onSample,
            bindBarStyle = React.useCallback(
                function(a1)
                    -- Line: 74
                    -- upvalues: transcribedSamplesBinding (val), transparencyValue (val), React (upval), Color3_2 (val)
                    -- upvalues: Color3_3 (val), u20 (val), Color3 (val)
                    local v1 = {sample = a1, transcribed = transcribedSamplesBinding}

                    if transparencyValue ~= nil then
                        v1.fade = transparencyValue
                    end

                    return (React.joinBindings(v1)):map(function(a1)
                        -- Line: 82
                        -- upvalues: Color3_2 (upval), Color3_3 (upval), u20 (upval), Color3 (upval)
                        local v1, v2, v3
                        local sample = a1.sample
                        local transcribed = a1.transcribed

                        if sample.age ~= nil then
                            local age, age_2, v4
                            local itemIdx = sample.itemIdx

                            for i, j in transcribed do
                                if j.startIdx <= itemIdx and itemIdx <= j.endIdx then
                                    if false then
                                        v1 = Color3
                                        age_2 = sample.age
                                        v4 = u20
                                        v2 = if not (v4 <= age_2) then 1 - age_2 / v4 else 0
                                    else
                                        v1 = Color3_3
                                        age = sample.age
                                        v4 = u20
                                        v2 = if not (v4 <= age) then 1 - age / v4 else 0
                                    end

                                    if a1.fade ~= nil then
                                        v3 = v2
                                        v2 = v3 + a1.fade * (1 - v3)
                                    end

                                    return {color = v1, transparency = v2}
                                end
                            end

                            if true then
                                v1 = Color3
                                age_2 = sample.age
                                v4 = u20
                                v2 = if not (v4 <= age_2) then 1 - age_2 / v4 else 0
                            else
                                v1 = Color3_3
                                age = sample.age
                                v4 = u20
                                v2 = if not (v4 <= age) then 1 - age / v4 else 0
                            end
                        else
                            v1 = Color3_2
                            v2 = 0.85
                        end

                        if a1.fade ~= nil then
                            v3 = v2
                            v2 = v3 + a1.fade * (1 - v3)
                        end

                        return {color = v1, transparency = v2}
                    end)
                end,
                {
                    Color3,
                    Color3_2,
                    Color3_3,
                    transcribedSamplesBinding,
                    transparencyValue,
                    u20,
                }
            ),
        }
    )
end)