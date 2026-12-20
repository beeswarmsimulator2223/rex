-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceDetailsPrompt.InExperienceDetailsPrompt.Features.InExperienceDetailsPromptActions
-- Decompile time: 6.33 ms

local Parent = script:FindFirstAncestor("InExperienceDetailsPrompt").Parent
local React = require(Parent.React)
local DataHydration = require(Parent.DataHydration)
local LaunchErrorLocalizationKeys = require(Parent.GameLaunch).LaunchErrorLocalizationKeys
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local InExperienceDetailsPromptPlayButton = require(script.Parent.InExperienceDetailsPromptPlayButton)
local Foundation = require(Parent.Foundation)
local Sheet = Foundation.Sheet
local View = Foundation.View
local Button = Foundation.Button
local ButtonVariant = Foundation.Enums.ButtonVariant
local IconName = Foundation.Enums.IconName
local Skeleton = Foundation.Skeleton
local Radius = Foundation.Enums.Radius
local Text = Foundation.Text
local useTokens = Foundation.Hooks.useTokens
local FFlagLuaAppIedpFixPlayButton = (require(Parent.SharedFlags)).FFlagLuaAppIedpFixPlayButton

return function(a1)
    -- Line: 29
    -- upvalues: useTokens (val), LaunchErrorLocalizationKeys (val), useLocalization (val), React (val), Sheet (val)
    -- upvalues: View (val), FFlagLuaAppIedpFixPlayButton (val), InExperienceDetailsPromptPlayButton (val), Text (val)
    -- upvalues: DataHydration (val), Button (val), IconName (val), ButtonVariant (val), Skeleton (val), Radius (val)
    -- types: a1: table
    local v1
    local v2 = useTokens()
    local v3 = useLocalization({
        playButtonUnavailable = "Feature.ExperienceDetails.PlayButtonText.Unavailable",
        playabilityError = if not a1.playability then
            nil
        else
            if a1.playability.isPlayable then
                nil
            else
                if not a1.playability.playabilityStatus then
                    nil
                else
                    LaunchErrorLocalizationKeys[a1.playability.playabilityStatus],
    })
    local createElement = React.createElement
    local Actions = Sheet.Actions
    local v4 = {}
    local createElement_2 = React.createElement

    if FFlagLuaAppIedpFixPlayButton then
        v1 = {
            PlayButton = React.createElement(
                InExperienceDetailsPromptPlayButton,
                {
                    playability = a1.playability,
                    onJoin = a1.onJoin,
                    rootPlaceId = a1.rootPlaceId,
                    playabilityRetrievalStatus = a1.playabilityRetrievalStatus,
                    playButtonUnavailableText = v3.playButtonUnavailable,
                }
            ),
        }
        v1.Text = if not a1.playability
            or a1.playability.isPlayable or not v3.playabilityError then
            nil
        else
            React.createElement(
                Text,
                {
                    LayoutOrder = 2,
                    tag = "text-body-small content-default text-truncate-split auto-xy",
                    Text = v3.playabilityError,
                }
            )
    elseif a1.playability then
        v1 = {}
        local createElement_7 = React.createElement
        local v5 = {
            LayoutOrder = 1,
            width = UDim.new(1, 0),
            text = if not a1.playability.isPlayable then v3.playButtonUnavailable else nil,
        }
        local PlayLarge = if not a1.playability.isPlayable then
            IconName.CircleSlash
        else
            IconName.PlayLarge
        v5.icon = PlayLarge
        local Emphasis = if not a1.playability.isPlayable then
            ButtonVariant.Standard
        else
            ButtonVariant.Emphasis
        v5.variant = Emphasis
        v5.onActivated = a1.onJoin
        v5.isDisabled = not a1.playability.isPlayable
        v1.PlayButton = createElement_7(Button, v5)
        v1.Text = if a1.playability.isPlayable or not v3.playabilityError then
            nil
        else
            React.createElement(
                Text,
                {
                    LayoutOrder = 2,
                    tag = "text-body-small content-default text-truncate-split auto-xy",
                    Text = v3.playabilityError,
                }
            )
    else
        v1 = {}
        local v6 = if a1.playabilityRetrievalStatus ~= DataHydration.DataStatus.Failed then
            React.createElement(
                Skeleton,
                {
                    LayoutOrder = 1,
                    Size = UDim2.new(1, 0, 0, v2.Size.Size_1000),
                    radius = Radius.Medium,
                }
            )
        else
            React.createElement(
                Button,
                {
                    LayoutOrder = 1,
                    width = UDim.new(1, 0),
                    icon = IconName.PlayLarge,
                    variant = ButtonVariant.Emphasis,
                    onActivated = a1.onJoin,
                }
            )
        v1.PlayButton = v6
    end

    v4.View = createElement_2(
        View,
        {tag = "col gap-small size-full-0 auto-y"},
        v1
    )

    return createElement(Actions, nil, v4)
end