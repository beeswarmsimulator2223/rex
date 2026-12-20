-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AuthSignup.AuthSignup.Components.BirthdayDropdown
-- Decompile time: 7.30 ms

local AuthSignup = script:FindFirstAncestor("AuthSignup")
local Parent = AuthSignup.Parent
local Cryo = require(Parent.Cryo)
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local AuthAnalytics = require(Parent.AuthAnalytics)
local AuthCommon = require(Parent.AuthCommon)
local Time = require(Parent.Time)
local authFormInteraction = AuthAnalytics.Events.authFormInteraction
local EventStreamConstants = AuthAnalytics.EventStreamConstants
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local validateBirthday = require(AuthSignup.Util.validateBirthday)
local Birthday = AuthCommon.Models.Birthday
local useTokens = Foundation.Hooks.useTokens
local Text = Foundation.Text
local View = Foundation.View
local useEffect = React.useEffect
local useRef = React.useRef
local useState = React.useState
local TimeUnit = Time.TimeUnit
local DateHelper = Time.DateHelper
local DropdownWithPopover = AuthCommon.Components.DropdownWithPopover

local function u49(a1) -- Line: 35
    local v1 = {}

    for i = 1, 12 do
        table.insert(
            v1,
            {text = a1[i], value = i}
        )
    end

    return v1
end

local u50 = {minAgeAllowed = 0, maxAgeAllowed = 99}

