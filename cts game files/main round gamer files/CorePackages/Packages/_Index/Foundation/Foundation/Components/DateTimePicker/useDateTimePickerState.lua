-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.DateTimePicker.useDateTimePickerState
-- Decompile time: 16.11 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)
local DateTimeCalendarViewUtilities = require(script.Parent.Utilities.DateTimeCalendarViewUtilities)
local DateTimeEqualityUtilities = require(script.Parent.Utilities.DateTimeEqualityUtilities)
local DateTimeParsingUtilities = require(script.Parent.Utilities.DateTimeParsingUtilities)

require(script.Parent.DateTimePickerProps)

local DateTimeRangeSelectionUtilities = require(script.Parent.Utilities.DateTimeRangeSelectionUtilities)
local DateTimeUtilities = require(script.Parent.DateTimeUtilities)
local DateTimePickerVariant = require(Foundation.Enums.DateTimePickerVariant)

require(Foundation.Components.Types)

local GuiService = (require(Foundation.Utility.Wrappers.Services)).GuiService

return function(a1)
    -- Line: 65
    -- upvalues: DateTimePickerVariant (val), React (val), DateTimeRangeSelectionUtilities (val)
    -- upvalues: DateTimeParsingUtilities (val), GuiService (val), DateTimeCalendarViewUtilities (val)
    -- upvalues: DateTimeUtilities (val), DateTimeEqualityUtilities (val)
    local variant = a1.variant

    if not variant then
        variant = DateTimePickerVariant.Single
    end

    local u11 = true

    if variant ~= DateTimePickerVariant.Dual then
        u11 = variant == DateTimePickerVariant.DualWithPresets
    end

    local u16 = variant == DateTimePickerVariant.DualWithPresets
    local u21 = variant == DateTimePickerVariant.SingleWithTime
    local v1, u26 = React.useState(false)
    local v2 = React.useRef(nil)
    local useMemo = React.useMemo
    local v3 = {a1.defaultDates, u11}
    local u44 = useMemo(
        function() -- Line: 76; upvalues: a1 (val), DateTimeRangeSelectionUtilities (upval), u11 (val)
            local defaultDates = a1.defaultDates

            if defaultDates == nil then
                return nil
            end

            return DateTimeRangeSelectionUtilities.normalizeDates({acceptsDateRange = u11, dates = defaultDates})
        end,
        v3
    )
    local v4, u56 = React.useState(
        if not u44 then
            ""
        else
            DateTimeParsingUtilities.formatInputText({dates = u44, variant = variant})
    )
    local u60 = React.useRef(v4)
    u60.current = v4
    local v5, u66 = React.useState(function() -- Line: 97; upvalues: u44 (val)
        return u44
    end)
    local u70 = React.useRef(v5)
    u70.current = v5
    local v6, u75 = React.useState(nil)
    local u79, u80 = React.useState(function() -- Line: 106; upvalues: u44 (val)
        return u44
    end)
    local u86 = React.useCallback(
        function() -- Line: 110; upvalues: u26 (val)
            u26(false)
        end,
        {}
    )
    local u91 = React.useCallback(
        function() -- Line: 114; upvalues: u26 (val)
            u26(true)
        end,
        {}
    )
    local useCallback_3 = React.useCallback
    local v7 = {u91, GuiService.ViewportDisplaySize}
    local v8 = useCallback_3(
        function() -- Line: 118; upvalues: GuiService (upval), u91 (val)
            if GuiService.ViewportDisplaySize ~= Enum.DisplaySize.Small then
                u91()
            end
        end,
        v7
    )
    local u104 = React.useCallback(
        function(a1, a2)
            -- Line: 125
            -- upvalues: u66 (val), u70 (val), u80 (val), u75 (val)
            -- types: a1: table?, a2: table?
            u66(a1)

            u70.current = a1

            if a2 and a2.asApplied then
                u80(a1)
            end

            if a2 and a2.anchor then
                u75(a2.anchor)
            end
        end,
        {}
    )

    local function resolvedViewAnchor(a1_2)
        -- Line: 137
        -- upvalues: DateTimeCalendarViewUtilities (upval), a1 (val)
        -- types: a1_2: table?
        return DateTime.fromUnixTimestamp((DateTimeCalendarViewUtilities.resolveAnchorDate(a1_2, a1.referenceDate)).UnixTimestamp)
    end

    local u110 = React.useRef(nil)
    local useCallback_5 = React.useCallback
    local v9 = {a1.onChanged, u11, u21, a1.referenceDate, a1.selectableDateRange, u104}
    local v10 = useCallback_5(
        function(a1_2)
            -- Line: 145
            -- upvalues: u56 (val), u110 (val), u104 (val), DateTimeCalendarViewUtilities (upval), a1 (val), u11 (val)
            -- upvalues: DateTimeParsingUtilities (upval), DateTimeUtilities (upval)
            -- types: a1_2: string
            local v1
            u56(a1_2)

            if u110.current ~= nil then
                local current = u110.current
                u110.current = nil

                if a1_2 == current then
                    return
                end
            end

            local function clearDraftToReference()
                -- Line: 157
                -- upvalues: u104 (upval), DateTimeCalendarViewUtilities (upval), a1 (upval)
                local v1 = u104
                local v2 = {asApplied = true}
                local v3 = DateTimeCalendarViewUtilities.resolveAnchorDate(nil, a1.referenceDate)
                v2.anchor = DateTime.fromUnixTimestamp(v3.UnixTimestamp)

                v1(
                    {},
                    v2
                )
            end

            if a1_2:match("^%s*$") then
                clearDraftToReference()
                a1.onChanged(nil)

                return
            end

            if u11 then
                local v2
                v1, v2 = DateTimeParsingUtilities.parseDualInputEndpoints(a1_2)

                a1.onChanged(v1, v2)

                local v3 = DateTimeParsingUtilities.parseInputToDraftDates(a1_2, a1.selectableDateRange)

                if v3 then
                    u104(
                        v3,
                        {asApplied = true, anchor = v3[1]}
                    )
                    return
                end

                clearDraftToReference()

                return
            end

            v1 = DateTimeParsingUtilities.parseDateTimeFromText(DateTimeParsingUtilities.trimInputText(a1_2))

            if not v1 then
                clearDraftToReference()
                a1.onChanged(v1)

                return
            end

            if a1.selectableDateRange ~= nil
                and not DateTimeUtilities.isDateWithinRange(v1, a1.selectableDateRange) then
                clearDraftToReference()
                a1.onChanged(v1)

                return
            end

            u104(
                {v1},
                {asApplied = true, anchor = v1}
            )

            a1.onChanged(v1)
        end,
        v9
    )
    local useCallback_6 = React.useCallback
    local v11 = {u11, a1.onChanged, a1.selectableDateRange, variant}
    local v12 = useCallback_6(
        function(a1_2)
            -- Line: 206
            -- upvalues: u11 (val), u60 (val), DateTimeParsingUtilities (upval), a1 (val), variant (val), u70 (val)
            -- upvalues: DateTimeEqualityUtilities (upval), u110 (val), u56 (val)
            -- types: a1_2: userdata?
            if not u11 then
                return
            end

            local current = u60.current
            local v1 = DateTimeParsingUtilities.parseInputToDraftDates(current, a1.selectableDateRange)

            if not v1 then
                return
            end

            local v2 = DateTimeParsingUtilities.formatInputText({dates = v1, variant = variant})

            if v2 == current then
                return
            end

            local current_2 = u70.current

            if current_2
                and current_2[1]
                and current_2[2]
                and DateTimeEqualityUtilities.isSameDay(current_2[1], v1[1])
                and DateTimeEqualityUtilities.isSameDay(current_2[2], v1[2]) then
                u110.current = v2
                u56(v2)
                a1.onChanged(v1[1], v1[2])
            end
        end,
        v11
    )
    local v13 = {u104}
    v9 = React.useCallback(
        function(a1)
            -- Line: 245
            -- upvalues: DateTimeRangeSelectionUtilities (upval), u70 (val), u104 (val)
            -- types: a1: userdata
            u104((DateTimeRangeSelectionUtilities.selectRangeEndpoint(u70.current, a1)))
        end,
        v13
    )
    local useCallback_8 = React.useCallback
    local v14 = {a1.selectableDateRange, u104}
    v11 = useCallback_8(
        function(a1_2) -- Line: 250; upvalues: a1 (val), DateTimeEqualityUtilities (upval), u104 (val)
            if a1.selectableDateRange
                and not DateTimeEqualityUtilities.isRangeWithinSelectableRange(a1_2, a1.selectableDateRange) then
                return
            end

            u104(
                {a1_2.startDate, a1_2.endDate},
                {anchor = a1_2.startDate}
            )
        end,
        v14
    )
    local v15 = {u104}
    v13 = React.useCallback(
        function(a1) -- Line: 261; upvalues: u70 (val), u104 (val); types: a1: table
            local current = u70.current
            local v1 = if not current then nil else current[1]
            local v2 = if not current then nil else current[2]
            local v3 = a1[1]
            local v4 = a1[2]

            if current
                and v3
                and v1
                and v1.UnixTimestamp == v3.UnixTimestamp
                and not v2 == not v4 then
                if v2 and v4 and v2.UnixTimestamp ~= v4.UnixTimestamp then
                    u104(a1)
                    return
                end

                return
            end

            u104(a1)
        end,
        v15
    )
    local useCallback_10 = React.useCallback
    local v16 = {u79, a1.referenceDate, u104}
    local u161 = useCallback_10(
        function() -- Line: 284; upvalues: u104 (val), u79 (val), DateTimeCalendarViewUtilities (upval), a1 (val)
            local v1 = {}
            local v2 = DateTimeCalendarViewUtilities.resolveAnchorDate(u79, a1.referenceDate)
            v1.anchor = DateTime.fromUnixTimestamp(v2.UnixTimestamp)

            u104(u79, v1)
        end,
        v16
    )
    local v17 = {u161, u86}
    v15 = React.useCallback(
        function() -- Line: 290; upvalues: u161 (val), u86 (val)
            u161()
            u86()
        end,
        v17
    )
    local v18 = {u161}
    v16 = React.useCallback(
        function() -- Line: 295; upvalues: u161 (val)
            u161()
        end,
        v18
    )
    local useCallback_13 = React.useCallback
    local v19 = {a1.onChanged, u11, u21, u104}
    local u183 = useCallback_13(
        function(a1_2)
            -- Line: 299
            -- upvalues: u104 (val), u11 (val), DateTimeUtilities (upval), u110 (val), u56 (val), a1 (val), u21 (val)
            -- types: a1_2: table
            local v1
            local v2 = a1_2[1]

            if not v2 then
                return
            end

            u104(
                a1_2,
                {anchor = v2}
            )

            if not u11 then
                v1 = DateTimeUtilities.formatLocalTime(v2, u21)
                u110.current = v1

                u56(v1)
                a1.onChanged(v2)

                return
            end

            local v3 = a1_2[2]
            v1 = (DateTimeUtilities.formatLocalTime(v2))
                .. " - " .. (if not v3 then "" else DateTimeUtilities.formatLocalTime(v3))
            u110.current = v1

            u56(v1)
            a1.onChanged(v2, v3)
        end,
        v19
    )
    local v20 = {u86, u183, u16}
    v18 = React.useCallback(
        function() -- Line: 323; upvalues: u70 (val), u16 (val), u86 (val), u80 (val), u183 (val)
            local current = u70.current

            if current then
                if u16 then
                    if current[1] and current[2] then
                        u80(current)
                        u183(current)
                        u86()

                        return
                    end

                    u86()

                    return
                end

                u80(current)
                u183(current)
            end

            u86()
        end,
        v20
    )
    v19 = false

    if v5 then
        v20 = v5[1]
        local v21 = v5[2]

        if u16 or u11 then
            local v22 = true

            if v20 ~= nil then
                v22 = true

                if v21 ~= nil then
                    v22 = v21.UnixTimestamp < v20.UnixTimestamp
                end
            end

            v19 = v22
        elseif variant == DateTimePickerVariant.Single or u21 then
            v19 = v20 == nil
        end
    elseif u16 then
        v19 = true
    end

    return {
        closeDateTimePicker = u86,
        isOpen = v1,
        onFocusGained = v8,
        onFocusLost = v12,
        showDateTimePicker = u91,
        textInputRef = v2,
        selectedDates = v5,
        inputText = v4,
        updateInputText = v10,
        viewAnchorDate = v6,
        onDayActivated = v9,
        onPresetSelected = v11,
        onSelectedDatesChanged = v13,
        onApply = v18,
        onCancel = v15,
        onReset = v16,
        isApplyButtonDisabled = v19,
        isResetButtonDisabled = if u16 then
            DateTimeEqualityUtilities.areDatesEqual(v5, u79)
        else
            if not u21 then true else DateTimeEqualityUtilities.areDatesEqual(v5, u79),
    }
end