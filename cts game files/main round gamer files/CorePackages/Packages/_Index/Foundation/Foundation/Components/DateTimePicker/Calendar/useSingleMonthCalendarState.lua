-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.DateTimePicker.Calendar.useSingleMonthCalendarState
-- Decompile time: 7.79 ms

local Parent = (script:FindFirstAncestor("Foundation")).Parent
local React = require(Parent.React)
local DateTimeCalendarDayAppearanceUtilities = require(script.Parent.Parent.Utilities.DateTimeCalendarDayAppearanceUtilities)
local DateTimeCalendarViewUtilities = require(script.Parent.Parent.Utilities.DateTimeCalendarViewUtilities)
local DateTimeParsingUtilities = require(script.Parent.Parent.Utilities.DateTimeParsingUtilities)
local DateTimeRangeSelectionUtilities = require(script.Parent.Parent.Utilities.DateTimeRangeSelectionUtilities)
local DateTimeUtilities = require(script.Parent.Parent.DateTimeUtilities)

return function(a1)
    -- Line: 50
    -- upvalues: React (val), DateTimeRangeSelectionUtilities (val), DateTimeUtilities (val)
    -- upvalues: DateTimeCalendarViewUtilities (val), DateTimeCalendarDayAppearanceUtilities (val)
    -- upvalues: DateTimeParsingUtilities (val)
    -- types: a1: table
    local u3 = a1.isDateRange == true
    local useMemo = React.useMemo
    local v1 = {a1.selectedDates, u3}
    local u12 = useMemo(
        function() -- Line: 57; upvalues: a1 (val), DateTimeRangeSelectionUtilities (upval), u3 (val)
            if a1.selectedDates then
                return DateTimeRangeSelectionUtilities.normalizeDates({acceptsDateRange = u3, dates = a1.selectedDates})
            end

            return {}
        end,
        v1
    )
    local u16, u17 = React.useState(u12)
    local v2 = {u12}

    React.useEffect(
        function() -- Line: 75; upvalues: u17 (val), u12 (val)
            u17(u12)
        end,
        v2
    )

    local useEffect_2 = React.useEffect
    v2 = {a1.selectedDates, u12, a1.onSelectedDateChanged}

    useEffect_2(
        function() -- Line: 79; upvalues: a1 (val), u12 (val)
            if a1.selectedDates then
                return
            end

            a1.onSelectedDateChanged(u12)
        end,
        v2
    )

    v2 = {u16}
    local v3 = React.useMemo(
        function() -- Line: 86; upvalues: u16 (val), DateTimeUtilities (upval)
            local v1 = {}

            for i, j in u16 do
                table.insert(v1, (DateTimeUtilities.toLocalTime(j)))
            end

            return v1
        end,
        v2
    )
    local u48, u49 = React.useState(DateTimeCalendarViewUtilities.toViewDate(DateTimeCalendarViewUtilities.resolveAnchorDate(a1.selectedDates, a1.referenceDate)))
    local useEffect_3 = React.useEffect
    local v4 = {a1.viewAnchorDate}

    useEffect_3(
        function() -- Line: 101; upvalues: a1 (val), u49 (val), DateTimeCalendarViewUtilities (upval)
            if not a1.viewAnchorDate then
                return
            end

            u49(DateTimeCalendarViewUtilities.toViewDate(a1.viewAnchorDate))
        end,
        v4
    )

    v4 = {u48}
    local v5 = React.useCallback(
        function() -- Line: 108; upvalues: DateTimeUtilities (upval), u48 (val), u49 (val)
            local v1, v2 = DateTimeUtilities.getNextMonthInfo(u48.month, u48.year)
            u49({month = v1, year = v2})
        end,
        v4
    )
    local v6 = {u48}
    local v7 = React.useCallback(
        function() -- Line: 113; upvalues: DateTimeUtilities (upval), u48 (val), u49 (val)
            local v1, v2 = DateTimeUtilities.getPrevMonthInfo(u48.month, u48.year)
            u49({month = v1, year = v2})
        end,
        v6
    )
    v4 = React.useCallback(
        function(a1) -- Line: 118; upvalues: u49 (val)
            u49(a1)
        end,
        {}
    )
    local u76, u77 = React.useState(function() -- Line: 123
        return nil
    end)
    local v8 = {u3, u16, u76}
    local v9 = React.useMemo(
        function()
            -- Line: 127
            -- upvalues: u3 (val), u16 (val), DateTimeCalendarDayAppearanceUtilities (upval), u76 (val)
            if not u3 then
                return u16
            end

            return DateTimeCalendarDayAppearanceUtilities.resolveHighlightDates(u16, u76)
        end,
        v8
    )
    local v10 = {u3}
    local v11 = React.useCallback(
        function(a1) -- Line: 134; upvalues: u3 (val), u77 (val); types: a1: userdata
            if not u3 then
                return
            end

            u77(a1)
        end,
        v10
    )
    v8 = React.useCallback(
        function() -- Line: 141; upvalues: u77 (val)
            u77(nil)
        end,
        {}
    )
    local v12 = {u3, u16}

    React.useEffect(
        function() -- Line: 145; upvalues: u3 (val), u16 (val), u77 (val)
            if not u3 then
                return
            end

            if not u16[1] or u16[2] then
                u77(nil)
            end
        end,
        v12
    )

    local useCallback_6 = React.useCallback
    v12 = {u3, a1.showTimeList, a1.onSelectedDateChanged, u16}
    v10 = useCallback_6(
        function(a1_2, a2, a3)
            -- Line: 156
            -- upvalues: u16 (val), DateTimeUtilities (upval), a1 (val), DateTimeCalendarViewUtilities (upval)
            -- upvalues: u49 (val), u77 (val), u3 (val), DateTimeRangeSelectionUtilities (upval), u17 (val)
            -- types: a1_2: number, a2: number, a3: number
            local v1
            local Hour = 0
            local Minute = 0
            local v2 = u16[1]

            if v2 then
                v1 = DateTimeUtilities.toLocalTime(v2)
                Hour = v1.Hour
                Minute = v1.Minute
            end

            v1 = DateTime.fromLocalTime(a3, a2, a1_2, Hour, Minute)

            if a1.showTimeList then
                v1 = DateTimeCalendarViewUtilities.roundUpToNearestHalfHour(v1)
            end

            u49({month = a2, year = a3})
            u77(nil)

            local v3 = if not u3 then
                {v1}
            else
                DateTimeRangeSelectionUtilities.selectRangeEndpoint(u16, v1)
            u17(v3)
            a1.onSelectedDateChanged(v3)
        end,
        v12
    )
    local useCallback_7 = React.useCallback
    local v13 = {a1.onSelectedDateChanged}

    return {
        currViewDate = u48,
        handleDateActivated = v10,
        highlightDates = v9,
        isDateRange = u3,
        localSelectedDateTimes = v3,
        navigateToNextMonth = v5,
        navigateToPreviousMonth = v7,
        onHoverEnter = v11,
        onHoverLeave = v8,
        onTimeListItemChanged = useCallback_7(
            function(a1_2)
                -- Line: 186
                -- upvalues: DateTimeParsingUtilities (upval), u17 (val), a1 (val)
                -- types: a1_2: number
                local v1 = DateTimeParsingUtilities.adjustForDaylightSaving(DateTime.fromUnixTimestamp(a1_2))
                u17({v1})
                a1.onSelectedDateChanged({v1})
            end,
            v13
        ),
        onViewDateChanged = v4,
        selectedDateTimes = u16,
    }
end