-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Reactions.Reactions.Components.ReactionPicker
-- Decompile time: 3.93 ms

local Reactions = script:FindFirstAncestor("Reactions")
local Parent = Reactions.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local Constants = require(Reactions.Constants)
local ReactionButton = require(Reactions.Components.ReactionButton)

require(Reactions.Enums.ReactionSize)
require(Reactions.Enums.ReactionType)

local Radius = Foundation.Enums.Radius
local View = Foundation.View
local useTokens = Foundation.Hooks.useTokens

return function(a1)
    -- Line: 42
    -- upvalues: useTokens (val), Constants (val), Radius (val), React (val), ReactionButton (val), View (val)
    -- types: a1: table
    local v1 = useTokens()
    local reactions = a1.reactions

    if not reactions then
        reactions = Constants.PossibleReactions
    end

    local u8 = a1.testId or "reaction-picker"
    local selectedReactions = a1.selectedReactions
    local radius = a1.radius or Radius.Circle
    local useMemo = React.useMemo
    local v2 = {
        reactions,
        selectedReactions,
        a1.hoveredReaction,
        a1.reactionSize,
        a1.getButtonRef,
        a1.onReactionSelected,
        u8,
    }
    local v3 = useMemo(
        function()
            -- Line: 50
            -- upvalues: reactions (val), React (upval), ReactionButton (upval), selectedReactions (val), a1 (val)
            -- upvalues: u8 (val)
            local createElement, v1, v2
            local v3 = {}
            local v4 = nil
            local v5 = nil

            for i, j in reactions, v4, v5 do
                createElement = React.createElement
                v1 = {reactionType = j}
                v2 = false

                if selectedReactions ~= nil then
                    v2 = selectedReactions[j] == true
                end

                v1.isActive = v2
                v1.isHovered = a1.hoveredReaction == j
                v1.reactionSize = a1.reactionSize
                v1.buttonRef = if not a1.getButtonRef then nil else a1.getButtonRef(j)

                function v1.onActivated(a1_2) -- Line: 59; upvalues: a1 (upval), j (val); types: a1_2: userdata
                    a1.onReactionSelected(j, a1_2)
                end

                v1.entryDelay = (i - 1) * 0.04
                v1.layoutOrder = i
                v1.testId = ("%*--%*"):format(u8, j)
                v3[j] = (createElement(ReactionButton, v1))
            end

            return v3
        end,
        v2
    )
    local createElement = React.createElement
    local v4 = {
        tag = {
            ["row gap-xxsmall auto-xy padding-small stroke-standard stroke-default"] = true,
            ["radius-small"] = radius == Radius.Small,
            ["radius-medium"] = radius == Radius.Medium,
            ["radius-circle"] = radius == Radius.Circle,
        },
    }
    local backgroundStyle = a1.backgroundStyle or v1.Color.Surface.Surface_200
    v4.backgroundStyle = backgroundStyle
    v4.LayoutOrder = a1.layoutOrder
    v4.testId = u8

    return createElement(View, v4, v3)
end