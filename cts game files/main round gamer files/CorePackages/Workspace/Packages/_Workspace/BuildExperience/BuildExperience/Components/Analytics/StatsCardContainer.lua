-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Analytics.StatsCardContainer
-- Decompile time: 3.24 ms

local Parent = script:FindFirstAncestor("BuildExperience").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local View = Foundation.View
local useBreakpoint = Foundation.Hooks.useBreakpoint
local StatsCard = require(script.Parent.StatsCard.StatsCard)
local getStatsCardColumns = require(script.Parent.getStatsCardColumns)

return function(a1)
    -- Line: 19
    -- upvalues: React (val), useBreakpoint (val), getStatsCardColumns (val), View (val), StatsCard (val)
    -- types: a1: table
    local createElement, v1, v2, v3, v4, v5, v6
    local v7, v8 = React.useState(nil)
    _, v6 = useBreakpoint(v7)
    local v9 = if not (0 < v6.X) then 2 else getStatsCardColumns(v6.X)
    local cards = a1.cards
    local v10 = {}
    local v11 = a1

    for i = 1, (math.ceil(#cards / v9)) do
        v1 = {}

        for j = 1, v9 do
            v3 = cards[(i - 1) * v9 + j]

            if v3 ~= nil then
                v4 = ("Cell%*"):format(j)
                createElement = React.createElement
                v5 = {Card = React.createElement(StatsCard, v3)}
                v1[v4] = (createElement(
                    View,
                    {tag = "fill auto-y", LayoutOrder = j},
                    v5
                ))
            end
        end

        v2 = ("Row%*"):format(i)
        v10[v2] = (React.createElement(
            View,
            {tag = "row gap-medium size-full-0 auto-y", LayoutOrder = i},
            v1
        ))
    end

    return React.createElement(
        View,
        {
            tag = "col gap-medium size-full-0 auto-y",
            LayoutOrder = v11.layoutOrder,
            testId = v11.testId or "StatsCardContainer",
            ref = v8,
        },
        v10
    )
end