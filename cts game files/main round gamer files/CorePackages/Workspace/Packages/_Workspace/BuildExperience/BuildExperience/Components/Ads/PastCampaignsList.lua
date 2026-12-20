-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Ads.PastCampaignsList
-- Decompile time: 2.09 ms

local Parent = script:FindFirstAncestor("BuildExperience").Parent
local React = require(Parent.React)
local View = (require(Parent.Foundation)).View
local PastCampaignRow = require(script.Parent.PastCampaignRow)

return function(a1) -- Line: 18; upvalues: React (val), PastCampaignRow (val), View (val); types: a1: table
    local v1, v2
    local v3 = a1.testId or "PastCampaignsList"
    local v4 = {}

    for i, j in a1.rows do
        v1 = table.clone(j)
        v1.layoutOrder = i
        v2 = ("Row%*"):format(i)
        v4[v2] = (React.createElement(PastCampaignRow, v1))
    end

    return React.createElement(
        View,
        {tag = "col gap-small size-full-0 auto-y", LayoutOrder = a1.layoutOrder, testId = v3},
        v4
    )
end