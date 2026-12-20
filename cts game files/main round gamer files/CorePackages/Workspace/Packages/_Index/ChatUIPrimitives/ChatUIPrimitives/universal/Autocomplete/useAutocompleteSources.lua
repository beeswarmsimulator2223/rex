-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatUIPrimitives.ChatUIPrimitives.universal.Autocomplete.useAutocompleteSources
-- Decompile time: 26.56 ms

local ChatUIPrimitives = script:FindFirstAncestor("ChatUIPrimitives")
local Parent = ChatUIPrimitives.Parent
local React = require(Parent.React)

require(script.Parent.AutocompleteTypes)

local assertUniqueSourceIds = require(script.Parent.assertUniqueSourceIds)
local textBoxRange = require(script.Parent.textBoxRange)
local useAutocompleteKeyboardNavigation = require(script.Parent.useAutocompleteKeyboardNavigation)
local FFlagExpChatAutocompleteRematchOnCursorMove = require(ChatUIPrimitives.Flags.FFlagExpChatAutocompleteRematchOnCursorMove)
local FFlagExpChatComposerReportFocusAfterPick = require(ChatUIPrimitives.Flags.FFlagExpChatComposerReportFocusAfterPick)
local FFlagExpChatAutocompleteResyncKeyboardOnPick = require(ChatUIPrimitives.Flags.FFlagExpChatAutocompleteResyncKeyboardOnPick)
local u41 = {
    activated = false,
    selectedIndex = 0,
    keyboardIndex = 0,
    sections = {},
    rows = {},
}

local function nextIndex(a1, a2, a3) -- Line: 53; types: a2: number, a3: number
    if a1 == Enum.KeyCode.Up then
        if a2 <= 0 then
            return 1
        end

        if a2 == 1 then
            return a3
        end

        return a2 - 1
    end

    if a1 ~= Enum.KeyCode.Down then
        return nil
    end

    local v1 = a2 + 1

    if a3 < v1 then
        return 1
    end

    return v1
end

local function indexSources(a1) -- Line: 71; upvalues: assertUniqueSourceIds (val)
    local v1 = {}

    if a1 == nil then
        return v1
    end

    assertUniqueSourceIds(a1.sources)

    for i, j in a1.sources do
        v1[j.id] = j
    end

    return v1
end

local function releaseForWrite(a1) -- Line: 84; types: a1: userdata
    if not a1:IsFocused() then
        return false
    end

    a1:ReleaseFocus()

    return true
end

local function capResults(a1, a2) -- Line: 92; types: a1: table, a2: number
    if #a1 <= a2 then
        return a1
    end

    local v1 = {}

    for i = 1, a2 do
        v1[i] = a1[i]
    end

    return v1
end

