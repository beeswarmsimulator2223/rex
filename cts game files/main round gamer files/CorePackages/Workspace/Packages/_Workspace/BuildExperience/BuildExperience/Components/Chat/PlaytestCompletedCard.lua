-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Chat.PlaytestCompletedCard
-- Decompile time: 6.67 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local LocalizationStrings = require(BuildExperience.LocalizationStrings)
local ChatCardPriority = require(script.Parent.ChatCardEmphasis.ChatCardPriority)
local useChatCardEmphasis = require(script.Parent.ChatCardEmphasis.useChatCardEmphasis)
local FFlagBuildExperiencePlaytestCardPublishCta = require(BuildExperience.Flags.FFlagBuildExperiencePlaytestCardPublishCta)
local Button = Foundation.Button
local IconName = Foundation.Enums.IconName
local Text = Foundation.Text
local View = Foundation.View
local ButtonVariant = Foundation.Enums.ButtonVariant
local FillBehavior = Foundation.Enums.FillBehavior
local InputSize = Foundation.Enums.InputSize

return function(a1)
    -- Line: 36
    -- upvalues: useLocalization (val), LocalizationStrings (val), FFlagBuildExperiencePlaytestCardPublishCta (val)
    -- upvalues: useChatCardEmphasis (val), ChatCardPriority (val), React (val), View (val), Button (val)
    -- upvalues: IconName (val), InputSize (val), ButtonVariant (val), FillBehavior (val), Text (val)
    -- types: a1: table
    local v1, v2, v3, v4, v5
    local v6 = useLocalization({
        description = LocalizationStrings.CHAT_COMPLETED_GAME_CREATION_DESCRIPTION,
        playtest = LocalizationStrings.CHAT_PLAYTEST,
        publish = if not FFlagBuildExperiencePlaytestCardPublishCta then
            nil
        else
            LocalizationStrings.BUILD_MENU_PUBLISH,
        title = LocalizationStrings.CHAT_COMPLETED_GAME_CREATION_TITLE,
    })
    local v7 = a1.isLoading == true
    local v8 = useChatCardEmphasis(if not (a1.isPlaytestDisabled == true) then ChatCardPriority.PlaytestCompleted else nil)
    local onPublish = a1.onPublish

    if not FFlagBuildExperiencePlaytestCardPublishCta or onPublish == nil then
        local createElement_4 = React.createElement
        v5 = {
            LayoutOrder = 3,
            testId = "playtest-completed-card-playtest-button",
            text = v6.playtest,
            icon = IconName.PlaySmall,
            size = InputSize.Small,
        }
        local SoftEmphasis_2 = if v8 ~= false then
            ButtonVariant.Emphasis
        else
            ButtonVariant.SoftEmphasis
        v5.variant = SoftEmphasis_2
        v5.width = UDim.new(1, 0)
        v5.isLoading = v7
        v5.isDisabled = v3
        v5.onActivated = a1.onPlaytest
        v4 = createElement_4(Button, v5)
    else
        local createElement = React.createElement
        v1 = {}
        local createElement_2 = React.createElement
        v2 = {
            LayoutOrder = 1,
            testId = "playtest-completed-card-playtest-button",
            text = v6.playtest,
            icon = IconName.PlaySmall,
            size = InputSize.Small,
        }
        local SoftEmphasis = if v8 ~= false then
            ButtonVariant.Emphasis
        else
            ButtonVariant.SoftEmphasis
        v2.variant = SoftEmphasis
        v2.fillBehavior = FillBehavior.Fill
        v2.isLoading = v7
        v2.isDisabled = v3
        v2.onActivated = a1.onPlaytest
        v1.Playtest = createElement_2(Button, v2)
        v1.Publish = React.createElement(
            Button,
            {
                LayoutOrder = 2,
                testId = "playtest-completed-card-publish-button",
                text = v6.publish,
                size = InputSize.Small,
                variant = ButtonVariant.Standard,
                fillBehavior = FillBehavior.Fill,
                isDisabled = a1.isPublishDisabled == true,
                onActivated = onPublish,
            }
        )
        v4 = createElement(
            View,
            {
                LayoutOrder = 3,
                tag = "row gap-small size-full-0 auto-y",
                testId = "playtest-completed-card-actions",
            },
            v1
        )
    end

    local createElement_5 = React.createElement
    v5 = {
        tag = "col gap-medium size-full-0 auto-y padding-medium stroke-standard stroke-emphasis radius-medium clip",
        LayoutOrder = a1.LayoutOrder,
        testId = a1.testId or "playtest-completed-card",
    }
    v1 = {}
    local createElement_6 = React.createElement
    v2 = {
        LayoutOrder = 1,
        tag = "size-full-0 auto-y text-title-medium text-wrap text-align-x-left content-emphasis",
    }
    local title = a1.title or v6.title
    v2.Text = title
    v1.Title = createElement_6(Text, v2)
    local createElement_7 = React.createElement
    v2 = {
        LayoutOrder = 2,
        tag = "size-full-0 auto-y text-body-medium text-wrap text-align-x-left content-default",
    }
    local description = a1.description or v6.description
    v2.Text = description
    v1.Description = createElement_7(Text, v2)
    v1.Actions = v4

    return createElement_5(View, v5, v1)
end