-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatUIPrimitives.ChatUIPrimitives.Components.ChatInputBar.Dictation.useChatInputBarDictation
-- Decompile time: 3.51 ms

local Parent = script:FindFirstAncestor("ChatUIPrimitives").Parent
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)
local useDictationInputBar = require(Parent.DictationCore.useDictationInputBar)
local Constants = require(Parent.DictationCore.Constants)
local getDictationInputMode = require(script.Parent.getDictationInputMode)
local FFlagMessageComposerDictationNotices = require(Parent.SharedFlags).FFlagMessageComposerDictationNotices
local useDictationNotices = if not FFlagMessageComposerDictationNotices then
    nil
else
    require(script.Parent.useDictationNotices)
local DictationState = Constants.DictationState

return function(a1, a2, a3, a4, a5)
    -- Line: 59
    -- upvalues: React (val), FFlagMessageComposerDictationNotices (val), useDictationNotices (val)
    -- upvalues: useDictationInputBar (val), getDictationInputMode (val), DictationState (val), SignalsReact (val)
    -- types: a1: table?, a2: table, a3: function, a4: boolean, a5: boolean
    local u6 = a1 ~= nil
    local v1, u12 = React.useBinding(not a4)
    local v2 = {a4}

    React.useEffect(
        function() -- Line: 69; upvalues: u12 (val), a4 (val)
            u12(not a4)
        end,
        v2
    )

    v2 = {a2}
    local v3 = React.useCallback(
        function() -- Line: 73; upvalues: a2 (val)
            local current = a2.current

            if current then
                return current.Text
            end

            return nil
        end,
        v2
    )
    local v4 = {a2}
    local v5 = React.useCallback(
        function(a1) -- Line: 77; upvalues: a2 (val); types: a1: string
            local current = a2.current

            if current then
                current.Text = a1
            end
        end,
        v4
    )
    local onError = if not a1 then nil else a1.onError
    v4 = if not FFlagMessageComposerDictationNotices then
        nil
    else
        useDictationNotices(u6 and onError == nil)

    if FFlagMessageComposerDictationNotices and onError == nil then
        onError = v4.onError
    end

    local v6 = useDictationInputBar({
        getText = v3,
        setText = v5,
        onSubmit = a3,
        hasText = v1,
        inputMode = getDictationInputMode(if not a1 then nil else a1.handsFreeEnabled),
        onError = onError,
        onPermissionResolved = if not FFlagMessageComposerDictationNotices then nil else v4.onPermissionResolved,
        containerName = if not a1 then nil else a1.surfaceName,
        logger = if not a1 then nil else a1.logger,
    })
    local getDictationState = v6.dictation.getDictationState
    local cancel = v6.dictation.cancel
    local v7 = {a5, u6, getDictationState, cancel}

    React.useEffect(
        function()
            -- Line: 111
            -- upvalues: a5 (val), u6 (val), getDictationState (val), DictationState (upval), cancel (val)
            if not a5 then
                if (getDictationState(false)) ~= DictationState.Idle then
                    cancel()
                end
            elseif not u6 and (getDictationState(false)) ~= DictationState.Idle then
                cancel()
            end
        end,
        v7
    )

    local v8 = SignalsReact.useSignalState(getDictationState)
    local v9 = u6

    if v9 then
        v9 = true

        if v8 ~= DictationState.Recording then
            v9 = v8 == DictationState.Transcribing
        end
    end

    local u154 = u6

    if u154 then
        u154 = v8 ~= DictationState.Idle
    end

    local onActiveChanged = if not a1 then nil else a1.onActiveChanged
    local v10 = {u154, onActiveChanged}

    React.useEffect(
        function() -- Line: 125; upvalues: onActiveChanged (val), u154 (val)
            if onActiveChanged ~= nil and u154 then
                onActiveChanged(true)
                return function() -- Line: 130; upvalues: onActiveChanged (upval)
                    onActiveChanged(false)
                end
            end

            return nil
        end,
        v10
    )

    if FFlagMessageComposerDictationNotices then
        local onSessionStarted = v4.onSessionStarted
        local v11 = {u154, onSessionStarted}

        React.useEffect(
            function() -- Line: 138; upvalues: u154 (val), onSessionStarted (val)
                if u154 then
                    onSessionStarted()
                end
            end,
            v11
        )
    end

    return u6, v6, v9
end