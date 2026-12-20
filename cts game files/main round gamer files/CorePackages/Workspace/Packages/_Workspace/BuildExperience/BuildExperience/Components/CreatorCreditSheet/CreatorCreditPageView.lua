-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.CreatorCreditSheet.CreatorCreditPageView
-- Decompile time: 15.94 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local LocalizationService = game:GetService("LocalizationService")
local Foundation = require(Parent.Foundation)
local NumberLocalization = require(Parent.Localization).NumberLocalization
local React = require(Parent.React)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local LocalizationStrings = require(BuildExperience.LocalizationStrings)
local FFlagBuildExperienceFreeTrialResetPeriod = require(BuildExperience.Flags.FFlagBuildExperienceFreeTrialResetPeriod)
local Button = Foundation.Button
local Icon = Foundation.Icon
local Progress = Foundation.Progress
local Text = Foundation.Text
local Toggle = Foundation.Toggle
local View = Foundation.View
local ButtonVariant = Foundation.Enums.ButtonVariant
local IconName = Foundation.Enums.IconName
local IconSize = Foundation.Enums.IconSize
local InputSize = Foundation.Enums.InputSize
local ProgressShape = Foundation.Enums.ProgressShape
local ProgressSize = Foundation.Enums.ProgressSize

local function noop() -- Line: 29
end

local function clampPct(a1) -- Line: 54; types: a1: number
    if a1 < 0 then
        return 0
    end

    if a1 > 100 then
        return 100
    end

    return a1
end

local function formatNumber(a1)
    -- Line: 63
    -- upvalues: NumberLocalization (val), LocalizationService (val)
    -- types: a1: number
    return NumberLocalization.localize(string.format("%.0f", (math.floor(a1))), LocalizationService.RobloxLocaleId)
end

local function FreeUsageCard(a1)
    -- Line: 67
    -- upvalues: useLocalization (val), LocalizationStrings (val), FFlagBuildExperienceFreeTrialResetPeriod (val)
    -- upvalues: React (val), View (val), Text (val), Progress (val), ProgressShape (val), ProgressSize (val)
    -- types: a1: table
    local resetHours, v1
    local pctUsed = a1.pctUsed
    local v2 = useLocalization({
        caption = LocalizationStrings.CREATOR_CREDIT_FREE_USAGE_CAPTION,
        captionWeekly = LocalizationStrings.CREATOR_CREDIT_FREE_USAGE_CAPTION_WEEKLY,
        captionMonthly = LocalizationStrings.CREATOR_CREDIT_FREE_USAGE_CAPTION_MONTHLY,
        label = LocalizationStrings.CREATOR_CREDIT_FREE_USAGE_LABEL,
        percentUsed = {
            LocalizationStrings.CREATOR_CREDIT_PERCENT_USED,
            PERCENT = math.floor((if not (pctUsed < 0) then if not (pctUsed > 100) then pctUsed else 100 else 0) + 0.5),
        },
        resetHours = if a1.resetHours == 1 then
            LocalizationStrings.CREATOR_CREDIT_RESET_ONE_HOUR
        else
            if a1.resetHours == nil then
                nil
            else
                {LocalizationStrings.CREATOR_CREDIT_RESET_HOURS, HOURS = a1.resetHours},
    })
    local label = v2.label
    local percentUsed = v2.percentUsed

    if not FFlagBuildExperienceFreeTrialResetPeriod then
        local caption = v2.caption
        resetHours = if not (0 < (math.floor(v1 + 0.5))) then
            caption
        else
            if a1.resetHours == nil then caption else v2.resetHours
    else
        local captionWeekly = if a1.resetPeriod ~= "Weekly" then
            if a1.resetPeriod ~= "Monthly" then v2.caption else v2.captionMonthly
        else
            v2.captionWeekly
        local v3 = true

        if a1.resetPeriod ~= nil then
            v3 = a1.resetPeriod == "Daily"
        end

        resetHours = if not v3 then
            captionWeekly
        else
            if not (0 < (math.floor(v1 + 0.5))) then
                captionWeekly
            else
                if a1.resetHours == nil then captionWeekly else v2.resetHours
    end

    return React.createElement(
        View,
        {
            tag = "col gap-small size-full-0 auto-y padding-large radius-large bg-shift-100",
            testId = "creator-credit-page-free-usage-card",
            LayoutOrder = a1.LayoutOrder,
        },
        {
            Label = React.createElement(
                Text,
                {
                    LayoutOrder = 1,
                    tag = "size-full-0 auto-y text-title-medium text-align-x-left content-emphasis",
                    testId = "creator-credit-page-free-usage-label",
                    Text = label,
                }
            ),
            Value = React.createElement(
                Text,
                {
                    LayoutOrder = 2,
                    tag = "size-full-0 auto-y text-heading-small text-align-x-left content-emphasis",
                    testId = "creator-credit-page-free-usage-value",
                    Text = percentUsed,
                }
            ),
            Bar = React.createElement(
                Progress,
                {
                    LayoutOrder = 3,
                    testId = "creator-credit-page-daily-progress",
                    shape = ProgressShape.Bar,
                    size = ProgressSize.Medium,
                    value = v1,
                    width = UDim.new(1, 0),
                }
            ),
            Caption = React.createElement(
                Text,
                {
                    LayoutOrder = 4,
                    tag = "size-full-0 auto-y padding-top-medium text-body-small text-align-x-left content-muted",
                    testId = "creator-credit-page-free-usage-reset",
                    Text = resetHours,
                }
            ),
        }
    )
