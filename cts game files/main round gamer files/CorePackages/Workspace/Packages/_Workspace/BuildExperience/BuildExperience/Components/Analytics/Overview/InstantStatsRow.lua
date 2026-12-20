-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Analytics.Overview.InstantStatsRow
-- Decompile time: 1.61 ms

local Parent = script:FindFirstAncestor("BuildExperience").Parent
local React = require(Parent.React)
local View = (require(Parent.Foundation)).View
local InstantStatCard = require(script.Parent.InstantStatCard)

return function(a1) -- Line: 17; upvalues: React (val), View (val), InstantStatCard (val); types: a1: table
    local createElement_2, v1, v2
    local v3 = {}

    for i, j in a1.stats do
        v2 = ("Cell%*"):format(i)
        createElement_2 = React.createElement
        v1 = {
            Card = React.createElement(
                InstantStatCard,
                {
                    label = j.label,
                    valueText = j.valueText,
                    icon = j.icon,
                    isLoading = j.isLoading,
                    testId = j.testId,
                }
            ),
        }
        v3[v2] = (createElement_2(
            View,
            {tag = "fill auto-y", LayoutOrder = i},
            v1
        ))
    end

    return React.createElement(
        View,
        {
            tag = "row gap-medium size-full-0 auto-y",
            LayoutOrder = a1.layoutOrder,
            testId = a1.testId or "InstantStatsRow",
        },
        v3
    )
end