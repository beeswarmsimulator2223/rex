-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.ChatSheet.InGameBuildShellComposer
-- Decompile time: 11.99 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local FFlagBuildExperienceComposerDictation = require(BuildExperience.Flags.FFlagBuildExperienceComposerDictation)
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local FFlagBuildExperienceInGameShellComposerRoundButtons = require(BuildExperience.Flags.FFlagBuildExperienceInGameShellComposerRoundButtons)
local PromptQueuePanel = require(BuildExperience.Components.Chat.PromptQueuePanel)

require(BuildExperience.PromptQueue.PromptQueueUiTypes)

local Chip = Foundation.Chip
local IconButton = Foundation.IconButton
local Text = Foundation.Text
local View = Foundation.View
local ButtonVariant = Foundation.Enums.ButtonVariant
local ChipSize = Foundation.Enums.ChipSize
local ChipVariant = Foundation.Enums.ChipVariant
local IconName = Foundation.Enums.IconName
local InputSize = Foundation.Enums.InputSize
local StateLayerAffordance = Foundation.Enums.StateLayerAffordance

local function noop() -- Line: 42
end

return function(a1)
    -- Line: 45
    -- upvalues: React (val), View (val), PromptQueuePanel (val), Chip (val), IconName (val), ChipSize (val)
    -- upvalues: ChipVariant (val), StateLayerAffordance (val)
    -- upvalues: FFlagBuildExperienceInGameShellComposerRoundButtons (val), IconButton (val), InputSize (val)
    -- upvalues: ButtonVariant (val), Text (val), noop (val), FFlagBuildExperienceComposerDictation (val)
    -- types: a1: table
    local v1, v2
    local v3 = string.match(if a1.draftText == nil then "" else string.gsub(a1.draftText, "%s+", " "), "%S")
        ~= nil
    local v4 = a1.attachmentCount or 0
    local testIdPrefix = a1.testIdPrefix
    local createElement = React.createElement
    local v5 = {
        tag = "col align-x-center gap-small size-full-0 auto-y",
        testId = ("%*-composer-container"):format(testIdPrefix),
    }
    local v6 = {
        PromptQueue = if a1.promptQueue == nil then
            nil
        else
            if #a1.promptQueue.items > 0 then
                React.createElement(
                    PromptQueuePanel,
                    {LayoutOrder = 0, opensUpward = true, promptQueue = a1.promptQueue}
                )
            else
                if a1.promptQueue.isDispatching ~= true then
                    nil
                else
                    React.createElement(
                        PromptQueuePanel,
                        {LayoutOrder = 0, opensUpward = true, promptQueue = a1.promptQueue}
                    ),
    }
    v6.AttachmentCount = if not (v4 > 0) then
        nil
    else
        React.createElement(
            Chip,
            {
                LayoutOrder = 1,
                leading = IconName.Image,
                onActivated = a1.onActivated,
                size = ChipSize.Small,
                text = a1.attachmentCountText or "",
                variant = ChipVariant.Standard,
                testId = ("%*-attachment-count"):format(testIdPrefix),
            }
        )
    local createElement_4 = React.createElement
    local v7 = {LayoutOrder = 2, onActivated = a1.onActivated}
    v7.stateLayer = {affordance = StateLayerAffordance.None}
    v7.tag = {
        ["row align-y-center gap-xsmall size-full-0 auto-y stroke-default radius-circle bg-shift-100"] = true,
        ["padding-small"] = FFlagBuildExperienceInGameShellComposerRoundButtons,
        ["padding-xsmall"] = not FFlagBuildExperienceInGameShellComposerRoundButtons,
    }
    v7.testId = ("%*-composer"):format(testIdPrefix)
    local v8 = {}
    local createElement_5 = React.createElement
    local v9 = {LayoutOrder = 1}
    local PlusSmall = if not FFlagBuildExperienceInGameShellComposerRoundButtons then
        IconName.PlusLarge
    else
        IconName.PlusSmall
    v9.icon = PlusSmall
    v9.isCircular = if not FFlagBuildExperienceInGameShellComposerRoundButtons then nil else true
    v9.onActivated = a1.onActivated
    v9.size = InputSize.Small
    v9.testId = ("%*-composer-add"):format(testIdPrefix)
    local Standard = if not FFlagBuildExperienceInGameShellComposerRoundButtons then
        ButtonVariant.Utility
    else
        ButtonVariant.Standard
    v9.variant = Standard
    v8.Add = createElement_5(IconButton, v9)
    local createElement_6 = React.createElement
    v9 = {
        LayoutOrder = 2,
        Text = if not v3 then a1.placeholder else v1,
        tag = {
            ["fill auto-y text-body-large text-align-x-left text-truncate-end"] = true,
            ["content-default"] = v3,
            ["content-muted"] = not v3,
        },
        testId = ("%*-composer-draft"):format(testIdPrefix),
    }
    v8.Draft = createElement_6(Text, v9)

    if a1.showAttachTools == false then
        v2 = nil
    else
        local createElement_7 = React.createElement
        v9 = {
            LayoutOrder = 3,
            icon = IconName.CursorStars,
            isCircular = if not FFlagBuildExperienceInGameShellComposerRoundButtons then nil else true,
            isDisabled = a1.isAttachingDisabled,
        }
        local onSelectionActivated = a1.onSelectionActivated or noop
        v9.onActivated = onSelectionActivated
        v9.size = InputSize.Small
        v9.testId = ("%*-select"):format(testIdPrefix)
        v9.variant = ButtonVariant.Utility
        v2 = createElement_7(IconButton, v9)
    end

    v8.Select = v2

    if a1.showAttachTools == false then
        v2 = nil
    else
        local createElement_8 = React.createElement
        v9 = {
            LayoutOrder = 4,
            icon = IconName.FrameCameraCenter,
            isCircular = if not FFlagBuildExperienceInGameShellComposerRoundButtons then nil else true,
            isDisabled = a1.isAttachingDisabled,
        }
        local onCaptureActivated = a1.onCaptureActivated or noop
        v9.onActivated = onCaptureActivated
        v9.size = InputSize.Small
        v9.testId = ("%*-capture"):format(testIdPrefix)
        v9.variant = ButtonVariant.Utility
        v2 = createElement_8(IconButton, v9)
    end

    v8.Capture = v2
    v8.Dictation = if not FFlagBuildExperienceComposerDictation or a1.onDictationActivated == nil then
        nil
    else
        React.createElement(
            IconButton,
            {
                LayoutOrder = 5,
                icon = IconName.Microphone,
                isCircular = if not FFlagBuildExperienceInGameShellComposerRoundButtons then nil else true,
                isDisabled = a1.isAttachingDisabled,
                onActivated = a1.onDictationActivated,
                size = InputSize.Small,
                testId = ("%*-dictation"):format(testIdPrefix),
                variant = ButtonVariant.Utility,
            }
        )
    v6.Composer = createElement_4(View, v7, v8)

    return createElement(View, v5, v6)
end