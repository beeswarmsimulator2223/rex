-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.PostInsights.mockViewsResponses
-- Decompile time: 0.65 ms

local mockViewsDailyQuarterResponse = require(script.Parent.mockViewsDailyQuarterResponse)
local mockViewsDailyWeekResponse = require(script.Parent.mockViewsDailyWeekResponse)
local mockViewsHourlyResponse = require(script.Parent.mockViewsHourlyResponse)

return table.freeze({
    hourly = mockViewsHourlyResponse,
    dailyWeek = mockViewsDailyWeekResponse,
    dailyQuarter = mockViewsDailyQuarterResponse,
    all = table.freeze({mockViewsHourlyResponse, mockViewsDailyWeekResponse, mockViewsDailyQuarterResponse}),
})