end

local function RobuxLine(a1)
    -- Line: 150
    -- upvalues: NumberLocalization (val), LocalizationService (val), useLocalization (val), LocalizationStrings (val)
    -- upvalues: React (val), View (val), Icon (val), IconName (val), IconSize (val), Text (val)
    -- types: a1: table
    local v1 = NumberLocalization.localize(string.format("%.0f", (math.floor(a1.amount))), LocalizationService.RobloxLocaleId)
    local usedOf = a1.usedOf

    if a1.kind == "used" then
        assert(usedOf ~= nil, "usedOf required when kind == 'used'")
    end

    local v2 = if usedOf == nil then
        ""
    else
        NumberLocalization.localize(string.format("%.0f", (math.floor(usedOf))), LocalizationService.RobloxLocaleId)
    local v3 = useLocalization({
        available = if a1.kind ~= "available" then
            nil
        else
            {LocalizationStrings.CREATOR_CREDIT_AMOUNT_AVAILABLE, AMOUNT = v1},
        used = if a1.kind == "used" then
            {LocalizationStrings.CREATOR_CREDIT_ADDITIONAL_USED, USED = v1, LIMIT = v2}
        else
            if a1.kind ~= "usedNoLimit" then
                nil
            else
                {LocalizationStrings.CREATOR_CREDIT_UNLIMITED_USED, USED = v1},
    })

    return React.createElement(
        View,
        {
            tag = "row align-y-center gap-xsmall size-full-0 auto-y padding-bottom-medium",
            LayoutOrder = a1.LayoutOrder,
        },
        {
            IconEl = React.createElement(
                Icon,
                {
                    LayoutOrder = 1,
                    name = IconName.Robux,
                    size = IconSize.Medium,
                    tag = {
                        ["auto-xy"] = true,
                        ["content-muted"] = not a1.isEnabled,
                        ["content-emphasis"] = a1.isEnabled,
                    },
                }
            ),
            Amount = React.createElement(
                Text,
                {
                    LayoutOrder = 2,
                    testId = "creator-credit-page-robux-line",
                    Text = if a1.kind ~= "available" then v3.used else v3.available,
                    tag = {
                        ["auto-xy text-heading-small"] = true,
                        ["content-muted"] = not a1.isEnabled,
                        ["content-emphasis"] = a1.isEnabled,
                    },
                }
            ),
        }
    )
end

