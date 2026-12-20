-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.PlayButton.DisabledPlaytestTooltip
-- Decompile time: 1.72 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local LocalizationStrings = require(BuildExperience.LocalizationStrings)
local EducationalTooltip = Foundation.EducationalTooltip
local PopoverAlign = Foundation.Enums.PopoverAlign
local PopoverSide = Foundation.Enums.PopoverSide

return function(a1)
    -- Line: 21
    -- upvalues: useLocalization (val), LocalizationStrings (val), React (val), EducationalTooltip (val)
    -- upvalues: PopoverAlign (val), PopoverSide (val)
    -- types: a1: table
    local v1 = useLocalization({
        text = LocalizationStrings.PLAYTEST_DISABLED_TOOLTIP,
        title = LocalizationStrings.PLAYTEST_TITLE,
    })
    return React.createElement(
        EducationalTooltip,
        {
            hasActions = false,
            hasSecondaryButtons = false,
            showSteps = false,
            testId = "build-disabled-playtest-tooltip",
            LayoutOrder = a1.LayoutOrder,
            align = PopoverAlign.End,
            isOpen = a1.isOpen,
            onPressedOutside = a1.onPressedOutside,
            side = PopoverSide.Bottom,
            text = v1.text,
            title = v1.title,
        },
        a1.children
    )
end