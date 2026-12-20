-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceDetailsPrompt.InExperienceDetailsPrompt.Features.InExperienceDetailsPromptPlayButton
-- Decompile time: 2.44 ms

local Parent = script:FindFirstAncestor("InExperienceDetailsPrompt").Parent
local React = require(Parent.React)
local DataHydration = require(Parent.DataHydration)
local Foundation = require(Parent.Foundation)
local Button = Foundation.Button
local ButtonVariant = Foundation.Enums.ButtonVariant
local IconName = Foundation.Enums.IconName
local Skeleton = Foundation.Skeleton
local Radius = Foundation.Enums.Radius
local useTokens = Foundation.Hooks.useTokens

return function(a1)
    -- Line: 22
    -- upvalues: useTokens (val), DataHydration (val), React (val), Skeleton (val), Radius (val), Button (val)
    -- upvalues: IconName (val), ButtonVariant (val)
    -- types: a1: table
    local v1 = useTokens()

    if not a1.rootPlaceId then
        return React.createElement(
            Skeleton,
            {
                LayoutOrder = 1,
                Size = UDim2.new(1, 0, 0, v1.Size.Size_1000),
                radius = Radius.Medium,
            }
        )
    end

    if not a1.playability
        and a1.playabilityRetrievalStatus ~= DataHydration.DataStatus.Failed then
        return React.createElement(
            Skeleton,
            {
                LayoutOrder = 1,
                Size = UDim2.new(1, 0, 0, v1.Size.Size_1000),
                radius = Radius.Medium,
            }
        )
    end

    if not a1.playability then
        return React.createElement(
            Button,
            {
                LayoutOrder = 1,
                width = UDim.new(1, 0),
                icon = IconName.PlayLarge,
                variant = ButtonVariant.Emphasis,
                onActivated = a1.onJoin,
            }
        )
    end

    local createElement_2 = React.createElement
    local v2 = {
        LayoutOrder = 1,
        width = UDim.new(1, 0),
        text = if not a1.playability.isPlayable then a1.playButtonUnavailableText else nil,
    }
    local PlayLarge = if not a1.playability.isPlayable then
        IconName.CircleSlash
    else
        IconName.PlayLarge
    v2.icon = PlayLarge
    local Emphasis = if not a1.playability.isPlayable then
        ButtonVariant.Standard
    else
        ButtonVariant.Emphasis
    v2.variant = Emphasis
    v2.onActivated = a1.onJoin
    v2.isDisabled = not a1.playability.isPlayable

    return createElement_2(Button, v2)
end