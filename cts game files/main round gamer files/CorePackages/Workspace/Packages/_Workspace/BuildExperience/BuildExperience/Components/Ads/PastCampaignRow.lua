-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Ads.PastCampaignRow
-- Decompile time: 2.62 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local LocalizationService = game:GetService("LocalizationService")
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local NumberLocalization = require(Parent.Localization).NumberLocalization
local noDataPlaceholder = require(BuildExperience.Components.Analytics.noDataPlaceholder)
local Text = Foundation.Text
local View = Foundation.View

local function metricCell(a1, a2, a3, a4, a5)
    -- Line: 31
    -- upvalues: React (val), View (val), Text (val), NumberLocalization (val), noDataPlaceholder (val)
    -- types: a1: number, a2: string, a3: number?, a4: string, a5: string
    return React.createElement(
        View,
        {tag = "col fill gap-xxsmall auto-y", LayoutOrder = a1},
        {
            Label = React.createElement(
                Text,
                {
                    LayoutOrder = 1,
                    tag = "size-full-0 auto-y text-body-small text-align-x-left content-default",
                    Text = a2,
                }
            ),
            Value = React.createElement(
                Text,
                {
                    LayoutOrder = 2,
                    tag = "size-full-0 auto-y text-heading-small text-align-x-left content-emphasis",
                    Text = if a3 == nil then
                        noDataPlaceholder
                    else
                        NumberLocalization.localizeDecimal(a3, a4, 0),
                    testId = a5,
                }
            ),
        }
    )
end

return function(a1)
    -- Line: 50
    -- upvalues: LocalizationService (val), React (val), View (val), Text (val), metricCell (val)
    -- types: a1: table
    local v1 = a1.testId or "PastCampaignRow"
    local RobloxLocaleId = LocalizationService.RobloxLocaleId

    return React.createElement(
        View,
        {
            tag = "col gap-small size-full-0 auto-y padding-large stroke-standard stroke-default radius-large",
            LayoutOrder = a1.layoutOrder,
            testId = v1,
        },
        {
            Date = React.createElement(
                Text,
                {
                    LayoutOrder = 1,
                    tag = "size-full-0 auto-y text-title-small text-align-x-left content-emphasis",
                    Text = a1.dateText,
                    testId = ("%*-date"):format(v1),
                }
            ),
            Metrics = React.createElement(
                View,
                {LayoutOrder = 2, tag = "row gap-medium size-full-0 auto-y"},
                {
                    AdViews = metricCell(1, a1.labels.adViews, a1.adViews, RobloxLocaleId, (("%*-ad-views"):format(v1))),
                    AdClicks = metricCell(2, a1.labels.adClicks, a1.adClicks, RobloxLocaleId, (("%*-ad-clicks"):format(v1))),
                    GamePlays = metricCell(3, a1.labels.gamePlays, a1.gamePlays, RobloxLocaleId, (("%*-game-plays"):format(v1))),
                }
            ),
        }
    )
end