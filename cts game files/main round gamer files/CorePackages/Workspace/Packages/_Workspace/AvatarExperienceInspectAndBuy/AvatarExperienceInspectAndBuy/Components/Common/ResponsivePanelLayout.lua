-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceInspectAndBuy.AvatarExperienceInspectAndBuy.Components.Common.ResponsivePanelLayout
-- Decompile time: 2.90 ms

local AvatarExperienceInspectAndBuy = script:FindFirstAncestor("AvatarExperienceInspectAndBuy")
local Parent = AvatarExperienceInspectAndBuy.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local Divider = Foundation.Divider
local DividerOrientation = Foundation.Enums.DividerOrientation

require(AvatarExperienceInspectAndBuy.Enums.ViewType)

return function(a1)
    -- Line: 78
    -- upvalues: React (val), Foundation (val), Divider (val), DividerOrientation (val)
    -- types: a1: table
    local v1, v2
    local panelConfig = a1.panelConfig
    local createElement = React.createElement
    local View = Foundation.View
    local v3 = {ClipsDescendants = true, tag = panelConfig.tag, LayoutOrder = a1.LayoutOrder}
    local v4 = {}

    if not a1.renderFirstPanel then
        v1 = nil
    else
        local createElement_2 = React.createElement
        local View_2 = Foundation.View
        v2 = {}
        local first = if not a1.renderSecondPanel then
            UDim2.new(1, 0, 1, 0)
        else
            panelConfig.panelSizes.first
        v2.Size = first
        v2.LayoutOrder = panelConfig.layoutOrder.first
        v1 = createElement_2(
            View_2,
            v2,
            {
                RightBorder = if not panelConfig.showRightBorder then
                    nil
                else
                    React.createElement(
                        Divider,
                        {
                            orientation = DividerOrientation.Vertical,
                            Position = UDim2.new(1, -1, 0, 0),
                        }
                    ),
                StartSlot = a1.renderFirstPanel(),
            }
        )
    end

    v4.FirstPanel = v1

    if not a1.renderSecondPanel then
        v1 = nil
    else
        local createElement_4 = React.createElement
        local View_3 = Foundation.View
        v2 = {}
        local second = if not a1.renderFirstPanel then
            UDim2.new(1, 0, 1, 0)
        else
            panelConfig.panelSizes.second
        v2.Size = second
        v2.LayoutOrder = panelConfig.layoutOrder.second
        v1 = createElement_4(
            View_3,
            v2,
            {EndSlot = a1.renderSecondPanel()}
        )
    end

    v4.SecondPanel = v1

    return createElement(View, v3, v4)
end