local function AdditionalUsageCard(a1)
    -- Line: 211
    -- upvalues: useLocalization (val), LocalizationStrings (val), React (val), View (val), Text (val), Toggle (val)
    -- upvalues: InputSize (val), RobuxLine (val), Button (val), ButtonVariant (val), noop (val)
    -- types: a1: table
    local v1 = useLocalization({
        additionalDailyUsage = LocalizationStrings.CREATOR_CREDIT_ADDITIONAL_DAILY_USAGE_LABEL,
        additionalUsage = LocalizationStrings.CREATOR_CREDIT_ADDITIONAL_USAGE_LABEL,
        description = LocalizationStrings.CREATOR_CREDIT_ADDITIONAL_USAGE_DESCRIPTION,
        setDailyLimit = LocalizationStrings.CREATOR_CREDIT_SET_DAILY_LIMIT,
        manageLimit = LocalizationStrings.CREATOR_CREDIT_MANAGE_LIMIT,
        settingsSaveError = LocalizationStrings.CREATOR_CREDIT_SETTINGS_SAVE_ERROR,
        buyRobux = LocalizationStrings.CREATOR_CREDIT_BUY_ROBUX_BUTTON,
    })
    local additionalDailyUsage = v1.additionalDailyUsage
    local additionalUsage = v1.additionalUsage
    local description = v1.description
    local setDailyLimit = v1.setDailyLimit
    local manageLimit = v1.manageLimit
    local settingsSaveError = v1.settingsSaveError
    local buyRobux = v1.buyRobux
    local additionalEnabled = a1.additionalEnabled and a1.dailyLimit ~= nil
    local additionalEnabled_2 = additionalEnabled
        or a1.additionalEnabled and a1.hasLimitConfigured == true
    local v2 = additionalEnabled_2 and not additionalEnabled
    local v3 = if not a1.additionalEnabled then additionalUsage else additionalDailyUsage
    local v4 = {}
    local createElement = React.createElement
    local v5 = {
        Label = React.createElement(
            Text,
            {
                LayoutOrder = 1,
                testId = "creator-credit-page-additional-usage-label",
                Text = v3,
                tag = {
                    ["fill auto-y text-title-medium text-align-x-left"] = true,
                    ["content-default"] = not a1.additionalEnabled,
                    ["content-emphasis"] = a1.additionalEnabled,
                },
            }
        ),
    }
    local createElement_3 = React.createElement
    local v6 = {
        LayoutOrder = 2,
        label = "",
        testId = "creator-credit-page-additional-toggle",
        size = InputSize.Medium,
        isChecked = a1.additionalEnabled,
        isDisabled = a1.settingsDisabled == true,
        onActivated = function(a1_2) -- Line: 268; upvalues: a1 (val); types: a1_2: boolean
            if not a1.settingsDisabled then
                a1.onToggleAdditional(a1_2)
            end
        end,
    }
    v5.ToggleSwitch = createElement_3(Toggle, v6)
    v4.Header = createElement(
        View,
        {LayoutOrder = 1, tag = "row align-y-center size-full-0 auto-y"},
        v5
    )

    if additionalEnabled then
        assert(a1.dailyLimit ~= nil, "dailyLimit must be provided when a numeric limit is configured")

        v4.UsageLine = React.createElement(
            RobuxLine,
            {
                LayoutOrder = 2,
                kind = "used",
                amount = a1.additionalUsed,
                usedOf = a1.dailyLimit,
                isEnabled = a1.additionalEnabled,
            }
        )
    elseif not v2 then
        v4.AvailableLine = React.createElement(
            RobuxLine,
            {
                LayoutOrder = 2,
                kind = "available",
                amount = a1.robuxAvailable,
                isEnabled = a1.additionalEnabled,
            }
        )
    else
        v4.UsageLine = React.createElement(
            RobuxLine,
            {
                LayoutOrder = 2,
                kind = "usedNoLimit",
                amount = a1.additionalUsed,
                isEnabled = a1.additionalEnabled,
            }
        )
    end

    if a1.additionalEnabled then
        local v7
        local createElement_8 = React.createElement
        local v8 = {}

        if not a1.showBuyRobux then
            v6 = nil
        else
            local createElement_9 = React.createElement
            v7 = {
                LayoutOrder = 1,
                testId = "creator-credit-page-buy-robux",
                text = buyRobux,
                variant = ButtonVariant.Emphasis,
                size = InputSize.Medium,
            }
            local onOpenBuyRobux = a1.onOpenBuyRobux or noop
            v7.onActivated = onOpenBuyRobux
            v7.isDisabled = a1.onOpenBuyRobux == nil
            v6 = createElement_9(Button, v7)
        end

        v8.BuyRobuxButton = v6
        local createElement_10 = React.createElement
        v7 = {
            LayoutOrder = 2,
            text = if not additionalEnabled_2 then setDailyLimit else manageLimit,
            variant = ButtonVariant.Standard,
            size = InputSize.Medium,
        }
        local onOpenLimitSheet = a1.onOpenLimitSheet or noop
        v7.onActivated = onOpenLimitSheet
        local v9 = true

        if a1.settingsDisabled ~= true then
            v9 = a1.onOpenLimitSheet == nil
        end

        v7.isDisabled = v9
        v7.testId = if not additionalEnabled_2 then
            "creator-credit-page-set-daily-limit"
        else
            "creator-credit-page-manage-limit"
        v8.LimitButton = createElement_10(Button, v7)
        v4.ActionsRow = createElement_8(
            View,
            {LayoutOrder = 3, tag = "row align-x-left align-y-center gap-small size-full-0 auto-y"},
            v8
        )
    else
        v4.Description = React.createElement(
            Text,
            {
                LayoutOrder = 3,
                tag = "size-full-0 auto-y text-body-medium text-wrap text-align-x-left content-muted",
                Text = description,
            }
        )
    end

    if a1.settingsError then
        v4.SettingsError = React.createElement(
            Text,
            {
                LayoutOrder = 4,
                tag = "size-full-0 auto-y text-caption-medium text-wrap text-align-x-left content-system-alert",
                testId = "creator-credit-page-settings-error",
                Text = settingsSaveError,
            }
        )
    end

    return React.createElement(
        View,
        {
            testId = "creator-credit-page-additional-usage-card",
            LayoutOrder = a1.LayoutOrder,
            tag = {
                ["col gap-small size-full-0 auto-y padding-large radius-large"] = true,
                ["bg-shift-100"] = a1.additionalEnabled,
                ["stroke-standard stroke-default"] = not a1.additionalEnabled,
            },
        },
        v4
    )
