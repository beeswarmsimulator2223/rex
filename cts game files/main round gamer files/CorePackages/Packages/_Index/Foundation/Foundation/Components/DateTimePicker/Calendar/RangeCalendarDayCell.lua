-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.DateTimePicker.Calendar.RangeCalendarDayCell
-- Decompile time: 4.79 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)
local CalendarGridDayLabel = require(script.Parent.CalendarGridDayLabel)
local DateTimeCalendarDayAppearanceUtilities = require(script.Parent.Parent.Utilities.DateTimeCalendarDayAppearanceUtilities)
local DateTimeUtilities = require(script.Parent.Parent.DateTimeUtilities)
local View = require(Foundation.Components.View)
local useTokens = require(Foundation.Providers.Style.useTokens)

return function(a1)
    -- Line: 30
    -- upvalues: useTokens (val), DateTimeUtilities (val), DateTimeCalendarDayAppearanceUtilities (val), React (val)
    -- upvalues: View (val), CalendarGridDayLabel (val)
    -- types: a1: table
    local v1 = useTokens()
    local u7 = DateTime.fromLocalTime(a1.year, a1.month, a1.day)
    local selectedDates = a1.selectedDates or {}
    local v2 = {}

    for i, j in selectedDates do
        table.insert(v2, (DateTimeUtilities.toLocalTime(j)))
    end

    local v3 = DateTimeCalendarDayAppearanceUtilities.resolveHighlightDates(selectedDates, a1.hoveredDate)
    local v4 = DateTimeCalendarDayAppearanceUtilities.isDaySelectable(u7, a1.selectableDateRange)
    local v5 = DateTimeCalendarDayAppearanceUtilities.isDaySelected(u7, v2, true)
    local v6 = DateTimeCalendarDayAppearanceUtilities.isDayHighlighted(u7, v3, true)
    local v7, v8, v9 = DateTimeCalendarDayAppearanceUtilities.getRangeBand(u7, v3, true, v5)
    local useMemo = React.useMemo
    local v10 = {a1.onHoverEnter, u7}
    local v11 = useMemo(
        function() -- Line: 48; upvalues: a1 (val), u7 (val)
            if a1.onHoverEnter == nil then
                return nil
            end

            return function() -- Line: 52; upvalues: a1 (upval), u7 (upval)
                a1.onHoverEnter(u7)
            end
        end,
        v10
    )
    v10 = false

    if v9 ~= nil then
        v10 = v9 ~= ""
    end

    return React.createElement(
        View,
        {
            LayoutOrder = a1.LayoutOrder,
            Size = UDim2.fromOffset(a1.cellSize, a1.cellSize),
        },
        {
            RangeFill = if not v6 or v5 then
                nil
            else
                React.createElement(
                    View,
                    {
                        ZIndex = 0,
                        backgroundStyle = v1.Color.ActionStandard.Background,
                        tag = {["size-full"] = true, [v9] = v10},
                    }
                ),
            Day = React.createElement(
                CalendarGridDayLabel,
                {
                    highlight = false,
                    LayoutOrder = 1,
                    bandPosition = if not v5 then nil else v7,
                    bandRadiusTag = if not v5 then nil else v9,
                    bandSize = if not v5 then nil else v8,
                    emphasizeText = v4 and not v5,
                    isSelectable = v4,
                    isSelected = v5,
                    label = tostring(a1.day),
                    onActivated = function() -- Line: 86; upvalues: a1 (val), u7 (val)
                        a1.onDayActivated(u7)
                    end,
                    onHoverEnter = v11,
                    testId = ("%*--day-%*-%*-%*"):format(a1.testId, a1.year, a1.month, a1.day),
                }
            ),
        }
    )
end