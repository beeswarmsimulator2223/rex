-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Comments.Composer.CommentsComposerView
-- Decompile time: 5.97 ms

local Parent = script:FindFirstAncestor("Moments").Parent
local Composer = require(Parent.AppBlox.Composer)
local Foundation = require(Parent.Foundation)
local Localization = require(Parent.Localization)
local React = require(Parent.React)
local useLocalization = Localization.Hooks.useLocalization
local ButtonVariant = Foundation.Enums.ButtonVariant
local IconName = Foundation.Enums.IconName
local InputSize = Foundation.Enums.InputSize
local StateLayerAffordance = Foundation.Enums.StateLayerAffordance
local u29 = {placeholder = "Feature.Moments.Label.WriteComment"}

return function(a1)
    -- Line: 29
    -- upvalues: useLocalization (val), u29 (val), React (val), Composer (val), InputSize (val), Foundation (val)
    -- upvalues: StateLayerAffordance (val), IconName (val), ButtonVariant (val)
    -- types: a1: table
    local v1 = useLocalization(u29)
    local createElement = React.createElement
    local v2 = {
        minLines = 1,
        maxLines = 5,
        label = "",
        testId = "moments-comments-composer",
        width = UDim.new(1, 0),
        size = InputSize.Medium,
        placeholder = v1.placeholder,
        text = a1.text,
        hint = a1.errorMessage,
        hasError = a1.errorMessage ~= nil,
        isDisabled = a1.isInputDisabled,
        onChanged = a1.onTextChanged,
        onReturnPressed = a1.onSubmit,
    }
    local createElement_2 = React.createElement
    local View = Foundation.View
    local v3 = {}
    local createElement_3 = React.createElement
    local View_2 = Foundation.View
    local v4 = {
        tag = "position-center-center anchor-center-center size-1000-1000",
        testId = "moments-comments-composer-submit-hit-area",
        isDisabled = not a1.isSubmitEnabled,
        onActivated = a1.onSubmit,
        selection = {Selectable = false},
        stateLayer = {affordance = StateLayerAffordance.None},
    }
    local v5 = {}
    local createElement_4 = React.createElement
    local IconButton = Foundation.IconButton
    local v6 = {
        isCircular = true,
        testId = "moments-comments-composer-submit",
        icon = IconName.ArrowMediumUp,
    }
    local Emphasis = if not a1.isSubmitEnabled then
        ButtonVariant.Standard
    else
        ButtonVariant.Emphasis
    v6.variant = Emphasis
    v6.size = InputSize.XSmall
    v6.isDisabled = not a1.isSubmitEnabled
    v6.onActivated = a1.onSubmit
    v6.AnchorPoint = Vector2.new(0.5, 0.5)
    v6.Position = UDim2.fromScale(0.5, 0.5)
    v5.SubmitButton = createElement_4(IconButton, v6)
    v3.SubmitHitArea = createElement_3(View_2, v4, v5)
    v2.trailingElement = createElement_2(
        View,
        {tag = "size-800-1000"},
        v3
    )

    return createElement(Composer, v2)
end