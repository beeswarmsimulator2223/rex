-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.DictationCore.DictationCore.Dictation.useDictationInputBar
-- Decompile time: 4.87 ms

local DictationCore = script:FindFirstAncestor("DictationCore")
local Parent = DictationCore.Parent
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)
local FFlagMessageComposerDictationNotices = require(Parent.SharedFlags).FFlagMessageComposerDictationNotices
local useDictation_2 = require(script.Parent.useDictation)
local DictationMode = require(script.Parent.DictationMode)
local DictationInputMode = require(script.Parent.DictationInputMode)

require(script.Parent.requestMicPermission)

local joinPhrase = require(DictationCore.Utils.joinPhrase)
local useTranscribedSamples = require(DictationCore.UI.useTranscribedSamples)
local useDictation = useDictation_2.useDictation
local DictationState = useDictation_2.DictationState

return function(a1)
    -- Line: 80
    -- upvalues: useTranscribedSamples (val), React (val), DictationMode (val), joinPhrase (val), useDictation (val)
    -- upvalues: FFlagMessageComposerDictationNotices (val), SignalsReact (val), DictationState (val)
    -- upvalues: DictationInputMode (val)
    -- types: a1: table
    local getText = a1.getText
    local setText = a1.setText
    local onSubmit = a1.onSubmit
    local u5 = useTranscribedSamples()
    local u9 = React.useRef(nil)
    local v1 = React.useCallback(
        function(a1, a2) -- Line: 91; upvalues: u9 (val); types: a1: number, a2: number
            u9.current = a1
        end,
        {}
    )
    local v2 = {u5}
    local v3 = React.useCallback(
        function(a1) -- Line: 95; upvalues: DictationMode (upval), u9 (val), u5 (val)
            if a1 ~= DictationMode.Continuous then
                return
            end

            if u9.current ~= nil then
                u5.begin(u9.current)
            end
        end,
        v2
    )
    local v4 = {u5}
    local v5 = React.useCallback(
        function(a1) -- Line: 106; upvalues: u9 (val), u5 (val); types: a1: boolean
            if not a1 then
                u9.current = nil
                u5.reset()
            end
        end,
        v4
    )
    local v6 = {getText, setText, onSubmit, u5}
    v4 = useDictation({
        onTranscription = React.useCallback(
            function(a1, a2)
                -- Line: 113
                -- upvalues: DictationMode (upval), u9 (val), u5 (val), getText (val), joinPhrase (upval), setText (val)
                -- upvalues: onSubmit (val)
                -- types: a1: string
                if a2 == DictationMode.Continuous and u9.current ~= nil then
                    u5.commit(u9.current)
                end

                local v1 = getText()

                if v1 == nil then
                    return
                end

                local v2 = joinPhrase(v1, a1)
                setText(v2)

                if a2 == DictationMode.Continuous then
                    onSubmit(v2)
                end
            end,
            v6
        ),
        onSpeechStarted = v3,
        onActivityChanged = v5,
        onError = a1.onError,
        onPermissionResolved = if not FFlagMessageComposerDictationNotices then nil else a1.onPermissionResolved,
        logger = a1.logger,
        containerName = a1.containerName,
    })
    v6 = SignalsReact.useSignalState(v4.getDictationState)
    local v7 = true

    if v6 ~= DictationState.Recording then
        v7 = v6 == DictationState.Listening
    end

    local hasText = a1.hasText
    local isIdle = v4.bindings.isIdle
    local v8 = {hasText, isIdle}
    local u71 = React.useMemo(
        function() -- Line: 143; upvalues: React (upval), hasText (val), isIdle (val)
            return React.joinBindings({hasText = hasText, isIdle = isIdle}):map(function(a1) -- Line: 147
                return not a1.hasText or not a1.isIdle
            end)
        end,
        v8
    )
    local v9 = {u71}
    local v10 = React.useMemo(
        function() -- Line: 151; upvalues: u71 (val)
            return u71:map(function(a1) -- Line: 152; types: a1: boolean
                return not a1
            end)
        end,
        v9
    )
    v8 = {dictation = v4}
    local inputMode = a1.inputMode or DictationInputMode.Standard
    v8.inputMode = inputMode
    v8.isAudioActive = v7
    v8.isMicVisible = u71
    v8.isSubmitVisible = v10
    v8.onWaveformSample = v1
    v8.transcribedSamplesBinding = u5.binding

    return v8
end