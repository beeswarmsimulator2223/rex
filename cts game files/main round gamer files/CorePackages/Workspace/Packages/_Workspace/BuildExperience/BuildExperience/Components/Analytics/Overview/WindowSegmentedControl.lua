-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Analytics.Overview.WindowSegmentedControl
-- Decompile time: 6.67 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local View = Foundation.View
local Text = Foundation.Text
local StateLayerAffordance = Foundation.Enums.StateLayerAffordance

require(BuildExperience.Analytics.AnalyticsWindow)

return function(a1)
    -- Line: 33
    -- upvalues: React (val), View (val), StateLayerAffordance (val), Text (val)
    -- types: a1: table
    local v1, v2
    local v3 = a1.testId or "WindowSegmentedControl"
    local v4 = {}
    local v5 = nil
    local v6 = nil

    for i, j in a1.windows, v5, v6 do
        v1 = j.id == a1.selectedWindowId
        v2 = ("Tab_%*"):format(j.id)
        v4[v2] = (React.createElement(
            View,
            {
                LayoutOrder = i,
                tag = {
                    ["row align-x-center align-y-center fill auto-y padding-x-medium padding-y-small radius-circle"] = true,
                    ["bg-shift-300"] = v1,
                },
                stateLayer = {affordance = StateLayerAffordance.Background},
                onActivated = function() -- Line: 48; upvalues: a1 (val), j (val)
                    a1.onWindowSelected(j.id)
                end,
                testId = ("%*-segment-%*"):format(v3, j.id),
            },
            {
                Label = React.createElement(
                    Text,
                    {
                        Text = j.label,
                        tag = {
                            ["size-full-0 auto-y text-label-medium text-align-x-center text-truncate-end"] = true,
                            ["content-emphasis"] = v1,
                            ["content-default"] = not v1,
                        },
                    }
                ),
            }
        ))
    end

    return React.createElement(
        View,
        {
            tag = "row align-y-center gap-xxsmall size-full-0 auto-y padding-xsmall stroke-standard stroke-emphasis radius-circle",
            LayoutOrder = a1.layoutOrder,
            testId = v3,
        },
        v4
    )
end