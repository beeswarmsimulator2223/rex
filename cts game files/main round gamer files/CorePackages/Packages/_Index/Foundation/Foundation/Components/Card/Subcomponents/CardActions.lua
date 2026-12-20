-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.Card.Subcomponents.CardActions
-- Decompile time: 4.04 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local BuilderIcons = require(Parent.BuilderIcons)
local React = require(Parent.React)
local ActionAffordance = require(Foundation.Components.ActionAffordance)
local ActionAffordanceAction = require(Foundation.Enums.ActionAffordanceAction)
local ActionAffordanceVariant = require(Foundation.Enums.ActionAffordanceVariant)
local ButtonVariant = require(Foundation.Enums.ButtonVariant)
local InputSize = require(Foundation.Enums.InputSize)
local Flags = require(Foundation.Utility.Flags)
local IconButton = require(Foundation.Components.IconButton)
local View = require(Foundation.Components.View)

require(script.Parent.Parent.useCardVariants)

local Icon = BuilderIcons.Icon
local Small = InputSize.Small

return function(a1)
    -- Line: 36
    -- upvalues: ActionAffordanceVariant (val), React (val), View (val), Flags (val), ActionAffordance (val)
    -- upvalues: ActionAffordanceAction (val), Small (val), IconButton (val), Icon (val), ButtonVariant (val)
    -- types: a1: table
    local v1, v2
    local variantProps = a1.variantProps
    local OverMedia = if not a1.isOverMedia then
        ActionAffordanceVariant.Utility
    else
        ActionAffordanceVariant.OverMedia
    local createElement = React.createElement
    local v3 = {ZIndex = 2, tag = variantProps.actions.tag}
    v3.AnchorPoint = if not a1.isInline then Vector2.new(1, 0) else nil
    v3.Position = if not a1.isInline then UDim2.fromScale(1, 0) else nil
    v3.LayoutOrder = if not a1.isInline then nil else 2
    v3.testId = ("%*--actions"):format(a1.testId)
    local v4 = {}

    if not a1.onOverflow then
        v1 = nil
    elseif not Flags.FoundationCardActionAffordance then
        local createElement_3 = React.createElement
        v2 = {
            isCircular = true,
            LayoutOrder = 1,
            onActivated = a1.onOverflow,
            icon = Icon.ThreeDotsHorizontal,
        }
        local OverMedia_2 = if not a1.isOverMedia then
            ButtonVariant.Utility
        else
            ButtonVariant.OverMedia
        v2.variant = OverMedia_2
        v2.size = Small
        v2.ref = a1.overflowRef
        v2.testId = ("%*--overflow"):format(a1.testId)
        v1 = createElement_3(IconButton, v2)
    else
        v1 = React.createElement(
            ActionAffordance,
            {
                isCircular = true,
                LayoutOrder = 1,
                onActivated = a1.onOverflow,
                action = ActionAffordanceAction.Overflow,
                variant = OverMedia,
                size = Small,
                ref = a1.overflowRef,
                testId = ("%*--overflow"):format(a1.testId),
            }
        )
    end

    v4.Overflow = v1

    if not a1.onClose then
        v1 = nil
    elseif not Flags.FoundationCardActionAffordance then
        local createElement_5 = React.createElement
        v2 = {isCircular = true, LayoutOrder = 2, onActivated = a1.onClose, icon = Icon.X}
        local OverMedia_3 = if not a1.isOverMedia then
            ButtonVariant.Utility
        else
            ButtonVariant.OverMedia
        v2.variant = OverMedia_3
        v2.size = Small
        v2.testId = ("%*--close"):format(a1.testId)
        v1 = createElement_5(IconButton, v2)
    else
        v1 = React.createElement(
            ActionAffordance,
            {
                isCircular = true,
                LayoutOrder = 2,
                onActivated = a1.onClose,
                action = ActionAffordanceAction.Dismiss,
                variant = OverMedia,
                size = Small,
                testId = ("%*--close"):format(a1.testId),
            }
        )
    end

    v4.Close = v1

    return createElement(View, v3, v4)
end