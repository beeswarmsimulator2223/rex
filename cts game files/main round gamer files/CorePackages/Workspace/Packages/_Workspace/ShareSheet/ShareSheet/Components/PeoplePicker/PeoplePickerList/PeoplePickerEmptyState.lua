-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ShareSheet.ShareSheet.Components.PeoplePicker.PeoplePickerList.PeoplePickerEmptyState
-- Decompile time: 2.71 ms

local Parent = script:FindFirstAncestor("ShareSheet").Parent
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
    -- Line: 25
    -- upvalues: useTokens (val), React (val), View (val), Image (val), u25 (val)
    -- types: a1: table
    local v1 = useTokens()
    local v2 = a1.testId or "people-picker-empty-state"

    return React.createElement(
        View,
        {tag = "col align-x-center size-full-0 auto-y padding-y-large", testId = v2},
        {
            Image = React.createElement(
                Image,
                {
                    Image = u25.assetId,
                    imageStyle = v1.Color.Content.Emphasis,
                    ScaleType = Enum.ScaleType.Fit,
                    Size = UDim2.fromOffset(320 * v1.Config.UI.Scale, 180 * v1.Config.UI.Scale),
                    testId = ("%*--image"):format(v2),
                }
            ),
        }
    )
end