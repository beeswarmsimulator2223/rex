-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarSwitcher.AvatarSwitcher.Components.EmptyState
-- Decompile time: 11.40 ms

local Parent = script:FindFirstAncestor("AvatarSwitcher").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local FoundationCloudAssets = require(Parent.FoundationCloudAssets)
local useLocalization = (require(Parent.Localization)).Hooks.useLocalization
local u21 = FoundationCloudAssets.Assets["pictograms/collaborators"]

function EmptyState(a1)
    -- Line: 16
    -- upvalues: useLocalization (val), React (val), Foundation (val), u21 (val)
    -- types: a1: table
    local v1 = useLocalization({
        noAvatars = "Feature.AvatarSwitcher.Message.NoAvatars",
        addAvatars = "Feature.AvatarSwitcher.Message.AddAvatars",
    })
    return React.createElement(
        Foundation.View,
        {tag = "size-full"},
        {
            Header = a1.headerSlot,
            Content = React.createElement(
                Foundation.View,
                {tag = "auto-xy position-center-center anchor-center-center col align-x-center"},
                {
                    Image = React.createElement(
                        Foundation.Image,
                        {
                            LayoutOrder = 1,
                            Image = u21.assetId,
                            Size = UDim2.fromOffset(u21.size.X / 3, u21.size.Y / 3),
                        }
                    ),
                    Text = React.createElement(
                        Foundation.Text,
                        {
                            tag = "auto-xy text-title-large padding-bottom-small",
                            LayoutOrder = 2,
                            Text = v1.noAvatars,
                        }
                    ),
                    SubText = React.createElement(
                        Foundation.Text,
                        {tag = "auto-xy text-body-medium", LayoutOrder = 3, Text = v1.addAvatars}
                    ),
                }
            ),
        }
    )
end

return EmptyState