return function(a1, a2, a3, a4)
    -- Line: 107
    -- upvalues: React (val), u41 (val), textBoxRange (val), FFlagExpChatAutocompleteRematchOnCursorMove (val)
    -- upvalues: FFlagExpChatComposerReportFocusAfterPick (val), FFlagExpChatAutocompleteResyncKeyboardOnPick (val)
    -- upvalues: useAutocompleteKeyboardNavigation (val), assertUniqueSourceIds (val)
    -- types: a1: table, a4: function?
    local v1, u8 = React.useState(u41)
    local u12 = React.useRef(v1)
    u12.current = v1
    local u16 = React.useRef(nil)
    local u20 = React.useRef({})
    local v2 = React.useRef(a2)
    local u28 = React.useRef(0)
    local u32 = React.useRef("")
    local u36 = React.useRef(false)
    local u40 = React.useRef(0)
    local u44 = React.useRef(0)
    local u48 = React.useRef(a4)
    u48.current = a4

    local function reportRefocus(a1) -- Line: 128; upvalues: u48 (val); types: a1: userdata
        local current = u48.current

        if current ~= nil and a1:IsFocused() then
            current()
        end
    end

    local function readCursor() -- Line: 135; upvalues: a1 (val), textBoxRange (upval), u28 (val)
        local current = a1.current

        if current ~= nil then
            local v1 = textBoxRange.readCursor(current)

            if v1 ~= nil then
                return v1
            end
        end

        return u28.current
    end

    local function restoreFocus(a1_2, a2)
        -- Line: 146
        -- upvalues: u36 (val), FFlagExpChatAutocompleteRematchOnCursorMove (upval), u40 (val), a1 (val)
        -- upvalues: textBoxRange (upval), FFlagExpChatComposerReportFocusAfterPick (upval)
        -- upvalues: FFlagExpChatAutocompleteResyncKeyboardOnPick (upval), u48 (val)
        -- types: a1_2: number?, a2: boolean?
        task.defer(function()
            -- Line: 147
            -- upvalues: u36 (upval), FFlagExpChatAutocompleteRematchOnCursorMove (upval), u40 (upval), a1 (upval)
            -- upvalues: a1_2 (val), textBoxRange (upval), FFlagExpChatComposerReportFocusAfterPick (upval)
            -- upvalues: FFlagExpChatAutocompleteResyncKeyboardOnPick (upval), a2 (val), u48 (upval)
            u36.current = false

            if FFlagExpChatAutocompleteRematchOnCursorMove then
                u40.current = 0
            end

            local current = a1.current

            if current == nil then
                return
            end

            current:CaptureFocus()

            if a1_2 ~= nil then
                textBoxRange.placeCursor(current, a1_2)
            end

            if FFlagExpChatComposerReportFocusAfterPick or FFlagExpChatAutocompleteResyncKeyboardOnPick and a2 then
                local current_2 = u48.current

                if current_2 ~= nil and current:IsFocused() then
                    current_2()
                end
            end
        end)
    end

    local function commitRow(a1_2)
        -- Line: 170
        -- upvalues: u12 (val), a1 (val), u36 (val), FFlagExpChatAutocompleteRematchOnCursorMove (upval), u40 (val)
        -- upvalues: textBoxRange (upval), FFlagExpChatComposerReportFocusAfterPick (upval)
        -- upvalues: FFlagExpChatAutocompleteResyncKeyboardOnPick (upval), u48 (val), u20 (val), u28 (val), u8 (val)
        -- upvalues: u41 (upval), u16 (val)
        -- types: a1_2: number
        local current_4 = u12.current
        local v1 = current_4.rows[a1_2]
        local current_5 = a1.current

        if v1 ~= nil and current_5 ~= nil then
            local v2 = current_4.sections[v1.sectionIndex]
            local v3 = u20.current[v1.sourceId]

            if v2 ~= nil and v3 ~= nil then
                local current_2, v4
                local v5 = v3.select(v1.item)

                if v5 == nil then
                    local current
                    local current_6 = a1.current

                    if current_6 == nil then
                        current = u28.current
                    else
                        v4 = textBoxRange.readCursor(current_6)
                        current = if v4 == nil then u28.current else v4
                    end

                    local defer = task.defer
                    local u27 = nil

                    defer(function()
                        -- Line: 147
                        -- upvalues: u36 (upval), FFlagExpChatAutocompleteRematchOnCursorMove (upval), u40 (upval)
                        -- upvalues: a1 (upval), current (val), textBoxRange (upval)
                        -- upvalues: FFlagExpChatComposerReportFocusAfterPick (upval)
                        -- upvalues: FFlagExpChatAutocompleteResyncKeyboardOnPick (upval), u27 (val), u48 (upval)
                        u36.current = false

                        if FFlagExpChatAutocompleteRematchOnCursorMove then
                            u40.current = 0
                        end

                        local current_2 = a1.current

                        if current_2 == nil then
                            return
                        end

                        current_2:CaptureFocus()

                        if current ~= nil then
                            textBoxRange.placeCursor(current_2, current)
                        end

                        if FFlagExpChatComposerReportFocusAfterPick
                            or FFlagExpChatAutocompleteResyncKeyboardOnPick and u27 then
                            local current_3 = u48.current

                            if current_3 ~= nil and current_2:IsFocused() then
                                current_3()
                            end
                        end
                    end)

                    return true
                end

                if v5.kind == "insert" then
                    local u44
                    u36.current = true

                    if not FFlagExpChatAutocompleteResyncKeyboardOnPick then
                        u44 = nil
                    elseif not current_5:IsFocused() then
                        u44 = false
                    else
                        current_5:ReleaseFocus()

                        u44 = true
                    end

                    local v6, u55 = textBoxRange.splice(current_5, v2.replaceStart, v2.replaceFinish, v5.text)

                    if v6 then
                        u8(u41)
                    end

                    task.defer(function()
                        -- Line: 147
                        -- upvalues: u36 (upval), FFlagExpChatAutocompleteRematchOnCursorMove (upval), u40 (upval)
                        -- upvalues: a1 (upval), u55 (val), textBoxRange (upval)
                        -- upvalues: FFlagExpChatComposerReportFocusAfterPick (upval)
                        -- upvalues: FFlagExpChatAutocompleteResyncKeyboardOnPick (upval), u44 (val), u48 (upval)
                        u36.current = false

                        if FFlagExpChatAutocompleteRematchOnCursorMove then
                            u40.current = 0
                        end

                        local current = a1.current

                        if current == nil then
                            return
                        end

                        current:CaptureFocus()

                        if u55 ~= nil then
                            textBoxRange.placeCursor(current, u55)
                        end

                        if FFlagExpChatComposerReportFocusAfterPick
                            or FFlagExpChatAutocompleteResyncKeyboardOnPick and u44 then
                            local current_2 = u48.current

                            if current_2 ~= nil and current:IsFocused() then
                                current_2()
                            end
                        end
                    end)

                    return v6 == true
                end

                if v5.kind ~= "sendDraft" then
                    local current_3
                    local current_9 = a1.current

                    if current_9 == nil then
                        current_3 = u28.current
                    else
                        v4 = textBoxRange.readCursor(current_9)
                        current_3 = if v4 == nil then u28.current else v4
                    end

                    local defer_5 = task.defer
                    local u117 = nil

                    defer_5(function()
                        -- Line: 147
                        -- upvalues: u36 (upval), FFlagExpChatAutocompleteRematchOnCursorMove (upval), u40 (upval)
                        -- upvalues: a1 (upval), current_3 (val), textBoxRange (upval)
                        -- upvalues: FFlagExpChatComposerReportFocusAfterPick (upval)
                        -- upvalues: FFlagExpChatAutocompleteResyncKeyboardOnPick (upval), u117 (val), u48 (upval)
                        u36.current = false

                        if FFlagExpChatAutocompleteRematchOnCursorMove then
                            u40.current = 0
                        end

                        local current = a1.current

                        if current == nil then
                            return
                        end

                        current:CaptureFocus()

                        if current_3 ~= nil then
                            textBoxRange.placeCursor(current, current_3)
                        end

                        if FFlagExpChatComposerReportFocusAfterPick
                            or FFlagExpChatAutocompleteResyncKeyboardOnPick and u117 then
                            local current_2 = u48.current

                            if current_2 ~= nil and current:IsFocused() then
                                current_2()
                            end
                        end
                    end)

                    return true
                end

                local current_7 = u16.current
                local onAction = if current_7 == nil then nil else current_7.onAction

                if onAction ~= nil and onAction(v5) then
                    u36.current = true
                    current_5.Text = ""

                    u8(u41)

                    local defer_3 = task.defer
                    local u87 = 1
                    local u88 = nil

                    defer_3(function()
                        -- Line: 147
                        -- upvalues: u36 (upval), FFlagExpChatAutocompleteRematchOnCursorMove (upval), u40 (upval)
                        -- upvalues: a1 (upval), u87 (val), textBoxRange (upval)
                        -- upvalues: FFlagExpChatComposerReportFocusAfterPick (upval)
                        -- upvalues: FFlagExpChatAutocompleteResyncKeyboardOnPick (upval), u88 (val), u48 (upval)
                        u36.current = false

                        if FFlagExpChatAutocompleteRematchOnCursorMove then
                            u40.current = 0
                        end

                        local current = a1.current

                        if current == nil then
                            return
                        end

                        current:CaptureFocus()

                        if u87 ~= nil then
                            textBoxRange.placeCursor(current, u87)
                        end

                        if FFlagExpChatComposerReportFocusAfterPick
                            or FFlagExpChatAutocompleteResyncKeyboardOnPick and u88 then
                            local current_2 = u48.current

                            if current_2 ~= nil and current:IsFocused() then
                                current_2()
                            end
                        end
                    end)

                    return true
                end

                local current_8 = a1.current

                if current_8 == nil then
                    current_2 = u28.current
                else
                    local v7 = textBoxRange.readCursor(current_8)
                    current_2 = if v7 == nil then u28.current else v7
                end

                local defer_4 = task.defer
                local u102 = nil

                defer_4(function()
                    -- Line: 147
                    -- upvalues: u36 (upval), FFlagExpChatAutocompleteRematchOnCursorMove (upval), u40 (upval)
                    -- upvalues: a1 (upval), current_2 (val), textBoxRange (upval)
                    -- upvalues: FFlagExpChatComposerReportFocusAfterPick (upval)
                    -- upvalues: FFlagExpChatAutocompleteResyncKeyboardOnPick (upval), u102 (val), u48 (upval)
                    u36.current = false

                    if FFlagExpChatAutocompleteRematchOnCursorMove then
                        u40.current = 0
                    end

                    local current = a1.current

                    if current == nil then
                        return
                    end

                    current:CaptureFocus()

                    if current_2 ~= nil then
                        textBoxRange.placeCursor(current, current_2)
                    end

                    if FFlagExpChatComposerReportFocusAfterPick
                        or FFlagExpChatAutocompleteResyncKeyboardOnPick and u102 then
                        local current_3 = u48.current

                        if current_3 ~= nil and current:IsFocused() then
                            current_3()
                        end
                    end
                end)

                return true
            end

            u36.current = true
            local defer_6 = task.defer
            local u125 = nil
            local u126 = nil

            defer_6(function()
                -- Line: 147
                -- upvalues: u36 (upval), FFlagExpChatAutocompleteRematchOnCursorMove (upval), u40 (upval), a1 (upval)
                -- upvalues: u125 (val), textBoxRange (upval), FFlagExpChatComposerReportFocusAfterPick (upval)
                -- upvalues: FFlagExpChatAutocompleteResyncKeyboardOnPick (upval), u126 (val), u48 (upval)
                u36.current = false

                if FFlagExpChatAutocompleteRematchOnCursorMove then
                    u40.current = 0
                end

                local current = a1.current

                if current == nil then
                    return
                end

                current:CaptureFocus()

                if u125 ~= nil then
                    textBoxRange.placeCursor(current, u125)
                end

                if FFlagExpChatComposerReportFocusAfterPick
                    or FFlagExpChatAutocompleteResyncKeyboardOnPick and u126 then
                    local current_2 = u48.current

                    if current_2 ~= nil and current:IsFocused() then
                        current_2()
                    end
                end
            end)

            return false
        end

        u36.current = true
        local defer_7 = task.defer
        local u133 = nil
        local u134 = nil

        defer_7(function()
            -- Line: 147
            -- upvalues: u36 (upval), FFlagExpChatAutocompleteRematchOnCursorMove (upval), u40 (upval), a1 (upval)
            -- upvalues: u133 (val), textBoxRange (upval), FFlagExpChatComposerReportFocusAfterPick (upval)
            -- upvalues: FFlagExpChatAutocompleteResyncKeyboardOnPick (upval), u134 (val), u48 (upval)
            u36.current = false

            if FFlagExpChatAutocompleteRematchOnCursorMove then
                u40.current = 0
            end

            local current = a1.current

            if current == nil then
                return
            end

            current:CaptureFocus()

            if u133 ~= nil then
                textBoxRange.placeCursor(current, u133)
            end

            if FFlagExpChatComposerReportFocusAfterPick or FFlagExpChatAutocompleteResyncKeyboardOnPick and u134 then
                local current_2 = u48.current

                if current_2 ~= nil and current:IsFocused() then
                    current_2()
                end
            end
        end)

        return false
    end

    local u57 = React.useCallback(
        function(a1_2)
            -- Line: 222
            -- upvalues: u36 (val), u16 (val), u12 (val), u8 (val), u41 (upval), a1 (val), textBoxRange (upval)
            -- upvalues: u28 (val), FFlagExpChatAutocompleteResyncKeyboardOnPick (upval)
            -- upvalues: FFlagExpChatAutocompleteRematchOnCursorMove (upval), u40 (val)
            -- upvalues: FFlagExpChatComposerReportFocusAfterPick (upval), u48 (val)
            -- types: a1_2: string
            local current_3, maxResults, v1, v2, v3, v4, v5, v6

            if u36.current then
                return
            end

            local current = u16.current

            if current == nil then
                return
            end

            if utf8.len(a1_2) == nil then
                if u12.current.activated then
                    u8(u41)
                end

                return
            end

            local current_2 = a1.current

            if current_2 == nil then
                current_3 = u28.current
            else
                v5 = textBoxRange.readCursor(current_2)
                current_3 = if v5 == nil then u28.current else v5
            end

            local current_4 = a1.current

            if current_4 ~= nil then
                local current_5, v7
                v6 = nil
                local v8 = nil

                for i, j in current.sources, v6, v8 do
                    if j.matchCompletion ~= nil then
                        v7 = j.matchCompletion(a1_2, current_3)

                        if v7 ~= nil then
                            u36.current = true

                            if not FFlagExpChatAutocompleteResyncKeyboardOnPick then
                                u56 = nil
                            elseif not current_4:IsFocused() then
                                u56 = false
                            else
                                current_4:ReleaseFocus()

                                local u56 = true
                            end

                            v1, u66 = textBoxRange.splice(current_4, v7.replaceStart, v7.replaceFinish, v7.replacement)

                            if v1 then
                                if u12.current.activated then
                                    u8(u41)
                                end

                                task.defer(function()
                                    -- Line: 147
                                    -- upvalues: u36 (upval), FFlagExpChatAutocompleteRematchOnCursorMove (upval)
                                    -- upvalues: u40 (upval), a1 (upval), u66 (val), textBoxRange (upval)
                                    -- upvalues: FFlagExpChatComposerReportFocusAfterPick (upval)
                                    -- upvalues: FFlagExpChatAutocompleteResyncKeyboardOnPick (upval), u56 (val)
                                    -- upvalues: u48 (upval)
                                    u36.current = false

                                    if FFlagExpChatAutocompleteRematchOnCursorMove then
                                        u40.current = 0
                                    end

                                    local current = a1.current

                                    if current == nil then
                                        return
                                    end

                                    current:CaptureFocus()

                                    if u66 ~= nil then
                                        textBoxRange.placeCursor(current, u66)
                                    end

                                    if FFlagExpChatComposerReportFocusAfterPick
                                        or FFlagExpChatAutocompleteResyncKeyboardOnPick and u56 then
                                        local current_2 = u48.current

                                        if current_2 ~= nil and current:IsFocused() then
                                            current_2()
                                        end
                                    end
                                end)

                                return
                            end

                            u36.current = false

                            if u56 then
                                current_4:CaptureFocus()

                                current_5 = u48.current

                                if current_5 ~= nil and current_4:IsFocused() then
                                    current_5()
                                end
                            end
                        end
                    end
                end
            end

            v5 = {}
            v6 = {}
            local v9 = nil
            local v10 = nil

            for k, n in current.sources, v9, v10 do
                v1 = n.matchTrigger(a1_2, current_3)

                if v1 ~= nil then
                    maxResults = if n.maxResults == nil then 20 else n.maxResults
                    v3 = n.search(v1.query)

                    if not (#v3 <= maxResults) then
                        v4 = {}

                        for m = 1, maxResults do
                            v4[m] = v3[m]
                        end

                        v2 = v4
                    else
                        v2 = v3
                    end

                    if #v2 > 0 then
                        table.insert(
                            v5,
                            {
                                sourceId = n.id,
                                results = v2,
                                replaceStart = v1.replaceStart,
                                replaceFinish = v1.replaceFinish,
                            }
                        )

                        v3 = #v5

                        for i5, i6 in v2 do
                            table.insert(
                                v6,
                                {
                                    sourceId = n.id,
                                    item = i6,
                                    sectionIndex = v3,
                                    rowIndex = i5,
                                }
                            )
                        end
                    end
                end
            end

            if #v6 > 0 then
                u8({
                    activated = true,
                    selectedIndex = 0,
                    keyboardIndex = 0,
                    sections = v5,
                    rows = v6,
                })
                return
            end

            if u12.current.activated then
                u8(u41)
            end
        end,
        {}
    )
    local useEffect = React.useEffect
    local v3 = {a1.current, a2}

    useEffect(
        function()
            -- Line: 315
            -- upvalues: a1 (val), a2 (val), textBoxRange (upval), u28 (val)
            -- upvalues: FFlagExpChatAutocompleteRematchOnCursorMove (upval), u40 (val), u32 (val), u44 (val), u57 (val)
            local current = a1.current

            if current ~= nil and a2 ~= nil then
                local u10 = (current:GetPropertyChangedSignal("CursorPosition")):Connect(function()
                    -- Line: 320
                    -- upvalues: textBoxRange (upval), current (val), u28 (upval)
                    -- upvalues: FFlagExpChatAutocompleteRematchOnCursorMove (upval), u40 (upval), u32 (upval)
                    -- upvalues: u44 (upval), u57 (upval)
                    local v1 = textBoxRange.readCursor(current)

                    if v1 ~= nil then
                        u28.current = v1

                        if FFlagExpChatAutocompleteRematchOnCursorMove and os.clock() <= u40.current then
                            u40.current = 0

                            if current:IsFocused()
                                and current.Text == u32.current
                                and v1 ~= u44.current then
                                u57(current.Text)
                            end
                        end
                    end
                end)
                return function() -- Line: 339; upvalues: u10 (val)
                    u10:Disconnect()
                end
            end
        end,
        v3
    )

    local v4 = React.useCallback(
        function(a1_2)
            -- Line: 344
            -- upvalues: u12 (val), u8 (val), u41 (upval), FFlagExpChatAutocompleteRematchOnCursorMove (upval)
            -- upvalues: u40 (val), a1 (val), u28 (val), textBoxRange (upval)
            -- upvalues: FFlagExpChatComposerReportFocusAfterPick (upval), u48 (val)
            local current_3 = u12.current

            if current_3.activated and #current_3.rows ~= 0 then
                local v1

                if a1_2 == Enum.KeyCode.Escape then
                    u8(u41)

                    if FFlagExpChatAutocompleteRematchOnCursorMove then
                        u40.current = 0
                    end

                    local current = a1.current
                    local current_2 = u28.current

                    task.defer(function()
                        -- Line: 357
                        -- upvalues: current (val), textBoxRange (upval), current_2 (val)
                        -- upvalues: FFlagExpChatComposerReportFocusAfterPick (upval), u48 (upval)
                        if current then
                            current:CaptureFocus()
                            textBoxRange.placeCursor(current, current_2)

                            if FFlagExpChatComposerReportFocusAfterPick then
                                local current_3 = u48.current

                                if current_3 ~= nil and current:IsFocused() then
                                    current_3()
                                end
                            end
                        end
                    end)

                    return
                end

                local selectedIndex = current_3.selectedIndex
                local v2 = #current_3.rows

                if a1_2 == Enum.KeyCode.Up then
                    v1 = if not (selectedIndex <= 0) then
                        if selectedIndex ~= 1 then selectedIndex - 1 else v2
                    else
                        1
                elseif a1_2 ~= Enum.KeyCode.Down then
                    v1 = nil
                else
                    local v3 = selectedIndex + 1
                    v1 = if not (v2 < v3) then v3 else 1
                end

                if v1 == nil then
                    return
                end

                u8(function(a1) -- Line: 373; upvalues: a1_2 (val); types: a1: table
                    local v1
                    local selectedIndex = a1.selectedIndex
                    local v2 = #a1.rows

                    if a1_2 == Enum.KeyCode.Up then
                        v1 = if not (selectedIndex <= 0) then
                            if selectedIndex ~= 1 then selectedIndex - 1 else v2
                        else
                            1
                    elseif a1_2 ~= Enum.KeyCode.Down then
                        v1 = nil
                    else
                        local v3 = selectedIndex + 1
                        v1 = if not (v2 < v3) then v3 else 1
                    end

                    if v1 == nil then
                        return a1
                    end

                    return {
                        activated = a1.activated,
                        sections = a1.sections,
                        rows = a1.rows,
                        selectedIndex = v1,
                        keyboardIndex = v1,
                    }
                end)
            end
        end,
        {}
    )
    useAutocompleteKeyboardNavigation(v1.activated and #v1.rows > 0, if a2 == nil then nil else v4, a3)

    local v5 = {a2, u57}
    React.useEffect(
        function() -- Line: 394; upvalues: u16 (val), u57 (val), u32 (val), a1 (val), u8 (val), u41 (upval)
            local current = u16.current

            if current == nil then
                return
            end

            local u2 = false
            local u3 = {}

            for i, j in current.sources do
                if j.subscribe ~= nil then
                    table.insert(
                        u3,
                        (j.subscribe(function() -- Line: 403; upvalues: u2 (ref), u57 (upval), u32 (upval)
                            if u2 then
                                return
                            end

                            u57(u32.current)
                        end))
                    )
                end
            end

            local current_2 = a1.current
            local Text = if current_2 == nil then u32.current else current_2.Text
            u32.current = Text

            u57(Text)

            return function() -- Line: 416; upvalues: u2 (ref), u3 (val), u8 (upval), u41 (upval)
                u2 = true

                for i, j in u3 do
                    j()
                end

                u8(u41)
            end
        end,
        v5
    )

    v5 = {u57}
    local v6 = React.useCallback(
        function(a1_2)
            -- Line: 425
            -- upvalues: u32 (val), FFlagExpChatAutocompleteRematchOnCursorMove (upval), u36 (val), u40 (val), u44 (val)
            -- upvalues: a1 (val), textBoxRange (upval), u28 (val), u57 (val)
            -- types: a1_2: string
            u32.current = a1_2

            if FFlagExpChatAutocompleteRematchOnCursorMove and not u36.current then
                local current_2
                u40.current = os.clock() + 0.5
                local current = a1.current

                if current == nil then
                    current_2 = u28.current
                else
                    local v1 = textBoxRange.readCursor(current)
                    current_2 = if v1 == nil then u28.current else v1
                end

                u44.current = current_2
            end

            u57(a1_2)
        end,
        v5
    )
    v3 = React.useCallback(
        function(a1) -- Line: 434; upvalues: commitRow (val); types: a1: number
            commitRow(a1)
        end,
        {}
    )
    v5 = React.useCallback(
        function(a1, a2) -- Line: 438; upvalues: u12 (val), commitRow (val); types: a1: userdata, a2: boolean
            if not a2 then
                return false
            end

            local current = u12.current

            if current.activated and #current.rows ~= 0 and not (current.selectedIndex < 1) then
                return (commitRow(current.selectedIndex))
            end

            return false
        end,
        {}
    )
    local v7 = React.useCallback(
        function() -- Line: 449; upvalues: u8 (val), u41 (upval)
            u8(u41)
        end,
        {}
    )
    local v8 = React.useCallback(
        function(a1) -- Line: 453; upvalues: u8 (val); types: a1: number
            u8(function(a1_2) -- Line: 454; upvalues: a1 (val); types: a1_2: table
                return {
                    activated = a1_2.activated,
                    sections = a1_2.sections,
                    rows = a1_2.rows,
                    selectedIndex = math.clamp(a1, 1, (math.max(1, #a1_2.rows))),
                    keyboardIndex = a1_2.keyboardIndex,
                }
            end)
        end,
        {}
    )
    local v9 = React.useCallback(
        function(a1, a2) -- Line: 465; upvalues: u20 (val); types: a1: table, a2: boolean
            local v1 = u20.current[a1.sourceId]

            if v1 == nil then
                return nil
            end

            return v1.renderEntry(a1.item, a2)
        end,
        {}
    )
    local v10 = {}

    if a2 ~= nil then
        assertUniqueSourceIds(a2.sources)

        for i, j in a2.sources do
            v10[j.id] = j
        end
    end

    if v2.current ~= a2 then
        v2.current = a2

        if v1.activated then
            u8(u41)
        end
    end

    u16.current = a2
    u20.current = v10
    local v11 = {}
    local activated_2 = v1.activated and #v1.rows > 0
    v11.isOpen = activated_2
    v11.results = v1.rows
    v11.selectedIndex = v1.selectedIndex
    v11.keyboardIndex = v1.keyboardIndex
    v11.renderEntry = v9
    v11.onTextChanged = v6
    v11.setSelectedIndex = v8
    v11.commitSelection = v3
    v11.interceptSend = v5
    v11.dismiss = v7

    return v11
end