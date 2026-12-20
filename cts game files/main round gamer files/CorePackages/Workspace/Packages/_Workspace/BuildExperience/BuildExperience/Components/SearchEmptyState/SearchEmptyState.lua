-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.SearchEmptyState.SearchEmptyState
-- Decompile time: 1.95 ms

local Parent = script:FindFirstAncestor("BuildExperience").Parent
local Foundation = require(Parent.Foundation)
local FoundationCloudAssets = require(Parent.FoundationCloudAssets)
local React = require(Parent.React)
local Image = Foundation.Image
local View = Foundation.View
local useTokens = Foundation.Hooks.useTokens
local Assets = FoundationCloudAssets.Assets

FoundationCloudAssets.preloadAsset("pictograms/find_people")

local u25 = Assets["pictograms/find_people"]

if not u25 then
    u25 = {}
end

return function(a1)
    -- Line: 27
    -- upvalues: useTokens (val), React (val), View (val), Image (val), u25 (val)
    -- types: a1: table
    local v1 = useTokens()
    local v2 = a1.testId or "SearchEmptyState"

    return React.createElement(
        View,
        {
            tag = "col align-x-center align-y-center size-full",
            LayoutOrder = a1.LayoutOrder,
            testId = v2,
        },
        {
            Image = React.createElement(
                Image,
                {
                    Image = u25.assetId,
                    imageStyle = v1.Color.Content.Emphasis,
                    ScaleType = Enum.ScaleType.Fit,
                    Size = UDim2.fromOffset(320 * v1.Config.UI.Scale, 180 * v1.Config.UI.Scale),
                    testId = ("%*.Image"):format(v2),
                }
            ),
        }
    )
end