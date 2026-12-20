-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatUIPrimitives.ChatUIPrimitives.Components.ChatInputBar.Autocomplete.useChatAutocompleteEngine
-- Decompile time: 18.18 ms

local ContextActionService = game:GetService("ContextActionService")
local UserInputService = game:GetService("UserInputService")
local ChatUIPrimitives = script:FindFirstAncestor("ChatUIPrimitives")
local Parent = ChatUIPrimitives.Parent
local Cryo = require(Parent.Cryo)
local React = require(Parent.React)
local internalProviders = require(script.Parent.internalProviders)
local FFlagExpChatAutocompleteOptimization = (require(Parent.SharedFlags)).FFlagExpChatAutocompleteOptimization
local FFlagExpChatAutocompleteLazyBuild = require(ChatUIPrimitives.Flags.FFlagExpChatAutocompleteLazyBuild)
local FFlagExpChatMemoizeAutocompleteCallback = require(ChatUIPrimitives.Flags.FFlagExpChatMemoizeAutocompleteCallback)
local FFlagExpChatAutocompleteResyncKeyboardOnPick = require(ChatUIPrimitives.Flags.FFlagExpChatAutocompleteResyncKeyboardOnPick)
local FFlagExpChatLegacyAutocompleteReportFocusAfterPick = require(ChatUIPrimitives.Flags.FFlagExpChatLegacyAutocompleteReportFocusAfterPick)
local u47 = {activated = false, selectedIndex = 0, keyboardIndex = 0, results = {}}

local function spliceInto(a1, a2, a3, a4) -- Line: 51; types: a1: userdata, a2: number, a3: number, a4: string
    local Text = a1.Text
    a1.Text = (string.sub(Text, 1, a2 - 1)) .. a4 .. string.sub(Text, a3 + 1)
    local v1 = a2 + #a4
    a1.CursorPosition = v1

    return v1
end

local function releaseForWrite(a1) -- Line: 60; types: a1: userdata?
    if a1 ~= nil and a1:IsFocused() then
        a1:ReleaseFocus()
        return true
    end

    return false
end