return React.memo(function(a1)
    -- Line: 70
    -- upvalues: Cryo (val), u50 (val), useTokens (val), useLocalization (val), DateHelper (val), useState (val)
    -- upvalues: useRef (val), TimeUnit (val), React (val), u49 (val), useEffect (val), Birthday (val)
    -- upvalues: validateBirthday (val), EventStreamConstants (val), authFormInteraction (val), View (val)
    -- upvalues: DropdownWithPopover (val), Text (val)
    -- types: a1: table
    local u6 = Cryo.Dictionary.join(u50, a1)
    local v1 = useTokens()
    local v2 = useLocalization({
        errorText = "Authentication.SignUp.Response.InvalidBirthday",
        monthLabel = "Authentication.SignUp.Label.Month",
        dayLabel = "Authentication.SignUp.Label.Day",
        yearLabel = "Authentication.SignUp.Label.Year",
    })
    local u15 = useLocalization(DateHelper.MonthsLocalizationKeys)
    local initialBirthday = u6.initialBirthday
    local u22, v3 = useState(if not initialBirthday then nil else initialBirthday.Day)
    local u30, v4 = useState(if not initialBirthday then nil else initialBirthday.Month)
    local u38, v5 = useState(if not initialBirthday then nil else initialBirthday.Year)
    local u46 = useRef(initialBirthday ~= nil)
    local v6 = u6.dropdownHeight or 40
    local v7, u56 = useState(false)
    local v8 = (DateHelper:getCurrentDate())[TimeUnit.Years]
    local minAgeAllowed = u6.minAgeAllowed
    local u66 = v8 - u6.maxAgeAllowed
    local u67 = v8 - minAgeAllowed
    local v9 = DateHelper.DateTypeOrder[u6.localeId]
    local v10 = v9[TimeUnit.Months]
    local v11 = v9[TimeUnit.Days]
    local v12 = v9[TimeUnit.Years]
    local v13 = {u66, u67}
    local v14 = React.useMemo(
        function() -- Line: 102; upvalues: DateHelper (upval), u66 (val), u67 (val)
            return DateHelper:generateYearCellDatas(u66, u67)
        end,
        v13
    )
    local v15 = {u15}
    local v16 = React.useMemo(
        function() -- Line: 105; upvalues: u49 (upval), u15 (val)
            return (u49(u15))
        end,
        v15
    )
    v13 = React.useMemo(
        function() -- Line: 108; upvalues: DateHelper (upval)
            return DateHelper:generateDayCellDatas()
        end,
        {}
    )
    local focusOnMount = u6.focusOnMount
    local v17 = {u30, u22, u38}

    useEffect(
        function()
            -- Line: 114
            -- upvalues: u46 (val), u30 (val), u22 (val), u38 (val), Birthday (upval), validateBirthday (upval)
            -- upvalues: minAgeAllowed (val), u6 (val), u56 (val), EventStreamConstants (upval)
            -- upvalues: authFormInteraction (upval)
            local current = u46.current
            u46.current = false

            if u30 ~= nil and u22 ~= nil and u38 ~= nil then
                local v1 = {Month = u30, Day = u22, Year = u38}
                local v2 = Birthday.new(v1)

                if not validateBirthday(u30, u22, u38, minAgeAllowed) then
                    u6.onBirthdaySelected(v2, v2:GetAgeInYears(), false)
                    u56(true)

                    if not current then
                        authFormInteraction(u6.analyticsEventContext, EventStreamConstants.Field.BirthdayDropdown, EventStreamConstants.State.BirthdayDropdownInvalidBirthdayError)
                    end

                    return
                end

                u6.onBirthdaySelected(v2, v2:GetAgeInYears(), true)
                u56(false)

                if current then
                    return
                end

                v1 = EventStreamConstants.State.BirthdayDropdownBirthdaySelected
                    .. "," .. v2:ToString(",")
                authFormInteraction(u6.analyticsEventContext, EventStreamConstants.Field.BirthdayDropdown, v1)
            end
        end,
        v17
    )

    return React.createElement(
        View,
        {tag = "col size-full-0 auto-y gap-small align-x-start"},
        {
            DropdownContainer = React.createElement(
                View,
                {tag = "row size-full-0 flex-x-fill auto-y gap-medium"},
                {
                    MonthDropdown = React.createElement(
                        DropdownWithPopover,
                        {
                            fixSizeToParent = true,
                            placeholder = v2.monthLabel,
                            value = u30,
                            cellDatas = v16,
                            layoutOrder = v10,
                            onChange = v4,
                            errorState = v7,
                            focusOnMount = focusOnMount and v10 == 1,
                            backgroundColorToken = v1.Color.Common.Shadow,
                            dropdownHeight = v6,
                            onDropdownOpened = u6.onDropdownOpened,
                            chevronInset = u6.chevronInset,
                            focusValueOnOpen = u6.focusValueOnOpen,
                        }
                    ),
                    DayDropdown = React.createElement(
                        DropdownWithPopover,
                        {
                            fixSizeToParent = true,
                            placeholder = v2.dayLabel,
                            value = u22,
                            cellDatas = v13,
                            layoutOrder = v11,
                            onChange = v3,
                            errorState = v7,
                            focusOnMount = focusOnMount and v11 == 1,
                            backgroundColorToken = v1.Color.Common.Shadow,
                            dropdownHeight = v6,
                            onDropdownOpened = u6.onDropdownOpened,
                            chevronInset = u6.chevronInset,
                            focusValueOnOpen = u6.focusValueOnOpen,
                        }
                    ),
                    YearDropdown = React.createElement(
                        DropdownWithPopover,
                        {
                            fixSizeToParent = true,
                            placeholder = v2.yearLabel,
                            value = u38,
                            cellDatas = v14,
                            layoutOrder = v12,
                            onChange = v5,
                            errorState = v7,
                            focusOnMount = focusOnMount and v12 == 1,
                            backgroundColorToken = v1.Color.Common.Shadow,
                            dropdownHeight = v6,
                            onDropdownOpened = u6.onDropdownOpened,
                            chevronInset = u6.chevronInset,
                            focusValueOnOpen = u6.focusValueOnOpen,
                        }
                    ),
                }
            ),
            ErrorText = v7
                and React.createElement(
                    Text,
                    {
                        tag = "auto-xy text-body-small",
                        Text = v2.errorText,
                        padding = {bottom = UDim.new(0, 0)},
                        textStyle = v1.Color.System.Alert,
                    }
                ),
        }
    )
end)