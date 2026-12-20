-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.ChatSheet.AssistantBuild
-- Decompile time: 7.82 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local FFlagBuildExperienceInGameShell = require(Parent.SharedFlags).FFlagBuildExperienceInGameShell
local FFlagBuildExperienceInGameShellComposer = require(Parent.SharedFlags).FFlagBuildExperienceInGameShellComposer
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local LocalizationStrings = require(BuildExperience.LocalizationStrings)
local GetAssistantBuildStore = require(BuildExperience.Stores.GetAssistantBuildStore)
local GetPlayButtonStore = require(BuildExperience.Stores.GetPlayButtonStore)
local EducationalTooltip = Foundation.EducationalTooltip
local IconButton = Foundation.IconButton
local IconName = Foundation.Enums.IconName
local InputSize = Foundation.Enums.InputSize
local PopoverAlign = Foundation.Enums.PopoverAlign
local PopoverSide = Foundation.Enums.PopoverSide
local View = Foundation.View

return React.memo(function(a1)
    -- Line: 31
    -- upvalues: useLocalization (val), LocalizationStrings (val), GetAssistantBuildStore (val)
    -- upvalues: GetPlayButtonStore (val), SignalsReact (val), FFlagBuildExperienceInGameShell (val), React (val)
    -- upvalues: IconButton (val), FFlagBuildExperienceInGameShellComposer (val), IconName (val), Foundation (val)
    -- upvalues: InputSize (val), View (val), EducationalTooltip (val), PopoverAlign (val), PopoverSide (val)
    -- types: a1: table
    local TwoArrowsFromCenter
    local v1 = useLocalization({
        disabledTitle = LocalizationStrings.CHAT_ASSISTANT_DISABLED,
        portraitRequired = LocalizationStrings.CHAT_PORTRAIT_REQUIRED,
    })
    local u9 = GetAssistantBuildStore()
    local u11 = GetPlayButtonStore()
    local u15 = SignalsReact.useSignalState(u9.getIsDisabled)
    local u19 = SignalsReact.useSignalState(u9.getIsDisabledTooltipOpen)
    local v2 = if not FFlagBuildExperienceInGameShell then
        nil
    else
        SignalsReact.useSignalState(u9.getIsOverlayVisible)
    local v3 = {u9, u15, u19, u11}
    local v4 = React.useCallback(
        function() -- Line: 43; upvalues: u15 (val), u9 (val), u19 (val), u11 (val)
            if u15 then
                u9.setIsDisabledTooltipOpen(not u19)
                return
            end

            u9.setIsDisabledTooltipOpen(false)
            u11.setIsActive(true)
        end,
        v3
    )
    local v5 = {u9}
    local v6 = React.useCallback(
        function() -- Line: 51; upvalues: u9 (val)
            u9.setIsDisabledTooltipOpen(false)
        end,
        v5
    )
    local v7 = {u9, u15, u11}

    React.useEffect(
        function() -- Line: 55; upvalues: u15 (val), u11 (val), u9 (val)
            if u15 then
                u11.setIsActive(false)
                return
            end

            u9.setIsDisabledTooltipOpen(false)
        end,
        v7
    )

    local createElement = React.createElement
    v7 = {isCircular = true, testId = "build-header-play-button"}

    if not FFlagBuildExperienceInGameShellComposer then
        TwoArrowsFromCenter = if not FFlagBuildExperienceInGameShell then
            IconName.Nebula
        else
            if not v2 then IconName.TwoArrowsToCenter else IconName.TwoArrowsFromCenter
    else
        TwoArrowsFromCenter = {name = IconName.Nebula}
        local Filled = if not v2 then
            Foundation.Enums.IconVariant.Regular
        else
            Foundation.Enums.IconVariant.Filled
        TwoArrowsFromCenter.variant = Filled
    end

    v7.icon = TwoArrowsFromCenter
    v7.variant = a1.variant
    v7.size = InputSize.Medium
    v7.isDisabled = u15
    v7.onActivated = if not FFlagBuildExperienceInGameShell then v4 else u9.activate
    v3 = createElement(IconButton, v7)

    return React.createElement(
        View,
        {
            tag = "auto-xy",
            LayoutOrder = a1.layoutOrder,
            testId = a1.testId or "assistant-build",
        },
        {
            Tooltip = if not u15 then
                nil
            else
                React.createElement(
                    EducationalTooltip,
                    {
                        testId = "build-assistant-disabled-tooltip",
                        align = PopoverAlign.Start,
                        isOpen = u19,
                        onPressedOutside = v6,
                        side = PopoverSide.Bottom,
                        text = v1.portraitRequired,
                        title = v1.disabledTitle,
                    },
                    {
                        Button = React.createElement(
                            View,
                            {
                                tag = "auto-xy",
                                testId = "build-header-play-button-disabled",
                                onActivated = if not FFlagBuildExperienceInGameShell then v4 else u9.activate,
                            },
                            {Button = v3}
                        ),
                    }
                ),
            Button = if u15 then nil else v3,
        }
    )
end)