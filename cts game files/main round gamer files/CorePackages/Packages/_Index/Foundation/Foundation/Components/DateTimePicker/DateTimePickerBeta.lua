-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.DateTimePicker.DateTimePickerBeta
-- Decompile time: 3.86 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local BuilderIcons = require(Parent.BuilderIcons)
local React = require(Parent.React)
local Icon = BuilderIcons.Icon
local DateTimePickerCalendarContent = require(script.Parent.DateTimePickerCalendarContent)
local DateTimePickerPanel = require(script.Parent.DateTimePickerPanel)

require(script.Parent.DateTimePickerProps)

local useDateTimePickerState = require(script.Parent.useDateTimePickerState)
local DateTimePickerVariant = require(Foundation.Enums.DateTimePickerVariant)
local InputSize = require(Foundation.Enums.InputSize)
local Popover = require(Foundation.Components.Popover)
local PopoverAlign = require(Foundation.Enums.PopoverAlign)
local PopoverSide = require(Foundation.Enums.PopoverSide)
local TextInput = require(Foundation.Components.TextInput)
local Translator = require(Foundation.Utility.Localization.Translator)
local useTokens = require(Foundation.Providers.Style.useTokens)
local withCommonProps = require(Foundation.Utility.withCommonProps)
local withDefaults = require(Foundation.Utility.withDefaults)
local u75 = {testId = "--foundation-date-time-picker", variant = DateTimePickerVariant.Single}

return React.memo(function(a1)
    -- Line: 32
    -- upvalues: withDefaults (val), u75 (val), useTokens (val), DateTimePickerVariant (val)
    -- upvalues: useDateTimePickerState (val), React (val), Popover (val), TextInput (val), withCommonProps (val)
    -- upvalues: Icon (val), Translator (val), InputSize (val), PopoverAlign (val), PopoverSide (val)
    -- upvalues: DateTimePickerPanel (val), DateTimePickerCalendarContent (val)
    local v1 = withDefaults(a1, u75)
    local v2 = useTokens()
    local variant = v1.variant or DateTimePickerVariant.Single
    local v3 = variant == DateTimePickerVariant.DualWithPresets
    local v4 = variant == DateTimePickerVariant.SingleWithTime
    local v5 = v3 or v4
    local v6 = useDateTimePickerState(v1)
    local createElement = React.createElement
    local Root = Popover.Root
    local v7 = {isOpen = v6.isOpen, testId = v1.testId}
    local v8 = {}
    local createElement_2 = React.createElement
    local v9 = {
        key = "date-input",
        hasError = v1.hasError,
        hint = v1.hint,
        iconTrailing = {name = Icon.Calendar, onActivated = v6.showDateTimePicker},
        isDisabled = v1.isDisabled,
        isRequired = v1.isRequired,
        label = v1.label,
        onChanged = v6.updateInputText,
        onFocusGained = v6.onFocusGained,
        onFocusLost = v6.onFocusLost,
    }
    local placeholder = v1.placeholder or Translator:FormatByKey("CommonUI.Controls.Label.SelectDate")
    v9.placeholder = placeholder
    v9.ref = v6.textInputRef
    v9.selectableDateRange = v1.selectableDateRange
    v9.size = InputSize.Medium
    v9.testId = ("%*--text-input"):format(v1.testId)
    v9.text = v6.inputText
    v9.width = v1.width
    v8.DateInput = createElement_2(TextInput, withCommonProps(v1, v9))
    v8.Anchor = React.createElement(
        Popover.Anchor,
        {anchorRef = v6.textInputRef}
    )
    local createElement_4 = React.createElement
    local Content = Popover.Content
    local v10 = {
        hasArrow = false,
        align = PopoverAlign.Start,
        onPressedOutside = v6.closeDateTimePicker,
        selection = v1.selection,
        selectionGroup = v1.selectionGroup,
    }
    v10.side = {
        offset = v2.Stroke.Standard + v2.Padding.Small,
        position = PopoverSide.Bottom,
    }
    v8.PopoverContent = createElement_4(
        Content,
        v10,
        v6.isOpen
            and React.createElement(
                DateTimePickerPanel,
                {
                    isApplyButtonDisabled = v6.isApplyButtonDisabled,
                    isResetButtonDisabled = v6.isResetButtonDisabled,
                    isSectioned = v5,
                    onApply = v6.onApply,
                    onCancel = v6.onCancel,
                    onReset = if not v5 then nil else v6.onReset,
                    sectionedLayout = if not v3 then if not v4 then nil else "singleWithTime" else "dual",
                    showReset = v5,
                    testId = v1.testId,
                },
                React.createElement(
                    DateTimePickerCalendarContent,
                    {
                        onDayActivated = v6.onDayActivated,
                        onPresetSelected = v6.onPresetSelected,
                        onSelectedDatesChanged = v6.onSelectedDatesChanged,
                        referenceDate = v1.referenceDate,
                        selectableDateRange = v1.selectableDateRange,
                        selectedDates = v6.selectedDates,
                        testId = v1.testId,
                        variant = variant,
                        viewAnchorDate = v6.viewAnchorDate,
                    }
                )
            )
    )

    return createElement(Root, v7, v8)
end)