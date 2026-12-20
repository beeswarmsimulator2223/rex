-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Analytics.Overview.AnalyticsOverviewView
-- Decompile time: 5.51 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local View = Foundation.View
local Text = Foundation.Text

require(BuildExperience.Analytics.AnalyticsMetric)
require(BuildExperience.Analytics.AnalyticsWindow)
require(Parent.DataHydration.CreatorAnalytics)

local FFlagBuildAnalyticsGoals = require(BuildExperience.Flags.FFlagBuildAnalyticsGoals)
local MetricDetailSheet = require(BuildExperience.Components.Analytics.MetricDetailSheet.MetricDetailSheet)

require(BuildExperience.Components.Analytics.StatsCard.StatsCard)

local StatsCardContainer = require(BuildExperience.Components.Analytics.StatsCardContainer)
local GoalsSection = require(BuildExperience.Components.Analytics.Goals.GoalsSection)

require(script.Parent.InstantStatCard)

local InstantStatsRow = require(script.Parent.InstantStatsRow)
local WindowSegmentedControl = require(script.Parent.WindowSegmentedControl)

local function sectionHeading(a1, a2) -- Line: 58; upvalues: React (val), Text (val); types: a1: string, a2: string
    return React.createElement(
        Text,
        {
            LayoutOrder = 1,
            tag = "size-full-0 auto-y text-heading-small text-align-x-left content-emphasis",
            Text = a1,
            testId = a2,
        }
    )
end

return function(a1)
    -- Line: 67
    -- upvalues: React (val), View (val), Text (val), InstantStatsRow (val), FFlagBuildAnalyticsGoals (val)
    -- upvalues: WindowSegmentedControl (val), StatsCardContainer (val), GoalsSection (val), MetricDetailSheet (val)
    -- types: a1: table
    local v1 = a1.testId or "AnalyticsOverviewView"
    local v2 = React.createElement(
        View,
        {
            LayoutOrder = 1,
            tag = "col gap-xlarge size-full-0 auto-y",
            testId = ("%*.Overview"):format(v1),
        },
        {
            Heading = React.createElement(
                Text,
                {
                    LayoutOrder = 1,
                    tag = "size-full-0 auto-y text-heading-small text-align-x-left content-emphasis",
                    Text = a1.overviewTitle,
                    testId = ("%*.OverviewHeading"):format(v1),
                }
            ),
            InstantStats = React.createElement(
                InstantStatsRow,
                {layoutOrder = 2, stats = a1.instantStats}
            ),
        }
    )
    local v3 = React.createElement(
        View,
        {
            LayoutOrder = 2,
            tag = "col gap-large size-full-0 auto-y",
            testId = ("%*.KeyStats"):format(v1),
        },
        {
            Heading = if not FFlagBuildAnalyticsGoals then
                React.createElement(
                    Text,
                    {
                        LayoutOrder = 1,
                        tag = "size-full-0 auto-y text-heading-small text-align-x-left content-emphasis",
                        Text = a1.keyStatsTitle,
                        testId = ("%*.KeyStatsHeading"):format(v1),
                    }
                )
            else
                nil,
            WindowToggle = React.createElement(
                WindowSegmentedControl,
                {
                    layoutOrder = 2,
                    windows = a1.windows,
                    selectedWindowId = a1.selectedWindowId,
                    onWindowSelected = a1.onWindowSelected,
                }
            ),
            Cards = if not FFlagBuildAnalyticsGoals then
                React.createElement(
                    StatsCardContainer,
                    {layoutOrder = 3, cards = a1.statsCards}
                )
            else
                nil,
            Goals = if not FFlagBuildAnalyticsGoals then
                nil
            else
                React.createElement(
                    GoalsSection,
                    {
                        layoutOrder = 4,
                        onOpenChat = a1.onOpenChat,
                        onOpenFunnelChat = a1.onOpenFunnelChat,
                        universeId = a1.universeId,
                        window = a1.window,
                        testId = ("%*.Goals"):format(v1),
                    }
                ),
        }
    )
    local sheet = a1.sheet

    return React.createElement(
        View,
        {
            LayoutOrder = a1.layoutOrder,
            tag = {
                ["col gap-xxlarge size-full-0 auto-y"] = true,
                ["padding-bottom-xlarge"] = FFlagBuildAnalyticsGoals,
            },
            testId = v1,
        },
        {
            Overview = v2,
            KeyStats = v3,
            Sheet = if sheet == nil then
                nil
            else
                React.createElement(
                    MetricDetailSheet,
                    {
                        metricId = sheet.metricId,
                        universeId = sheet.universeId,
                        window = sheet.window,
                        latestAvailableTime = sheet.latestAvailableTime,
                        metadataStatus = sheet.metadataStatus,
                        onClose = a1.onSheetClose,
                        onOpenChat = a1.onOpenChat,
                    }
                ),
        }
    )
end