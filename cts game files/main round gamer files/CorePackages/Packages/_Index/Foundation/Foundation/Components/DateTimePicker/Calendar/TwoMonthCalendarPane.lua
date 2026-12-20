-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.DateTimePicker.Calendar.TwoMonthCalendarPane
-- Decompile time: 3.20 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)
local DateTimeCalendarConstants = require(script.Parent.Parent.Utilities.DateTimeCalendarConstants)
local DateTimeCalendarDayConfigUtilities = require(script.Parent.Parent.Utilities.DateTimeCalendarDayConfigUtilities)
local DateTimeUtilities = require(script.Parent.Parent.DateTimeUtilities)
local RangeCalendarDayCell = require(script.Parent.RangeCalendarDayCell)
local Text = require(Foundation.Components.Text)
local View = require(Foundation.Components.View)
local DAYS_PER_WEEK = DateTimeCalendarConstants.DAYS_PER_WEEK
local buildTwoMonthPaneCellConfigs = DateTimeCalendarDayConfigUtilities.buildTwoMonthPaneCellConfigs

local function EmptyCell(a1) -- Line: 37; upvalues: React (val), View (val); types: a1: table
    return React.createElement(
        View,
        {
            LayoutOrder = a1.LayoutOrder,
            Size = UDim2.fromOffset(a1.cellSize, a1.cellSize),
        }
    )
end

return function(a1)
    -- Line: 44
    -- upvalues: React (val), buildTwoMonthPaneCellConfigs (val), DAYS_PER_WEEK (val), DateTimeUtilities (val)
    -- upvalues: Text (val), EmptyCell (val), RangeCalendarDayCell (val), View (val)
    -- types: a1: table
    local useMemo = React.useMemo
    local v1 = {a1.month, a1.year}
    local v2 = useMemo(
        function() -- Line: 45; upvalues: buildTwoMonthPaneCellConfigs (upval), a1 (val)
            return buildTwoMonthPaneCellConfigs(a1.month, a1.year)
        end,
        v1
    )
    local v3 = {
        React.createElement(
            "UIGridLayout",
            {
                key = "layout",
                CellPadding = UDim2.fromOffset(0, 0),
                CellSize = UDim2.fromOffset(a1.cellSize, a1.cellSize),
                FillDirection = Enum.FillDirection.Horizontal,
                FillDirectionMaxCells = DAYS_PER_WEEK,
                HorizontalAlignment = Enum.HorizontalAlignment.Left,
                SortOrder = Enum.SortOrder.LayoutOrder,
                VerticalAlignment = Enum.VerticalAlignment.Center,
            }
        ),
    }
    v1 = 1

    for i, j in DateTimeUtilities.weekdays do
        table.insert(
            v3,
            (React.createElement(
                Text,
                {
                    tag = "text-body-small text-align-x-center text-align-y-center",
                    key = ("weekday-%*"):format(j),
                    LayoutOrder = v1,
                    Text = j,
                }
            ))
        )

        v1 = v1 + 1
    end

    for k, n in v2 do
        if n.day ~= nil then
            table.insert(
                v3,
                (React.createElement(
                    RangeCalendarDayCell,
                    {
                        key = n.key,
                        cellSize = a1.cellSize,
                        day = n.day,
                        hoveredDate = a1.hoveredDate,
                        LayoutOrder = n.LayoutOrder,
                        month = n.month,
                        onDayActivated = a1.onDayActivated,
                        onHoverEnter = a1.onHoverEnter,
                        selectableDateRange = a1.selectableDateRange,
                        selectedDates = a1.selectedDates,
                        testId = a1.testId,
                        year = n.year,
                    }
                ))
            )
        else
            table.insert(
                v3,
                (React.createElement(
                    EmptyCell,
                    {
                        key = n.key,
                        cellSize = a1.cellSize,
                        LayoutOrder = n.LayoutOrder,
                    }
                ))
            )
        end
    end

    return React.createElement(
        View,
        {
            tag = "auto-y",
            LayoutOrder = a1.LayoutOrder,
            Size = UDim2.fromOffset(a1.paneWidth, 0),
            testId = ("%*--pane-%*"):format(a1.testId, a1.LayoutOrder),
        },
        v3
    )
end