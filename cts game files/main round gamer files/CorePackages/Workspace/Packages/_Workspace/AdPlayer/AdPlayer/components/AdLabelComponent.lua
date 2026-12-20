-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AdPlayer.AdPlayer.components.AdLabelComponent
-- Decompile time: 1.71 ms

local Parent = script:FindFirstAncestor("AdPlayer").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local Text = Foundation.Text
local View = Foundation.View
local Image = Foundation.Image
local StateLayerAffordance = Foundation.Enums.StateLayerAffordance

return function(a1)
    -- Line: 16
    -- upvalues: React (val), View (val), Text (val), Image (val), StateLayerAffordance (val)
    -- types: a1: table
    local Visible = a1.Visible
    return React.createElement(
        View,
        {
            tag = "position-center-left anchor-center-left size-900-500 row align-x-center align-y-center gap-xsmall",
        },
        {
            adText = React.createElement(
                Text,
                {
                    tag = "size-400 content-emphasis text-body-small",
                    Text = "Ad",
                    TextScaled = true,
                    Visible = Visible,
                }
            ),
            icon = React.createElement(
                Image,
                {
                    tag = "size-300",
                    LayoutOrder = 2,
                    Image = a1.Image,
                    onActivated = a1.handleToggleAdsModal,
                    Visible = Visible,
                    stateLayer = {affordance = StateLayerAffordance.None},
                }
            ),
        }
    )
end