end

return function(a1)
    -- Line: 361
    -- upvalues: React (val), View (val), FreeUsageCard (val), AdditionalUsageCard (val)
    -- types: a1: table
    return React.createElement(
        View,
        {
            tag = "col gap-medium size-full-0 auto-y padding-y-xlarge",
            testId = a1.testId or "creator-credit-page",
        },
        {
            FreeUsage = React.createElement(
                FreeUsageCard,
                {
                    LayoutOrder = 1,
                    pctUsed = a1.dailyPctUsed,
                    resetHours = a1.resetHours,
                    resetPeriod = a1.resetPeriod,
                }
            ),
            AdditionalUsage = React.createElement(
                AdditionalUsageCard,
                {
                    LayoutOrder = 2,
                    additionalEnabled = a1.additionalEnabled,
                    dailyLimit = a1.dailyLimit,
                    hasLimitConfigured = a1.hasLimitConfigured,
                    additionalUsed = a1.additionalUsed,
                    robuxAvailable = a1.robuxAvailable,
                    settingsDisabled = a1.settingsDisabled,
                    settingsError = a1.settingsError,
                    showBuyRobux = a1.showBuyRobux,
                    onToggleAdditional = a1.onToggleAdditional,
                    onOpenLimitSheet = a1.onOpenLimitSheet,
                    onOpenBuyRobux = a1.onOpenBuyRobux,
                }
            ),
        }
    )
end