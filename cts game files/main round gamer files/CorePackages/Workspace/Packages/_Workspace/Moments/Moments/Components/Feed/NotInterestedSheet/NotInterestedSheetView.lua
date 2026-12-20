-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Feed.NotInterestedSheet.NotInterestedSheetView
-- Decompile time: 8.27 ms

local Parent = script:FindFirstAncestor("Moments").Parent
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
local Foundation = require(Parent.Foundation)
local InputHandlers = require(Parent.InputHandlers)
local Localization = require(Parent.Localization)
local React = require(Parent.React)

require(Parent.ReactFocusNavigation)
require(script.Parent.useNotInterestedSheetViewModel)

local Button = Foundation.Button
local Sheet = Foundation.Sheet
local Text = Foundation.Text
local TextArea = Foundation.TextArea
local View = Foundation.View
local ButtonVariant = Foundation.Enums.ButtonVariant
local FillBehavior = Foundation.Enums.FillBehavior
local useLocalization = Localization.Hooks.useLocalization
local FocusNavigationEventNameEnum = FocusNavigationUtils.FocusNavigationEventNameEnum
local u41 = {}
u41[Enum.KeyCode.ButtonB] = FocusNavigationEventNameEnum.NavigateBack
u41[Enum.KeyCode.Escape] = FocusNavigationEventNameEnum.NavigateBack
local u46 = {"irrelevant", "boring", "offensive", "misleading", "other"}
local u52 = {
    title = "Feature.Moments.Title.NotInterested",
    irrelevant = "Feature.Moments.Label.NotInterested.Irrelevant",
    boring = "Feature.Moments.Label.NotInterested.Boring",
    offensive = "Feature.Moments.Label.NotInterested.Offensive",
    misleading = "Feature.Moments.Label.NotInterested.Misleading",
    other = "Feature.Moments.Label.NotInterested.Other",
    otherTitle = "Feature.Moments.Title.NotInterested.TellUsMore",
    otherPlaceholder = "Feature.Moments.Placeholder.NotInterested.TellUsMore",
    submit = "Feature.Moments.Action.Submit",
}

local function FeedbackInput(a1) -- Line: 59; upvalues: React (val), View (val), TextArea (val); types: a1: table
    local u4 = React.useRef(nil)
    React.useEffect(
        function() -- Line: 62; upvalues: u4 (val)
            local current = u4.current

            if current ~= nil then
                current.focus()
            end
        end,
        {}
    )

    return React.createElement(
        View,
        {tag = "size-full-0 auto-y padding-top-xsmall"},
        {
            TextArea = React.createElement(
                TextArea,
                {
                    label = "",
                    numLines = 4,
                    testId = "moments-not-interested-other-textarea",
                    placeholder = a1.placeholder,
                    text = a1.text,
                    onChanged = a1.onChanged,
                    width = UDim.new(1, 0),
                    textBoxRef = u4,
                }
            ),
        }
    )
end

return React.memo(function(a1)
    -- Line: 89
    -- upvalues: useLocalization (val), u52 (val), React (val), FocusNavigationEventNameEnum (val), InputHandlers (val)
    -- upvalues: FocusNavigationUtils (val), u41 (val), u46 (val), View (val), Text (val), Sheet (val)
    -- upvalues: FeedbackInput (val), Button (val), ButtonVariant (val), FillBehavior (val)
    local v1 = useLocalization(u52)
    local showOtherFeedback = a1.showOtherFeedback
    local onClose = a1.onClose
    local v2 = {onClose}
    local v3 = FocusNavigationUtils.useFocusRoot({
        isAutoFocusRoot = true,
        surfaceIdentifier = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum.PopUp,
        eventMap = u41,
        eventHandlers = React.useMemo(
            function()
                -- Line: 93
                -- upvalues: FocusNavigationEventNameEnum (upval), InputHandlers (upval), onClose (val)
                local v1 = {}
                v1[FocusNavigationEventNameEnum.NavigateBack] = {
                    handler = InputHandlers.onRelease(function(a1) -- Line: 96; upvalues: onClose (upval)
                        onClose()
                        a1:cancel()
                    end),
                }

                return v1
            end,
            v2
        ),
    })
    v2 = {}

    if not showOtherFeedback then
        local v4 = #u46

        for i = 1, v4 do
            local u29 = u46[i]
            v2[u29] = (React.createElement(
                View,
                {
                    tag = "row align-y-center size-full-0 auto-y padding-medium radius-medium",
                    LayoutOrder = i,
                    onActivated = function() -- Line: 117; upvalues: a1 (val), u29 (val)
                        a1.onSelectOption(u29)
                    end,
                    testId = ("moments-not-interested-option-%*"):format(u29),
                },
                {
                    Label = React.createElement(
                        Text,
                        {tag = "auto-xy text-body-large content-emphasis", Text = v1[u29]}
                    ),
                }
            ))
        end
    end

    local createElement_3 = React.createElement
    local Root = Sheet.Root
    local v5 = {}
    local createElement_4 = React.createElement
    local Header = Sheet.Header
    local v6 = {}
    local createElement_5 = React.createElement
    local v7 = {tag = "auto-xy text-heading-small content-emphasis"}
    local otherTitle = if not showOtherFeedback then v1.title else v1.otherTitle
    v7.Text = otherTitle
    v6.Title = createElement_5(Text, v7)
    v5.Header = createElement_4(Header, nil, v6)
    v5.Content = React.createElement(
        Sheet.Content,
        nil,
        {
            FeedbackInput = if not showOtherFeedback then
                nil
            else
                React.createElement(
                    FeedbackInput,
                    {
                        text = a1.otherText,
                        onChanged = a1.onOtherTextChanged,
                        placeholder = v1.otherPlaceholder,
                    }
                ),
            OptionsList = if showOtherFeedback then
                nil
            else
                React.createElement(
                    View,
                    {tag = "col gap-small size-full-0 auto-y padding-bottom-large"},
                    v2
                ),
        }
    )
    v5.Actions = if not showOtherFeedback then
        nil
    else
        React.createElement(
            Sheet.Actions,
            nil,
            {
                SubmitButton = React.createElement(
                    Button,
                    {
                        testId = "moments-not-interested-other-submit",
                        text = v1.submit,
                        variant = ButtonVariant.Emphasis,
                        fillBehavior = FillBehavior.Fill,
                        onActivated = a1.onSubmitOther,
                    }
                ),
            }
        )

    return createElement_3(
        Root,
        {
            isOpen = true,
            testId = "moments-not-interested-options-sheet",
            onClose = onClose,
            ref = v3,
        },
        v5
    )
end)