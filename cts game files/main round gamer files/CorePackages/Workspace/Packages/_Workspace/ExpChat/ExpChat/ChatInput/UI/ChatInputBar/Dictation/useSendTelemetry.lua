-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.ChatInput.UI.ChatInputBar.Dictation.useSendTelemetry
-- Decompile time: 5.06 ms

local Parent = (script:FindFirstAncestor("ExpChat")).Parent
local React = require(Parent.React)

require(script.Parent.DictationMode)

local DictationAnalytics = require(script.Parent.DictationAnalytics)

local function classifyEditType(a1, a2)
    -- Line: 29
    -- upvalues: DictationAnalytics (val)
    -- types: a1: string, a2: string
    if #a2 == 0 then
        return DictationAnalytics.EditTypes.FullClear
    end

    local v1 = #a2

    if #a1 < v1 and string.sub(a2, 1, #a1) == a1 then
        return DictationAnalytics.EditTypes.Addition
    end

    if #a2 < #a1 and string.sub(a1, 1, #a2) == a2 then
        return DictationAnalytics.EditTypes.Deletion
    end

    return DictationAnalytics.EditTypes.Mixed
end

return function(a1)
    -- Line: 42
    -- upvalues: React (val), DictationAnalytics (val), classifyEditType (val)
    -- types: a1: table
    local enabled = a1.enabled
    local textBoxRef = a1.textBoxRef
    local customTextBoxRef = a1.customTextBoxRef
    local u7 = React.useRef(nil)
    local u11 = React.useRef(nil)
    local u15 = React.useRef(false)
    local v1 = {enabled}
    local v2 = React.useCallback(
        function(a1, a2)
            -- Line: 57
            -- upvalues: enabled (val), u11 (val), u7 (val), DictationAnalytics (upval)
            -- types: a1: string
            if not enabled then
                return
            end

            u11.current = a1
            u7.current = {mode = a2, outcome = DictationAnalytics.Outcomes.Full, textStt = a1}
        end,
        v1
    )
    local v3 = {enabled}
    local v4 = React.useCallback(
        function(a1) -- Line: 69; upvalues: enabled (val), u7 (val), u15 (val); types: a1: string
            if not enabled then
                return nil
            end

            local current = u7.current
            u7.current = nil

            if current == nil then
                return nil
            end

            u15.current = true
            current.textSent = a1

            return current
        end,
        v3
    )
    local v5 = {enabled, textBoxRef, customTextBoxRef}

    React.useEffect(
        function()
            -- Line: 83
            -- upvalues: enabled (val), customTextBoxRef (val), textBoxRef (val), u11 (val), u15 (val), u7 (val)
            -- upvalues: DictationAnalytics (upval), classifyEditType (upval)
            if not enabled then
                return
            end

            local current = customTextBoxRef.current

            if not current then
                current = textBoxRef.current
            end

            if current == nil then
                return
            end

            local u13 = (current:GetPropertyChangedSignal("Text")):Connect(function()
                -- Line: 91
                -- upvalues: u11 (upval), u15 (upval), current (val), u7 (upval), DictationAnalytics (upval)
                -- upvalues: classifyEditType (upval)
                local current_2 = u11.current

                if current_2 == nil then
                    return
                end

                if u15.current then
                    u15.current = false
                    u11.current = nil

                    return
                end

                local Text = current.Text

                if Text == current_2 then
                    return
                end

                if u7.current then
                    u7.current.outcome = DictationAnalytics.Outcomes.Partial
                end

                local fire = DictationAnalytics.fire
                local TextEdit = DictationAnalytics.Events.TextEdit
                local v1 = {}
                v1[DictationAnalytics.Properties.SttMode] = DictationAnalytics.Modes.Standard
                v1[DictationAnalytics.Properties.EditType] = (classifyEditType(current_2, Text))

                fire(TextEdit, v1)
            end)

            return function() -- Line: 113; upvalues: u13 (val)
                u13:Disconnect()
            end
        end,
        v5
    )

    return {stageTranscription = v2, consumeOnSend = v4}
end