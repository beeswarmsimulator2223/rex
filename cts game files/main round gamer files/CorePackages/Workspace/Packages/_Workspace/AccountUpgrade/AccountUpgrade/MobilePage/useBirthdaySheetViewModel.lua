-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AccountUpgrade.AccountUpgrade.MobilePage.useBirthdaySheetViewModel
-- Decompile time: 15.05 ms

local LocalizationService = game:GetService("LocalizationService")
local AccountUpgrade = script:FindFirstAncestor("AccountUpgrade")
local Parent = AccountUpgrade.Parent
local React = require(Parent.React)
local Otter = require(Parent.Otter)
local Foundation = require(Parent.Foundation)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local AuthSignup = require(Parent.AuthSignup)
local SharedFlags = require(Parent.SharedFlags)
local useRequireManualSelection = require(AccountUpgrade.Hooks.useRequireManualSelection)

require(script.Parent.BirthdaySheetView)

local DateHelper = (require(Parent.Time)).DateHelper
local useValidatedBirthday = AuthSignup.Hooks.useValidatedBirthday
local FIntSinglePageSignupMinimumAge = SharedFlags.FIntSinglePageSignupMinimumAge
local u47 = {frequency = 3}

local function useSlide(a1)
    -- Line: 47
    -- upvalues: Foundation (val), React (val), Otter (val), u47 (val)
    -- types: a1: function
    local reducedMotion = Foundation.Hooks.usePreferences().reducedMotion
    local v1, u13 = React.useBinding(if not reducedMotion then 0 else 1)
    local v2 = {reducedMotion}
    local u20 = React.useMemo(
        function() -- Line: 50; upvalues: Otter (upval), reducedMotion (val)
            return Otter.createSingleMotor(if not reducedMotion then 0 else 1)
        end,
        v2
    )
    local u24 = React.useRef(false)
    local u29 = React.useRef(a1)
    u29.current = a1
    local v3 = {u20, reducedMotion}

    React.useEffect(
        function()
            -- Line: 57
            -- upvalues: u20 (val), u13 (val), u24 (val), u29 (val), reducedMotion (val), Otter (upval), u47 (upval)
            local u4 = u20:onStep(function(a1)
                -- Line: 58
                -- upvalues: u13 (upval), u24 (upval), u20 (upval), u29 (upval)
                -- types: a1: number
                u13(a1)

                if u24.current and a1 <= 0.1 then
                    u24.current = false
                    u20:stop()
                    u29.current()
                end
            end)

            if not reducedMotion then
                local v1 = u47
                u20:setGoal((Otter.spring(1, v1)))
            end

            return function() -- Line: 69; upvalues: u4 (val), u20 (upval)
                u4()
                u20:destroy()
            end
        end,
        v3
    )

    v3 = {u20, reducedMotion}

    return v1,
        (React.useCallback(
            function()
                -- Line: 75
                -- upvalues: reducedMotion (val), u29 (val), u24 (val), u20 (val), Otter (upval), u47 (upval)
                if reducedMotion then
                    u29.current()
                    return
                end

                if u24.current then
                    return
                end

                u24.current = true
                local v1 = u47

                u20:setGoal((Otter.spring(0, v1)))
            end,
            v3
        ))
end

return function(a1)
    -- Line: 90
    -- upvalues: useSlide (val), useValidatedBirthday (val), FIntSinglePageSignupMinimumAge (val)
    -- upvalues: useRequireManualSelection (val), React (val), useLocalization (val), DateHelper (val)
    -- upvalues: LocalizationService (val)
    -- types: a1: table
    local v1, v2 = useSlide(a1.onClose)
    local u7, u8 = useValidatedBirthday(FIntSinglePageSignupMinimumAge)
    local v3 = useRequireManualSelection()
    local onConfirm = a1.onConfirm
    local v4 = {u7, onConfirm}
    local v5 = React.useCallback(
        function() -- Line: 103; upvalues: u7 (val), onConfirm (val)
            if u7 ~= nil then
                onConfirm(u7)
            end
        end,
        v4
    )
    local onAllPicked = a1.onAllPicked
    local u23 = React.useRef(false)
    local v6 = {u8, onAllPicked}
    local v7 = React.useCallback(
        function(a1, a2, a3)
            -- Line: 111
            -- upvalues: u8 (val), onAllPicked (val), u23 (val)
            -- types: a1: number?, a2: number?, a3: number?
            u8(a1, a2, a3)

            if onAllPicked and not u23.current and a1 and a2 and a3 then
                u23.current = true
                onAllPicked()
            end
        end,
        v6
    )
    local v8 = if not a1.showsAgeSummary then nil else u7
    local AgeInYears = if not v8 then nil else v8:GetAgeInYears()
    local onAgeSummaryShown = a1.onAgeSummaryShown
    local u45 = React.useRef(false)
    local v9 = {AgeInYears, onAgeSummaryShown}

    React.useEffect(
        function() -- Line: 124; upvalues: AgeInYears (val), onAgeSummaryShown (val), u45 (val)
            if AgeInYears ~= nil and onAgeSummaryShown and not u45.current then
                u45.current = true
                onAgeSummaryShown(AgeInYears)
            end
        end,
        v9
    )

    local v10 = useLocalization({
        titleText = "Authentication.SignUp.Label.SelectBirthdaySentenceCase",
        confirmText = "Authentication.SignUp.Button.OKCaptialized",
        monthText = if not v8 then nil else DateHelper.MonthsLocalizationKeys[v8.Month],
        dayAffix = DateHelper.DayAffixLocalizationKey,
        yearAffix = DateHelper.YearAffixLocalizationKey,
    })
    local v11 = nil

    if v8 and v10.monthText then
        v11 = DateHelper:GetFormattedFullString(v10.monthText, v8.Day, v10.dayAffix, v8.Year, v10.yearAffix, " ", LocalizationService.RobloxLocaleId)
    end

    v9 = useLocalization({
        ageSummaryText = if not v11 then
            nil
        else
            {
                "Authentication.SignUp.Label.BirthdayPickerWithDateAndAge",
                date = v11,
                yearsOld = tostring(AgeInYears),
            },
    })
    local birthday = a1.birthday

    return {
        titleText = v10.titleText,
        confirmText = v10.confirmText,
        ageSummaryText = v9.ageSummaryText,
        isCentered = a1.isCentered == true,
        slideProgress = v1,
        minAgeAllowed = FIntSinglePageSignupMinimumAge,
        requireManualSelection = v3,
        updateBirthday = v7,
        initialMonth = if not birthday then nil else birthday.Month,
        initialDay = if not birthday then nil else birthday.Day,
        initialYear = if not birthday then nil else birthday.Year,
        isConfirmEnabled = u7 ~= nil,
        onDismiss = v2,
        onConfirmActivated = v5,
    }
end