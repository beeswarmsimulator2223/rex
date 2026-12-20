-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.GameConfigurations.PublishPreviewCard.PublishExperienceTitle
-- Decompile time: 3.20 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local VerifiedBadge = require(Parent.VerifiedBadges.VerifiedBadge)

require(BuildExperience.Chat.chatTypes)

local Image = Foundation.Image
local Text = Foundation.Text
local View = Foundation.View

local function getGameIconUrl(a1) -- Line: 25
    return a1.gameIcon or ("rbxthumb://type=GameIcon&id=%*&w=150&h=150"):format(a1.universeId)
end

return function(a1)
    -- Line: 29
    -- upvalues: React (val), View (val), Image (val), Text (val), VerifiedBadge (val)
    -- types: a1: table
    local v1 = a1.testId or "publish-experience-title"
    local target = a1.target
    local v2 = target.creatorName or ""
    local createElement = React.createElement
    local v3 = {
        tag = "row align-y-center gap-medium size-full-0 auto-y",
        LayoutOrder = a1.layoutOrder,
        testId = v1,
    }
    local v4 = {}
    local createElement_2 = React.createElement
    local v5 = {LayoutOrder = 1, tag = "size-1200-1200 radius-medium clip bg-surface-200"}
    local gameIcon = target.gameIcon
        or ("rbxthumb://type=GameIcon&id=%*&w=150&h=150"):format(target.universeId)
    v5.Image = gameIcon
    v5.ScaleType = Enum.ScaleType.Crop
    v5.testId = ("%*-game-icon"):format(v1)
    v4.GameIcon = createElement_2(Image, v5)
    v4.Details = React.createElement(
        View,
        {LayoutOrder = 2, tag = "col fill size-full-0 auto-y"},
        {
            Title = React.createElement(
                Text,
                {
                    LayoutOrder = 1,
                    tag = "size-full-0 auto-y text-title-medium text-wrap text-align-x-left content-emphasis",
                    Text = target.experienceName,
                }
            ),
            CreatorRow = React.createElement(
                View,
                {LayoutOrder = 2, tag = "row align-y-center gap-xsmall size-full-0 auto-y"},
                {
                    CreatorName = React.createElement(
                        Text,
                        {
                            LayoutOrder = 1,
                            tag = "shrink auto-xy text-body-medium text-wrap text-align-x-left content-default",
                            Text = v2,
                        }
                    ),
                    VerifiedBadge = if a1.isCreatorVerified ~= true then
                        nil
                    else
                        React.createElement(
                            VerifiedBadge,
                            {LayoutOrder = 2, testId = ("%*-verified-badge"):format(v1)}
                        ),
                }
            ),
        }
    )

    return createElement(View, v3, v4)
end