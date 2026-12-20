-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceCommon.AvatarExperienceCommon.Components.IndicatorStack.IndicatorStack
-- Decompile time: 2.57 ms

local AvatarExperienceCommon = script:FindFirstAncestor("AvatarExperienceCommon")
local Parent = AvatarExperienceCommon.Parent
local React = require(Parent.React)
local ItemCardComponents = require(Parent.AvatarExperienceUIKit).ItemCardComponents
local ItemCardBadge = ItemCardComponents.ItemCardBadge
local ItemCardIndicatorStack = ItemCardComponents.ItemCardIndicatorStack
local ItemCardStatus = ItemCardComponents.ItemCardStatus
local ItemCardIcon = ItemCardComponents.ItemCardIcon

require(AvatarExperienceCommon.Utils.shouldRenderIndicatorStack)

local function renderStatusContent(a1)
    -- Line: 22
    -- upvalues: React (val), ItemCardStatus (val), ItemCardBadge (val), ItemCardIcon (val)
    if a1.type == "text" then
        return React.createElement(
            ItemCardStatus,
            {text = a1.text}
        )
    end

    if a1.type == "badge" then
        return React.createElement(
            ItemCardBadge,
            {content = a1.content, displayBorder = a1.displayBorder}
        )
    end

    return React.createElement(
        ItemCardIcon,
        {icon = a1.icon}
    )
end

return function(a1)
    -- Line: 35
    -- upvalues: React (val), ItemCardIndicatorStack (val), renderStatusContent (val), ItemCardBadge (val)
    -- types: a1: table
    return React.createElement(
        ItemCardIndicatorStack,
        {
            statusSlot = if not a1.statusContent then nil else renderStatusContent(a1.statusContent),
            itemTypeSlot = if not a1.itemTypeContent then
                nil
            else
                React.createElement(
                    ItemCardBadge,
                    {content = a1.itemTypeContent}
                ),
        }
    )
end