-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceInspectAndBuy.AvatarExperienceInspectAndBuy.Components.ItemDetails.ItemInfoLabels
-- Decompile time: 1.70 ms

local AvatarExperienceInspectAndBuy = script:FindFirstAncestor("AvatarExperienceInspectAndBuy")
local Parent = AvatarExperienceInspectAndBuy.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local TwoPanelLabelWithDivider = require(AvatarExperienceInspectAndBuy.Components.Common.TwoPanelLabelWithDivider)

return function(a1)
    -- Line: 39
    -- upvalues: React (val), TwoPanelLabelWithDivider (val), Foundation (val)
    -- types: a1: table
    local v1 = {}

    for i, j in a1.itemInfoLabels do
        if j.isVisible then
            v1[j.key] = (React.createElement(
                TwoPanelLabelWithDivider,
                {showDivider = true, LayoutOrder = i, labelProps = j.labelProps}
            ))
        end
    end

    return React.createElement(
        Foundation.View,
        {
            tag = "auto-y size-full-0 padding-top-medium col align-x-left align-y-top gap-small",
            LayoutOrder = a1.LayoutOrder or 4,
        },
        v1
    )
end