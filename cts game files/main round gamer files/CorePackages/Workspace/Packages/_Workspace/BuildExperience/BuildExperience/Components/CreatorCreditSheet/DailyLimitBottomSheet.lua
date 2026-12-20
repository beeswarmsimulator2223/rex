-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.CreatorCreditSheet.DailyLimitBottomSheet
-- Decompile time: 27.87 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local LocalizationService = game:GetService("LocalizationService")
local Foundation = require(Parent.Foundation)
local NumberLocalization = require(Parent.Localization).NumberLocalization
local React = require(Parent.React)
local SharedFlags = require(Parent.SharedFlags)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local LocalizationStrings = require(BuildExperience.LocalizationStrings)
local GetFFlagLuaAppEnableOpenTypeSupport = SharedFlags.GetFFlagLuaAppEnableOpenTypeSupport
local Button = Foundation.Button
local Chip = Foundation.Chip
local Icon = Foundation.Icon
local IconButton = Foundation.IconButton
local Text = Foundation.Text
local View = Foundation.View
local Sheet = Foundation.Sheet
local ButtonVariant = Foundation.Enums.ButtonVariant
local ChipSize = Foundation.Enums.ChipSize
local ChipVariant = Foundation.Enums.ChipVariant
local FillBehavior = Foundation.Enums.FillBehavior
local IconName = Foundation.Enums.IconName
local IconSize = Foundation.Enums.IconSize
local InputSize = Foundation.Enums.InputSize
local u54 = {2000, 5000}

local function formatNumber(a1)
    -- Line: 85
    -- upvalues: NumberLocalization (val), LocalizationService (val)
    -- types: a1: number
    return NumberLocalization.localize(string.format("%.0f", (math.floor(a1))), LocalizationService.RobloxLocaleId)
end

