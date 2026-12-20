-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.DateTimePicker.Utilities.DateTimeLayoutUtilities
-- Decompile time: 2.01 ms

local Foundation = script:FindFirstAncestor("Foundation")
local DateTimeCalendarConstants = require(script.Parent.DateTimeCalendarConstants)

require(Foundation.Providers.Style.Tokens)

local DAYS_PER_WEEK = DateTimeCalendarConstants.DAYS_PER_WEEK

return {
    CALENDAR_WIDTH = 272,
    PANE_WIDTH = 280,
    TIME_LIST_WIDTH = 132,
    computeSingleWithTimeLayout = function(a1, a2, a3, a4) -- Line: 31; upvalues: DAYS_PER_WEEK (val); types: a1: number, a2: number, a4: number
        local Large = a3.Padding.Large
        local v1 = a4 * (a1 / DAYS_PER_WEEK)
        local v2 = a3.Size.Size_800 + 2 * a3.Padding.Small
        local v3 = 2 * Large + v2 + a3.Gap.Small + v1
        local v4 = a1 + 2 * Large
        local v5 = a2 + 2 * Large

        return {
            bodyHeight = v3,
            calendarColumnWidth = v4,
            contentWidth = v4 + a3.Stroke.Standard + v5,
            gridHeight = v1,
            timeListColumnWidth = v5,
            timeListHeight = v3 - 2 * Large,
        }
    end,
}