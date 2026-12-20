-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialTabsPage.SocialTabsPage.Components.SocialTabsEmptyState
-- Decompile time: 2.41 ms

local Parent = script:FindFirstAncestor("SocialTabsPage").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local View = Foundation.View
local Image = Foundation.Image
local Text = Foundation.Text
local useTokens = Foundation.Hooks.useTokens
local FoundationCloudAssets = require(Parent.FoundationCloudAssets)
local Assets = FoundationCloudAssets.Assets

FoundationCloudAssets.preloadAsset("pictograms/collaborators")

local u26 = Assets["pictograms/collaborators"]

if not u26 then
    u26 = {}
end

return function(a1)
    -- Line: 24
    -- upvalues: useTokens (val), React (val), View (val), Image (val), u26 (val), Text (val)
    -- types: a1: table
    local v1 = useTokens()
    return React.createElement(
        View,
        {tag = "col align-x-center align-y-center size-full"},
        {
            EmptyContainer = React.createElement(
                View,
                {tag = "col align-x-center size-full-0 auto-y"},
                {
                    Illustration = React.createElement(
                        Image,
                        {
                            LayoutOrder = 1,
                            tag = "position-top-center anchor-top-center",
                            Image = u26.assetId,
                            imageStyle = v1.Color.Content.Emphasis,
                            ScaleType = Enum.ScaleType.Fit,
                            Size = UDim2.new(0, 320 * v1.Config.UI.Scale, 0, 180 * v1.Config.UI.Scale),
                        }
                    ),
                    EmptyText = React.createElement(
                        Text,
                        {
                            LayoutOrder = 2,
                            tag = "size-full-0 auto-y text-body-medium",
                            Text = a1.text,
                        }
                    ),
                }
            ),
        }
    )
end