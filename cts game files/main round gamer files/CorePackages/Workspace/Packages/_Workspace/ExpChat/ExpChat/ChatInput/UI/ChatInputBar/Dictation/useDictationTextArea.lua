-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.ChatInput.UI.ChatInputBar.Dictation.useDictationTextArea
-- Decompile time: 11.50 ms

local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local React = require(Parent.React)
local FFlagExpChatComposerInputBarFigmaParity = require(ExpChat.Flags.FFlagExpChatComposerInputBarFigmaParity)
local Localization = require(ExpChat.Localization)

require(script.Parent.useDictationInputBar)

local function lerp(a1, a2, a3) -- Line: 28; types: a1: number, a2: number, a3: number
    return a1 + (a2 - a1) * a3
end

return function(a1, a2)
    -- Line: 42
    -- upvalues: Localization (val), FFlagExpChatComposerInputBarFigmaParity (val), React (val)
    -- types: a2: table
    local v1 = Localization.useLocalization({transcribingText = "CoreScripts.TextChat.ChatWindow.Transcribing"})
    local transcribingText = if not v1.transcribingText then
        "Transcribing..."
    else
        if v1.transcribingText == "" then "Transcribing..." else v1.transcribingText
    local isAudioActive = if not a1 then nil else a1.dictation.bindings.isAudioActive
    local chatInputBarSettings = if not a1 then nil else a1.chatInputBarSettings
    local state = if not a1 then nil else a1.state
    local isTranscribing = if not a1 then false else a1.isTranscribing
    local u34 = if not a2.showPlaceholderText then
        0
    else
        if FFlagExpChatComposerInputBarFigmaParity then 0 else 0.5
    local useMemo = React.useMemo
    local v2 = {a2.transparencyValue, isAudioActive, u34}
    local v3 = useMemo(
        function() -- Line: 64; upvalues: isAudioActive (val), a2 (val), u34 (val), React (upval)
            if isAudioActive == nil then
                return a2.transparencyValue:map(function(a1) -- Line: 66; upvalues: u34 (upval); types: a1: number
                    local v1 = u34
                    return v1 + (1 - v1) * a1
                end)
            end

            return (React.joinBindings({fade = a2.transparencyValue, hide = isAudioActive})):map(function(a1)
                -- Line: 73
                -- upvalues: u34 (upval)
                local v1 = if not a1.hide then u34 else 1
                local fade = a1.fade

                return v1 + (1 - v1) * fade
            end)
        end,
        v2
    )
    local TextStrokeTransparency = if not chatInputBarSettings then
        0
    else
        chatInputBarSettings.TextStrokeTransparency
    local useMemo_2 = React.useMemo
    local v4 = {a2.transparencyValue, isAudioActive, TextStrokeTransparency}
    v2 = useMemo_2(
        function() -- Line: 80; upvalues: isAudioActive (val), a2 (val), TextStrokeTransparency (val), React (upval)
            if isAudioActive == nil then
                return a2.transparencyValue:map(function(a1)
                    -- Line: 82
                    -- upvalues: TextStrokeTransparency (upval)
                    -- types: a1: number
                    local v1 = TextStrokeTransparency
                    return v1 + (1 - v1) * a1
                end)
            end

            return (React.joinBindings({fade = a2.transparencyValue, hide = isAudioActive})):map(function(a1)
                -- Line: 89
                -- upvalues: TextStrokeTransparency (upval)
                local v1 = if not a1.hide then TextStrokeTransparency else 1
                local fade = a1.fade

                return v1 + (1 - v1) * fade
            end)
        end,
        v4
    )
    local customTextBoxRef = if not a1 then nil else a1.customTextBoxRef
    local textBoxRef = if not a1 then nil else a1.textBoxRef
    local PlaceholderColor3 = if not chatInputBarSettings then
        nil
    else
        chatInputBarSettings.PlaceholderColor3
    local TextColor3 = if not chatInputBarSettings then nil else chatInputBarSettings.TextColor3
    local v5 = {
        state,
        isTranscribing,
        transcribingText,
        customTextBoxRef,
        textBoxRef,
        PlaceholderColor3,
        TextColor3,
    }

    React.useEffect(
        function()
            -- Line: 103
            -- upvalues: customTextBoxRef (val), textBoxRef (val), isTranscribing (val), transcribingText (val)
            -- upvalues: PlaceholderColor3 (val), TextColor3 (val)
            if customTextBoxRef ~= nil and textBoxRef ~= nil then
                local current = if not customTextBoxRef.current then
                    textBoxRef.current
                else
                    customTextBoxRef.current

                if current == nil then
                    return
                end

                if isTranscribing then
                    current.Text = transcribingText
                    current.TextEditable = false
                    current.TextColor3 = PlaceholderColor3

                    return
                end

                current.TextEditable = true
                current.TextColor3 = TextColor3

                if current.Text == transcribingText then
                    current.Text = ""
                end
            end
        end,
        v5
    )

    return {textTransparency = v3, textStrokeTransparency = v2}
end