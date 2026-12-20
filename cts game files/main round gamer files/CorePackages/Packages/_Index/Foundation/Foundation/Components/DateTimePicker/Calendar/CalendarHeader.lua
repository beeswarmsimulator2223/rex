-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.DateTimePicker.Calendar.CalendarHeader
-- Decompile time: 7.46 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local BuilderIcons = require(Parent.BuilderIcons)
local React = require(Parent.React)
local Icon = BuilderIcons.Icon

require(script.Parent.Parent.Utilities.DateTimeCalendarViewUtilities)

local DateTimeUtilities = require(script.Parent.Parent.DateTimeUtilities)
local ButtonVariant = require(Foundation.Enums.ButtonVariant)
local Dropdown = require(Foundation.Components.Dropdown)
local IconButton = require(Foundation.Components.IconButton)
local InputSize = require(Foundation.Enums.InputSize)
local InputVariant = require(Foundation.Enums.InputVariant)
local View = require(Foundation.Components.View)
local useScaledValue = require(Foundation.Utility.useScaledValue)
local useScrollToSelectedRef = require(script.Parent.useScrollToSelectedRef)
local useTextSize = require(Foundation.Utility.useTextSize)
local useTokens = require(Foundation.Providers.Style.useTokens)

return function(a1)
    -- Line: 46
    -- upvalues: useTokens (val), DateTimeUtilities (val), useTextSize (val), useScaledValue (val), React (val)
    -- upvalues: useScrollToSelectedRef (val), View (val), IconButton (val), Icon (val), InputSize (val)
    -- upvalues: ButtonVariant (val), Dropdown (val), InputVariant (val)
    -- types: a1: table
    local viewDate = a1.viewDate
    local v1 = useTokens()
    local v2 = DateTimeUtilities.monthMap[viewDate.month]
    local v3 = tostring(viewDate.year)
    local v4 = useTextSize(v2, v1.Typography.BodySmall)
    local v5 = useTextSize(v3, v1.Typography.BodySmall)
    local v6 = useScaledValue(44)
    local v7 = useScaledValue(200)
    local v8 = if not v4 then 110 else math.ceil(v4.X) + v6
    local v9 = if not v5 then 70 else math.ceil(v5.X) + v6
    local v10 = React.useMemo(
        function() -- Line: 59; upvalues: DateTimeUtilities (upval)
            local v1 = {}

            for i, j in DateTimeUtilities.monthMap do
                table.insert(
                    v1,
                    {id = i, text = j}
                )
            end

            return v1
        end,
        {}
    )
    local useMemo_2 = React.useMemo
    local v11 = {a1.selectableDateRange, viewDate.year}
    local v12 = useMemo_2(
        function() -- Line: 70; upvalues: a1 (val), DateTimeUtilities (upval), viewDate (val)
            local Year, Year_2, v1

            if not a1.selectableDateRange then
                Year = viewDate.year - 50
                Year_2 = viewDate.year + 50
            else
                v1 = DateTimeUtilities.toLocalTime(a1.selectableDateRange.startDate)
                local v2 = DateTimeUtilities.toLocalTime(a1.selectableDateRange.endDate)
                Year = v1.Year
                Year_2 = v2.Year
            end

            v1 = {}

            for i = Year, Year_2 do
                table.insert(
                    v1,
                    {id = i, text = tostring(i)}
                )
            end

            return v1
        end,
        v11
    )

    return React.createElement(
        View,
        {
            tag = "row align-y-center gap-small size-full-0 auto-y padding-y-small",
            LayoutOrder = a1.LayoutOrder,
        },
        {
            PreviousMonthButton = React.createElement(
                IconButton,
                {
                    LayoutOrder = 1,
                    icon = Icon.ChevronSmallLeft,
                    onActivated = a1.onPreviousMonth,
                    size = InputSize.Small,
                    testId = ("%*--previous-month-button"):format(a1.testId),
                    variant = ButtonVariant.Utility,
                }
            ),
            MonthYearDropdowns = React.createElement(
                View,
                {LayoutOrder = 2, tag = "row align-x-center align-y-center grow gap-small auto-y"},
                {
                    MonthDropdown = React.createElement(
                        Dropdown.Root,
                        {
                            label = "",
                            LayoutOrder = 1,
                            items = v10,
                            maxHeight = v7,
                            onItemChanged = React.useCallback(
                                function(a1_2) -- Line: 92; upvalues: a1 (val), viewDate (val)
                                    local v1 = tonumber(a1_2)

                                    if v1 then
                                        a1.onViewDateChanged({month = v1, year = viewDate.year})
                                    end
                                end,
                                {a1.onViewDateChanged, viewDate.year}
                            ),
                            scrollingFrameRef = useScrollToSelectedRef(v10, viewDate.month),
                            size = InputSize.XSmall,
                            testId = ("%*--month-dropdown"):format(a1.testId),
                            value = viewDate.month,
                            variant = InputVariant.Utility,
                            width = UDim.new(0, v8),
                        }
                    ),
                    YearDropdown = React.createElement(
                        Dropdown.Root,
                        {
                            label = "",
                            LayoutOrder = 2,
                            items = v12,
                            maxHeight = v7,
                            onItemChanged = React.useCallback(
                                function(a1_2) -- Line: 99; upvalues: a1 (val), viewDate (val)
                                    local v1 = tonumber(a1_2)

                                    if v1 then
                                        a1.onViewDateChanged({month = viewDate.month, year = v1})
                                    end
                                end,
                                {a1.onViewDateChanged, viewDate.month}
                            ),
                            scrollingFrameRef = useScrollToSelectedRef(v12, viewDate.year),
                            size = InputSize.XSmall,
                            testId = ("%*--year-dropdown"):format(a1.testId),
                            value = viewDate.year,
                            variant = InputVariant.Utility,
                            width = UDim.new(0, v9),
                        }
                    ),
                }
            ),
            NextMonthButton = React.createElement(
                IconButton,
                {
                    LayoutOrder = 3,
                    icon = Icon.ChevronSmallRight,
                    onActivated = a1.onNextMonth,
                    size = InputSize.Small,
                    testId = ("%*--next-month-button"):format(a1.testId),
                    variant = ButtonVariant.Utility,
                }
            ),
        }
    )
end