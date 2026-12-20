-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceDetailsPrompt.InExperienceDetailsPrompt.Features.InExperienceDetailsPromptContent
-- Decompile time: 4.34 ms

local Parent = script:FindFirstAncestor("InExperienceDetailsPrompt").Parent
local React = require(Parent.React)

require(Parent.DataHydration)

local Foundation = require(Parent.Foundation)
local Badge = Foundation.Badge
local Chip = Foundation.Chip
local Enums = Foundation.Enums
local BadgeVariant = Enums.BadgeVariant
local ScrollView = Foundation.ScrollView
local Visibility = Foundation.Enums.Visibility
local useTokens = Foundation.Hooks.useTokens
local u29 = game:DefineFastFlag("LuaAppIedpSwitchChipToBadge", false)

return function(a1)
    -- Line: 22
    -- upvalues: useTokens (val), React (val), ScrollView (val), Visibility (val), u29 (val), Badge (val)
    -- upvalues: BadgeVariant (val), Chip (val), Enums (val)
    -- types: a1: table
    local v1 = useTokens()
    local createElement = React.createElement
    local v2 = {
        tag = "size-full-0 auto-y",
        ClipsDescendants = false,
        layout = {
            FillDirection = Enum.FillDirection.Horizontal,
            Padding = UDim.new(0, v1.Gap.Small),
        },
    }
    v2.scroll = {
        AutomaticCanvasSize = Enum.AutomaticSize.X,
        AutomaticSize = Enum.AutomaticSize.Y,
        ScrollingDirection = Enum.ScrollingDirection.X,
        scrollBarVisibility = Visibility.None,
    }
    local v3 = {
        AgeRecommendation = if not a1.ageRecommendation or not a1.ageRecommendation.displayNameWithHeaderShort then
            nil
        else
            if not u29 then
                React.createElement(
                    Chip,
                    {
                        LayoutOrder = 1,
                        Selectable = false,
                        text = a1.ageRecommendation.displayNameWithHeaderShort,
                        onActivated = function() -- Line: 49
                        end,
                    }
                )
            else
                React.createElement(
                    Badge,
                    {
                        LayoutOrder = 1,
                        text = a1.ageRecommendation.displayNameWithHeaderShort,
                        variant = BadgeVariant.Neutral,
                    }
                ),
    }
    v3.Rating = if not a1.rating then
        nil
    else
        if not u29 then
            React.createElement(
                Chip,
                {
                    LayoutOrder = 2,
                    Selectable = false,
                    text = a1.rating,
                    leading = {
                        iconName = Enums.IconName.ThumbUp,
                        iconVariant = Enums.IconVariant.Filled,
                    },
                    onActivated = function() -- Line: 72
                    end,
                }
            )
        else
            React.createElement(
                Badge,
                {
                    LayoutOrder = 2,
                    text = a1.rating,
                    variant = BadgeVariant.Neutral,
                    icon = {
                        name = Enums.IconName.ThumbUp,
                        variant = Enums.IconVariant.Filled,
                        position = Enums.IconPosition.Left,
                    },
                }
            )

    return createElement(ScrollView, v2, v3)
end