local function DailyLimitBottomSheetContent(a1)
    -- Line: 89
    -- upvalues: useLocalization (val), LocalizationStrings (val), NumberLocalization (val), LocalizationService (val)
    -- upvalues: React (val), Chip (val), IconName (val), ChipVariant (val), ChipSize (val), u54 (val), Sheet (val)
    -- upvalues: Text (val), View (val), IconButton (val), ButtonVariant (val), InputSize (val), Icon (val)
    -- upvalues: IconSize (val), GetFFlagLuaAppEnableOpenTypeSupport (val), Button (val), FillBehavior (val)
    -- types: a1: table
    local v1, v2
    local u2 = a1.additionalUsed or 0
    local v3 = useLocalization({
        belowSpend = {
            LocalizationStrings.CREATOR_CREDIT_LIMIT_BELOW_SPEND,
            ALREADY_SPENT = NumberLocalization.localize(string.format("%.0f", (math.floor(u2))), LocalizationService.RobloxLocaleId),
        },
        confirm = LocalizationStrings.CREATOR_CREDIT_LIMIT_SHEET_CONFIRM,
        noLimit = LocalizationStrings.CREATOR_CREDIT_LIMIT_SHEET_NO_LIMIT,
        saveError = LocalizationStrings.CREATOR_CREDIT_SETTINGS_SAVE_ERROR,
        title = LocalizationStrings.CREATOR_CREDIT_LIMIT_SHEET_TITLE,
    })
    local belowSpend = v3.belowSpend
    local confirm = v3.confirm
    local noLimit = v3.noLimit
    local saveError = v3.saveError
    local title = v3.title
    local v4 = a1.testId or "creator-credit-limit-sheet"
    local v5 = math.max(a1.initialValue or 500, 100)
    local v6 = a1.isSaving == true
    local u47, u48 = React.useState(v5)
    local u57, u58 = React.useState(a1.initialIsNoLimit == true)
    local v7 = React.useCallback(
        function() -- Line: 114; upvalues: u58 (val), u48 (val)
            u58(false)

            u48(function(a1) -- Line: 116
                return (math.max(a1 - 500, 100))
            end)
        end,
        {}
    )
    local v8 = React.useCallback(
        function() -- Line: 121; upvalues: u58 (val), u48 (val)
            u58(false)

            u48(function(a1) -- Line: 123
                return a1 + 500
            end)
        end,
        {}
    )
    local u74 = React.useCallback(
        function(a1) -- Line: 128; upvalues: u58 (val), u48 (val); types: a1: number
            u58(false)
            u48((math.max(a1, 100)))
        end,
        {}
    )
    local v9 = React.useCallback(
        function() -- Line: 133; upvalues: u58 (val)
            u58(true)
        end,
        {}
    )
    local v10 = not u57 and u47 < u2
    local v11 = if not v10 then if not a1.saveError then nil else saveError else belowSpend
    local useCallback_5 = React.useCallback
    local v12 = {u47, u2, u57, a1.onConfirm}
    local v13 = useCallback_5(
        function() -- Line: 142; upvalues: u57 (val), a1 (val), u47 (val), u2 (val)
            if u57 then
                a1.onConfirm(nil)
                return
            end

            if u47 < u2 then
                return
            end

            a1.onConfirm(u47)
        end,
        v12
    )
    local v14 = {
        NoLimit = React.createElement(
            Chip,
            {
                LayoutOrder = 1,
                text = noLimit,
                leading = IconName.CircleX,
                variant = ChipVariant.Standard,
                size = ChipSize.Medium,
                onActivated = v9,
                isDisabled = v6,
                testId = ("%*-preset-no-limit"):format(v4),
            }
        ),
    }

    for i, j in u54 do
        v1 = ("Preset%*"):format(j)
        v14[v1] = (React.createElement(
            Chip,
            {
                LayoutOrder = 1 + i,
                text = NumberLocalization.localize(string.format("%.0f", (math.floor(j))), LocalizationService.RobloxLocaleId),
                leading = IconName.Robux,
                variant = ChipVariant.Standard,
                size = ChipSize.Medium,
                onActivated = function() -- Line: 182; upvalues: u74 (val), j (val)
                    u74(j)
                end,
                isDisabled = v6,
                testId = ("%*-preset-%*"):format(v4, j),
            }
        ))
    end

    local createElement_2 = React.createElement
    local Root = Sheet.Root
    local v15 = {isOpen = true, preferCenterSheet = true, onClose = a1.onCancel}
    local v16 = {
        Header = React.createElement(
            Sheet.Header,
            {hasCloseAffordance = true},
            {
                Title = React.createElement(
                    Text,
                    {tag = "auto-xy text-heading-small content-emphasis", Text = title}
                ),
            }
        ),
    }
    local createElement_5 = React.createElement
    local Content = Sheet.Content
    local v17 = {}
    local createElement_6 = React.createElement
    local v18 = {}
    local createElement_7 = React.createElement
    local v19 = {
        Minus = React.createElement(
            IconButton,
            {
                LayoutOrder = 1,
                isCircular = true,
                icon = IconName.MinusSmall,
                variant = ButtonVariant.Utility,
                size = InputSize.Medium,
                onActivated = v7,
                isDisabled = v6 or u57 or u47 <= 100,
                testId = ("%*-decrement"):format(v4),
            }
        ),
    }
    local createElement_9 = React.createElement
    local v20 = {}
    local createElement_10 = React.createElement
    local v21 = {LayoutOrder = 1, tag = "auto-xy content-emphasis"}
    local CircleX = if not u57 then IconName.Robux else IconName.CircleX
    v21.name = CircleX
    v21.size = IconSize.Large
    v20.IconEl = createElement_10(Icon, v21)
    v20.Amount = React.createElement(
        Text,
        {
            LayoutOrder = 2,
            tag = "auto-xy text-heading-medium content-emphasis",
            Text = if not u57 then
                NumberLocalization.localize(string.format("%.0f", (math.floor(u47))), LocalizationService.RobloxLocaleId)
            else
                noLimit,
            OpenTypeFeatures = if not GetFFlagLuaAppEnableOpenTypeSupport() then nil else "tnum",
            testId = ("%*-value"):format(v4),
        }
    )
    v19.ValueDisplay = createElement_9(
        View,
        {LayoutOrder = 2, tag = "row align-y-center gap-small auto-xy"},
        v20
    )
    v19.Plus = React.createElement(
        IconButton,
        {
            LayoutOrder = 3,
            isCircular = true,
            icon = IconName.PlusSmall,
            variant = ButtonVariant.Utility,
            size = InputSize.Medium,
            onActivated = v8,
            isDisabled = v6 or u57,
            testId = ("%*-increment"):format(v4),
        }
    )
    v18.Stepper = createElement_7(
        View,
        {
            LayoutOrder = 1,
            tag = "row align-x-center align-y-center gap-large size-full-0 auto-y padding-y-medium",
        },
        v19
    )
    v18.Chips = React.createElement(
        View,
        {LayoutOrder = 2, tag = "row align-x-center align-y-center gap-small size-full-0 auto-y"},
        v14
    )

    if not v11 then
        v2 = nil
    else
        local createElement_13 = React.createElement
        local v22 = {
            LayoutOrder = 3,
            tag = "size-full-0 auto-y text-caption-medium text-wrap text-align-x-center content-system-alert",
            Text = v11,
        }
        v19 = if not v10 then ("%*-save-error"):format(v4) else ("%*-below-spend-error"):format(v4)
        v22.testId = v19
        v2 = createElement_13(Text, v22)
    end

    v18.Error = v2
    v17.Body = createElement_6(
        View,
        {tag = "col gap-large size-full-0 auto-y"},
        v18
    )
    v16.Content = createElement_5(Content, nil, v17)
    v16.Actions = React.createElement(
        Sheet.Actions,
        nil,
        {
            Confirm = React.createElement(
                Button,
                {
                    text = confirm,
                    size = InputSize.Large,
                    variant = ButtonVariant.Emphasis,
                    fillBehavior = FillBehavior.Fill,
                    onActivated = v13,
                    isDisabled = v6 or v10,
                    testId = ("%*-confirm"):format(v4),
                }
            ),
        }
    )

    return createElement_2(Root, v15, v16)
end

return function(a1) -- Line: 294; upvalues: React (val), DailyLimitBottomSheetContent (val); types: a1: table
    if not a1.isOpen then
        return nil
    end

    return React.createElement(DailyLimitBottomSheetContent, a1)
end