return function(a1, a2, a3)
    -- Line: 70
    -- upvalues: React (val), FFlagExpChatAutocompleteOptimization (val), FFlagExpChatAutocompleteLazyBuild (val)
    -- upvalues: internalProviders (val), u47 (val), FFlagExpChatLegacyAutocompleteReportFocusAfterPick (val)
    -- upvalues: FFlagExpChatAutocompleteResyncKeyboardOnPick (val), FFlagExpChatMemoizeAutocompleteCallback (val)
    -- upvalues: UserInputService (val), ContextActionService (val), Cryo (val)
    -- types: a1: table, a2: table?, a3: function?
    local commands = if not a2 then nil else a2.commands
    local u8 = if not a2 then false else not not a2.emojis
    local v1 = {commands or false, u8}
    local v2 = React.useMemo(
        function()
            -- Line: 82
            -- upvalues: commands (val), u8 (val), FFlagExpChatAutocompleteOptimization (upval)
            -- upvalues: FFlagExpChatAutocompleteLazyBuild (upval), internalProviders (upval)
            if not commands and not u8 then
                return nil
            end

            if FFlagExpChatAutocompleteOptimization then
                return {
                    emoji = if not u8 then
                        nil
                    else
                        if FFlagExpChatAutocompleteLazyBuild then
                            nil
                        else
                            internalProviders.getEmojiStructure(),
                    command = if not commands then nil else internalProviders.buildCommandTrie(commands),
                }
            end

            return internalProviders.buildTrie(commands, u8)
        end,
        v1
    )
    local u23, u24 = React.useState(u47)
    local u28 = React.useRef(0)
    local u32 = React.useRef(false)
    local u36 = React.useRef(u23)
    u36.current = u23
    local u40 = React.useRef(v2)
    u40.current = v2
    local u44 = React.useRef(u8)
    u44.current = u8
    local u47_2 = if FFlagExpChatLegacyAutocompleteReportFocusAfterPick then
        React.useRef(a3)
    else
        if not FFlagExpChatAutocompleteResyncKeyboardOnPick then nil else React.useRef(a3)

    if u47_2 ~= nil then
        u47_2.current = a3
    end

    local function reportRefocus(a1) -- Line: 118; upvalues: u47_2 (val); types: a1: userdata
        local current = if u47_2 == nil then nil else u47_2.current

        if current ~= nil and a1:IsFocused() then
            current()
        end
    end

    local function recaptureAfterWrite(a1, a2, a3)
        -- Line: 126
        -- upvalues: FFlagExpChatLegacyAutocompleteReportFocusAfterPick (upval), u47_2 (val)
        -- types: a1: userdata, a2: boolean, a3: number?
        a1:CaptureFocus()

        if a2 and a3 ~= nil then
            a1.CursorPosition = a3
        end

        if a2 or FFlagExpChatLegacyAutocompleteReportFocusAfterPick then
            local current = if u47_2 == nil then nil else u47_2.current

            if current ~= nil and a1:IsFocused() then
                current()
            end
        end
    end

    local u71 = "ChatAutocompleteSink_" .. tostring(a1)
    local useEffect = React.useEffect
    local v3 = {a1.current, a2}

    useEffect(
        function() -- Line: 142; upvalues: a1 (val), a2 (val), u28 (val)
            local current = a1.current

            if current and a2 then
                local u10 = (current:GetPropertyChangedSignal("CursorPosition")):Connect(function()
                    -- Line: 147
                    -- upvalues: current (val), u28 (upval)
                    local CursorPosition = current.CursorPosition

                    if CursorPosition >= 0 then
                        u28.current = CursorPosition
                    end
                end)
                return function() -- Line: 153; upvalues: u10 (val)
                    u10:Disconnect()
                end
            end
        end,
        v3
    )

    local function spliceResultImpl(a1_2)
        -- Line: 158
        -- upvalues: u36 (val), a1 (val), internalProviders (upval), u24 (val), u47 (upval)
        -- types: a1_2: number
        local current = u36.current
        local v1 = current.results[a1_2]
        local current_2 = a1.current
        local currentMatch = current.currentMatch

        if v1 and current_2 and currentMatch then
            local replaceStart = currentMatch.replaceStart
            local replaceFinish = currentMatch.replaceFinish
            local v2 = internalProviders.formatReplacement(v1)
            local Text = current_2.Text
            current_2.Text = (string.sub(Text, 1, replaceStart - 1))
                .. v2 .. string.sub(Text, replaceFinish + 1)
            local v3 = replaceStart + #v2
            current_2.CursorPosition = v3

            u24(u47)

            return v3
        end

        return nil
    end

    local u101 = if not FFlagExpChatMemoizeAutocompleteCallback then
        spliceResultImpl
    else
        React.useCallback(
            spliceResultImpl,
            {a1}
        )

    local function commitSelectionImpl(a1_2)
        -- Line: 177
        -- upvalues: u32 (val), FFlagExpChatAutocompleteResyncKeyboardOnPick (upval), a1 (val), u101 (val)
        -- upvalues: FFlagExpChatLegacyAutocompleteReportFocusAfterPick (upval), u47_2 (val)
        -- types: a1_2: number
        local u13
        u32.current = true

        if not FFlagExpChatAutocompleteResyncKeyboardOnPick then
            u101(a1_2)

            task.defer(function()
                -- Line: 192
                -- upvalues: u32 (upval), a1 (upval), FFlagExpChatLegacyAutocompleteReportFocusAfterPick (upval)
                -- upvalues: u47_2 (upval)
                u32.current = false
                local current = a1.current

                if current then
                    current:CaptureFocus()

                    if FFlagExpChatLegacyAutocompleteReportFocusAfterPick then
                        local current_2 = if u47_2 == nil then nil else u47_2.current

                        if current_2 ~= nil and current:IsFocused() then
                            current_2()
                        end
                    end
                end
            end)

            return
        end

        local current = a1.current

        if current == nil or not current:IsFocused() then
            u13 = false
        else
            current:ReleaseFocus()

            u13 = true
        end

        local u18 = u101(a1_2)
        task.defer(function()
            -- Line: 182
            -- upvalues: u32 (upval), a1 (upval), u13 (val), u18 (val)
            -- upvalues: FFlagExpChatLegacyAutocompleteReportFocusAfterPick (upval), u47_2 (upval)
            u32.current = false
            local current = a1.current

            if current then
                local v1 = u13
                current:CaptureFocus()

                if v1 and u18 ~= nil then
                    current.CursorPosition = u18
                end

                if v1 or FFlagExpChatLegacyAutocompleteReportFocusAfterPick then
                    local current_2 = if u47_2 == nil then nil else u47_2.current

                    if current_2 ~= nil and current:IsFocused() then
                        current_2()
                    end
                end
            end
        end)
    end

    local v4 = if not FFlagExpChatMemoizeAutocompleteCallback then
        commitSelectionImpl
    else
        React.useCallback(
            commitSelectionImpl,
            {u101, a1}
        )
    local v5 = {a2}

    React.useEffect(
        function()
            -- Line: 211
            -- upvalues: a2 (val), UserInputService (upval), u36 (val), u24 (val), u47 (upval), a1 (val), u28 (val)
            -- upvalues: FFlagExpChatLegacyAutocompleteReportFocusAfterPick (upval), u47_2 (val)
            if not a2 then
                return
            end

            local u6 = UserInputService.InputBegan:Connect(function(a1_2)
                -- Line: 215
                -- upvalues: u36 (upval), u24 (upval), u47 (upval), a1 (upval), u28 (upval)
                -- upvalues: FFlagExpChatLegacyAutocompleteReportFocusAfterPick (upval), u47_2 (upval)
                -- types: a1_2: userdata
                local current_2 = u36.current

                if current_2.activated and #current_2.results ~= 0 then
                    if a1_2.KeyCode == Enum.KeyCode.Up then
                        u24(function(a1) -- Line: 222
                            local v1 = if not (a1.selectedIndex <= 0) then
                                if a1.selectedIndex ~= 1 then
                                    a1.selectedIndex - 1
                                else
                                    #a1.results
                            else
                                1
                            return {
                                activated = a1.activated,
                                results = a1.results,
                                selectedIndex = v1,
                                keyboardIndex = v1,
                                currentMatch = a1.currentMatch,
                            }
                        end)
                        return
                    end

                    if a1_2.KeyCode == Enum.KeyCode.Down then
                        u24(function(a1) -- Line: 240
                            local v1 = a1.selectedIndex + 1

                            if #a1.results < v1 then
                                v1 = 1
                            end

                            return {
                                activated = a1.activated,
                                results = a1.results,
                                selectedIndex = v1,
                                keyboardIndex = v1,
                                currentMatch = a1.currentMatch,
                            }
                        end)
                        return
                    end

                    if a1_2.KeyCode == Enum.KeyCode.Escape then
                        u24(u47)

                        local current = a1.current
                        task.defer(function()
                            -- Line: 256
                            -- upvalues: current (val), u28 (upval)
                            -- upvalues: FFlagExpChatLegacyAutocompleteReportFocusAfterPick (upval), u47_2 (upval)
                            if current then
                                current:CaptureFocus()

                                current.CursorPosition = u28.current

                                if FFlagExpChatLegacyAutocompleteReportFocusAfterPick then
                                    local current_2 = if u47_2 == nil then nil else u47_2.current

                                    if current_2 ~= nil and current:IsFocused() then
                                        current_2()
                                    end
                                end
                            end
                        end)
                    end
                end
            end)

            return function() -- Line: 267; upvalues: u6 (val)
                u6:Disconnect()
            end
        end,
        v5
    )

    local useEffect_3 = React.useEffect
    v5 = {u23.activated, #u23.results}

    useEffect_3(
        function() -- Line: 272; upvalues: u23 (val), ContextActionService (upval), u71 (val)
            if u23.activated and #u23.results ~= 0 then
                local v1 = ContextActionService
                local v2 = u71
                local Up = Enum.KeyCode.Up
                local Down = Enum.KeyCode.Down
                local Escape = Enum.KeyCode.Escape

                v1:BindCoreAction(
                    v2,
                    function() -- Line: 276
                        return Enum.ContextActionResult.Sink
                    end,
                    false,
                    Up,
                    Down,
                    Escape
                )

                return function() -- Line: 279; upvalues: ContextActionService (upval), u71 (upval)
                    ContextActionService:UnbindCoreAction(u71)
                end
            end
        end,
        v5
    )

    local v6 = React.useCallback(
        function(a1_2)
            -- Line: 284
            -- upvalues: u32 (val), u40 (val), a1 (val), u28 (val), u44 (val), internalProviders (upval)
            -- upvalues: FFlagExpChatAutocompleteResyncKeyboardOnPick (upval)
            -- upvalues: FFlagExpChatLegacyAutocompleteReportFocusAfterPick (upval), u47_2 (val), u36 (val), u24 (val)
            -- upvalues: u47 (upval), FFlagExpChatAutocompleteOptimization (upval)
            -- upvalues: FFlagExpChatAutocompleteLazyBuild (upval), Cryo (upval)
            -- types: a1_2: string
            local v1

            if u32.current then
                return
            end

            local current = u40.current

            if not current then
                return
            end

            local current_2 = a1.current
            local CursorPosition = if not current_2 then
                u28.current
            else
                if not (0 <= current_2.CursorPosition) then
                    u28.current
                else
                    current_2.CursorPosition

            if u44.current and current_2 then
                v1 = internalProviders.matchColonCompletion(a1_2, CursorPosition)

                if v1 and FFlagExpChatAutocompleteResyncKeyboardOnPick then
                    local u34
                    u32.current = true

                    if current_2 == nil or not current_2:IsFocused() then
                        u34 = false
                    else
                        current_2:ReleaseFocus()

                        u34 = true
                    end

                    local replaceStart = v1.replaceStart
                    local replaceFinish = v1.replaceFinish
                    local replacement = v1.replacement
                    local Text = current_2.Text
                    current_2.Text = (string.sub(Text, 1, replaceStart - 1))
                        .. replacement .. string.sub(Text, replaceFinish + 1)
                    local u55 = replaceStart + #replacement
                    current_2.CursorPosition = u55

                    task.defer(function()
                        -- Line: 303
                        -- upvalues: u32 (upval), a1 (upval), u34 (val), u55 (val)
                        -- upvalues: FFlagExpChatLegacyAutocompleteReportFocusAfterPick (upval), u47_2 (upval)
                        u32.current = false
                        local current = a1.current

                        if current then
                            local v1 = u34
                            current:CaptureFocus()

                            if v1 and u55 ~= nil then
                                current.CursorPosition = u55
                            end

                            if v1 or FFlagExpChatLegacyAutocompleteReportFocusAfterPick then
                                local current_2 = if u47_2 == nil then nil else u47_2.current

                                if current_2 ~= nil and current:IsFocused() then
                                    current_2()
                                end
                            end
                        end
                    end)

                    if u36.current.activated then
                        u24(u47)
                    end

                    return
                end

                if v1 then
                    u32.current = true
                    local replaceStart_2 = v1.replaceStart
                    local replaceFinish_2 = v1.replaceFinish
                    local replacement_2 = v1.replacement
                    local Text_2 = current_2.Text
                    current_2.Text = (string.sub(Text_2, 1, replaceStart_2 - 1))
                        .. replacement_2 .. string.sub(Text_2, replaceFinish_2 + 1)
                    current_2.CursorPosition = replaceStart_2 + #replacement_2

                    task.defer(function()
                        -- Line: 318
                        -- upvalues: u32 (upval), a1 (upval), FFlagExpChatLegacyAutocompleteReportFocusAfterPick (upval)
                        -- upvalues: u47_2 (upval)
                        u32.current = false
                        local current = a1.current

                        if current then
                            current:CaptureFocus()

                            if FFlagExpChatLegacyAutocompleteReportFocusAfterPick then
                                local current_2 = if u47_2 == nil then nil else u47_2.current

                                if current_2 ~= nil and current:IsFocused() then
                                    current_2()
                                end
                            end
                        end
                    end)

                    if u36.current.activated then
                        u24(u47)
                    end

                    return
                end
            end

            v1 = internalProviders.matchTrigger(a1_2, CursorPosition)

            if not v1 then
                if u36.current.activated then
                    u24(u47)
                end

                return
            end

            if FFlagExpChatAutocompleteOptimization
                and FFlagExpChatAutocompleteLazyBuild
                and u44.current
                and not current.emoji
                and string.sub(v1.query, 1, 1) == ":" then
                current.emoji = internalProviders.getEmojiStructure()
            end

            local v2 = if not FFlagExpChatAutocompleteOptimization then
                internalProviders.search(current, v1.query)
            else
                internalProviders.searchStructures(current, v1.query)

            if #v2 > 20 then
                v2 = Cryo.List.getRange(v2, 1, 20)
            end

            u24({
                selectedIndex = 0,
                keyboardIndex = 0,
                activated = #v2 > 0,
                results = v2,
                currentMatch = v1,
            })
        end,
        {}
    )
    local v7 = {if not FFlagExpChatMemoizeAutocompleteCallback then nil else u101}
    local v8 = React.useCallback(
        function(a1, a2)
            -- Line: 369
            -- upvalues: u36 (val), u32 (val), u101 (val), FFlagExpChatLegacyAutocompleteReportFocusAfterPick (upval)
            -- upvalues: u47_2 (val)
            -- types: a1: userdata, a2: boolean
            if not a2 then
                return false
            end

            local current = u36.current

            if current.activated and #current.results ~= 0 then
                if current.selectedIndex < 1 then
                    return false
                end

                u32.current = true
                u101(current.selectedIndex)

                task.defer(function()
                    -- Line: 382
                    -- upvalues: u32 (upval), a1 (val), FFlagExpChatLegacyAutocompleteReportFocusAfterPick (upval)
                    -- upvalues: u47_2 (upval)
                    u32.current = false

                    if a1 then
                        a1:CaptureFocus()

                        if FFlagExpChatLegacyAutocompleteReportFocusAfterPick then
                            local current = if u47_2 == nil then nil else u47_2.current

                            if current ~= nil and a1:IsFocused() then
                                current()
                            end
                        end
                    end
                end)

                return true
            end

            return false
        end,
        v7
    )
    v5 = React.useCallback(
        function() -- Line: 398; upvalues: u24 (val), u47 (upval)
            u24(u47)
        end,
        {}
    )
    v7 = React.useCallback(
        function(a1) -- Line: 405; upvalues: u24 (val); types: a1: number
            u24(function(a1_2) -- Line: 406; upvalues: a1 (val)
                return {
                    activated = a1_2.activated,
                    results = a1_2.results,
                    selectedIndex = math.clamp(a1, 1, (math.max(1, #a1_2.results))),
                    keyboardIndex = a1_2.keyboardIndex,
                    currentMatch = a1_2.currentMatch,
                }
            end)
        end,
        {}
    )
    local v9 = {}
    local activated = u23.activated and #u23.results > 0
    v9.isOpen = activated
    v9.results = u23.results
    v9.selectedIndex = u23.selectedIndex
    v9.keyboardIndex = u23.keyboardIndex
    v9.renderEntry = internalProviders.renderEntry
    v9.onTextChanged = v6
    v9.setSelectedIndex = v7
    v9.commitSelection = v4
    v9.interceptSend = v8
    v9.dismiss = v5

    return v9
end