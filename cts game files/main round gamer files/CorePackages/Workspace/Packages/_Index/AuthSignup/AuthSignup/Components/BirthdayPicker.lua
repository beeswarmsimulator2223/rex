-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AuthSignup.AuthSignup.Components.BirthdayPicker
-- Decompile time: 26.98 ms

local Parent = script:FindFirstAncestor("AuthSignup").Parent
local LocalizationService = game:GetService("LocalizationService")
local Cryo = require(Parent.Cryo)
local Roact = require(Parent.Roact)
local React = require(Parent.React)
local FitChildren = require(Parent.AuthCommon).Components.FitChildren
local ArgCheck = require(Parent.ArgCheck)
local TimeUnit = require(Parent.Time).TimeUnit
local DateTime = require(Parent.Time).DateTime
local ReactFocusNavigation = require(Parent.ReactFocusNavigation)
local FocusNavigationEventNameEnum = require(Parent.FocusNavigationUtils).FocusNavigationEventNameEnum
local InputHandlers = require(Parent.InputHandlers)
local withStyle = require(Parent.UIBlox).Style.withStyle
local withLocalization = require(Parent.Localization).withLocalization
local ScrollingPicker = require(Parent.AuthCommon).Components.ScrollingPicker
local DateHelper = require(Parent.Time).DateHelper
local GetFFlagSignUpBirthdayRefactorNestedDefinition = require(Parent.SharedFlags).GetFFlagSignUpBirthdayRefactorNestedDefinition
local GetFFlagSignUpBirthdayPickerRequireManualSelection = require(Parent.SharedFlags).GetFFlagSignUpBirthdayPickerRequireManualSelection
local u73 = {}

for i = 1, 31 do
    table.insert(u73, i)
end

local u89 = {}
u89[Enum.KeyCode.ButtonA] = FocusNavigationEventNameEnum.Confirm
u89[Enum.KeyCode.Return] = FocusNavigationEventNameEnum.Confirm
local ReasonDateInvalid = DateHelper.ReasonDateInvalid
local MonthsLocalizationKeys = DateHelper.MonthsLocalizationKeys
local DateTypeOrder = DateHelper.DateTypeOrder

local function renderWheelContainer(a1, a2, a3) -- Line: 71; upvalues: Roact (val)
    return Roact.createElement(
        "Frame",
        {
            LayoutOrder = 2,
            Size = UDim2.new(1, 0, 0, 200),
            BorderSizePixel = 0,
            BackgroundTransparency = 1,
            ClipsDescendants = not a2,
            [Roact.Ref] = a3,
        },
        a1
    )
end

local function buildEntries(a1, a2, a3) -- Line: 83; upvalues: Cryo (val); types: a1: table, a2: boolean, a3: string
    if a2 then
        return Cryo.List.join(
            {a3},
            a1
        )
    end

    return a1
end

local u111 = Roact.PureComponent:extend("BirthdayPicker")
u111.defaultProps = {
    minAgeAllowed = 0,
    maxAgeAllowed = 99,
    skipUpdateOnMount = false,
    shouldExpandTapTarget = false,
    tapTargetExpansionSize = 0,
    requireManualSelection = false,
    placeholderTextMonth = "----",
    placeholderTextDay = "--",
    placeholderTextYear = "----",
}

local function useFocusNavigationBindings(a1)
    -- Line: 106
    -- upvalues: ReactFocusNavigation (val), u89 (val), React (val), FocusNavigationEventNameEnum (val)
    -- upvalues: InputHandlers (val)
    return ReactFocusNavigation.useEventHandlerMap(
        React.useMemo(
            function() -- Line: 108; upvalues: FocusNavigationEventNameEnum (upval), InputHandlers (upval)
                local v1 = {}
                v1[FocusNavigationEventNameEnum.Confirm] = {
                    handler = InputHandlers.onRelease(function() -- Line: 111
                    end),
                }

                return v1
            end,
            {}
        ),
        (ReactFocusNavigation.useEventMap(u89, a1))
    )
end

function u111.init(a1)
    -- Line: 118
    -- upvalues: DateTime (val), TimeUnit (val), ArgCheck (val)
    -- upvalues: GetFFlagSignUpBirthdayPickerRequireManualSelection (val), Roact (val), withStyle (val)
    -- upvalues: GetFFlagSignUpBirthdayRefactorNestedDefinition (val), renderWheelContainer (val)
    a1.isMounted = false
    local Values = DateTime.now():GetValues()
    local v1 = {}
    v1[TimeUnit.Months] = (ArgCheck.isNonNegativeNumber(Values.Month, "current month in BirthdayPicker"))
    v1[TimeUnit.Days] = (ArgCheck.isNonNegativeNumber(Values.Day, "current day in BirthdayPicker"))
    v1[TimeUnit.Years] = (ArgCheck.isNonNegativeNumber(Values.Year, "current year in BirthdayPicker"))
    a1.currentDate = v1
    v1 = a1.currentDate[TimeUnit.Years]
    local minAgeAllowed = a1.props.minAgeAllowed
    local v2 = v1 - a1.props.maxAgeAllowed
    local v3 = v1 - minAgeAllowed
    local requireManualSelection = a1.props.requireManualSelection
        and GetFFlagSignUpBirthdayPickerRequireManualSelection()
    a1.dummyYears = {}

    if not requireManualSelection then
        for i = v2, v3 do
            table.insert(a1.dummyYears, i)
        end
    else
        for j = v3, v2, -1 do
            table.insert(a1.dummyYears, j)
        end
    end

    a1.minYear = v2
    a1.maxYear = v3
    a1.placeholderOffset = if not requireManualSelection then 0 else 1
    local initialMonth = a1.props.initialMonth
    local initialDay = a1.props.initialDay
    local initialYear = a1.props.initialYear
    local v4 = false

    if initialMonth ~= nil then
        v4 = false

        if initialDay ~= nil then
            v4 = initialYear ~= nil
        end
    end

    local v5 = not requireManualSelection or v4
    local v6 = if not requireManualSelection then #a1.dummyYears + -1 else 2
    local v7 = if not v5 then 1 else 1 + a1.placeholderOffset
    local v8 = if not v5 then 1 else 1 + a1.placeholderOffset
    local v9 = if not v5 then 1 else v6 + a1.placeholderOffset
    local v10 = if not initialMonth then nil else initialMonth + a1.placeholderOffset
    local v11 = if not initialDay then nil else initialDay + a1.placeholderOffset
    local v12 = nil

    if initialYear then
        local v13 = math.clamp(initialYear, v2, v3)
        local v14 = if not requireManualSelection then v13 - v2 + 1 else v3 - v13 + 1
        v12 = v14 + a1.placeholderOffset
    end

    a1.state = {
        selectedMonthIndex = v10 or v7,
        selectedDayIndex = v11 or v8,
        selectedYearIndex = v12 or v9,
        continueButtonEnabled = v5,
        hasUserPickedMonth = v5,
        hasUserPickedDay = v5,
        hasUserPickedYear = v5,
    }
    a1.datePickerRef = Roact.createRef()
    a1.defaultRef = Roact.createRef()
    a1.shouldExpandTapTarget = a1.props.shouldExpandTapTarget
    a1.tapTargetExpansionSize = a1.props.tapTargetExpansionSize

    function a1.renderEntryTextfunction(a1, a2) -- Line: 205; upvalues: withStyle (upval), Roact (upval)
        return withStyle(function(a1_2) -- Line: 206; upvalues: a2 (val), Roact (upval), a1 (val)
            local Font = a1_2.Font.Body.Font
            local v1 = a1_2.Font.BaseSize * a1_2.Font.Body.RelativeSize
            local Color = a1_2.Theme.TextDefault.Color
            local Transparency = a1_2.Theme.TextDefault.Transparency

            if a2 == "Muted" then
                Color = a1_2.Theme.TextMuted.Color
                Transparency = a1_2.Theme.TextMuted.Transparency
            elseif a2 == "Emphasized" then
                Font = a1_2.Font.Header1.Font
                v1 = a1_2.Font.BaseSize * a1_2.Font.Header1.RelativeSize
                Color = a1_2.Theme.TextEmphasis.Color
                Transparency = a1_2.Theme.TextEmphasis.Transparency
            end

            return Roact.createElement(
                "TextLabel",
                {
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    Size = UDim2.new(1, 0, 1, 0),
                    Text = tostring(a1),
                    Font = Font,
                    TextSize = v1,
                    TextColor3 = Color,
                    TextTransparency = Transparency,
                }
            )
        end)
    end

    function a1.renderWheelContainerFunction(a1_2) -- Line: 236; upvalues: Roact (upval), a1 (val)
        local createElement = Roact.createElement
        local v1 = {
            LayoutOrder = 2,
            Size = UDim2.new(1, 0, 0, 200),
            BorderSizePixel = 0,
            BackgroundTransparency = 1,
            ClipsDescendants = not a1.shouldExpandTapTarget,
        }
        v1[Roact.Ref] = a1.props.focusNavigationRef

        return createElement("Frame", v1, a1_2)
    end

    if GetFFlagSignUpBirthdayRefactorNestedDefinition() then
        function a1.renderWheelContainerFunction(a1_2) -- Line: 248; upvalues: renderWheelContainer (upval), a1 (val)
            return renderWheelContainer(a1_2, a1.shouldExpandTapTarget, a1.props.focusNavigationRef)
        end
    end

    local function makeChangeHandler(a1_2, a2) -- Line: 255; upvalues: a1 (val); types: a1_2: string, a2: string
        return function(a1_3, a2_2) -- Line: 256; upvalues: a1 (upval), a1_2 (val), a2 (val)
            local v1 = a1.state[a1_2] ~= a1_3
            local v2 = a2_2 and not a1.state[a2] and a1.placeholderOffset < a1_3

            if not v1 and not v2 then
                return
            end

            spawn(function() -- Line: 266; upvalues: a1 (upval), a1_2 (upval), a1_3 (val), a2_2 (val), a2 (upval)
                if not a1.isMounted then
                    return
                end

                local v1 = {}

                if a1.state[a1_2] ~= a1_3 then
                    v1[a1_2] = a1_3
                end

                if a2_2 and not a1.state[a2] and a1.placeholderOffset < a1_3 then
                    v1[a2] = true
                end

                if next(v1) ~= nil then
                    a1:setState(v1)
                end
            end)
        end
    end

    local u249 = "selectedMonthIndex"
    local u250 = "hasUserPickedMonth"

    function a1.onSelectedIndexChangedForMonth(a1_2, a2) -- Line: 256; upvalues: a1 (val), u249 (val), u250 (val)
        local v1 = a1.state[u249] ~= a1_2
        local v2 = a2 and not a1.state[u250] and a1.placeholderOffset < a1_2

        if not v1 and not v2 then
            return
        end

        spawn(function() -- Line: 266; upvalues: a1 (upval), u249 (upval), a1_2 (val), a2 (val), u250 (upval)
            if not a1.isMounted then
                return
            end

            local v1 = {}

            if a1.state[u249] ~= a1_2 then
                v1[u249] = a1_2
            end

            if a2 and not a1.state[u250] and a1.placeholderOffset < a1_2 then
                v1[u250] = true
            end

            if next(v1) ~= nil then
                a1:setState(v1)
            end
        end)
    end

    local u252 = "selectedDayIndex"
    local u253 = "hasUserPickedDay"

    function a1.onSelectedIndexChangedForDay(a1_2, a2) -- Line: 256; upvalues: a1 (val), u252 (val), u253 (val)
        local v1 = a1.state[u252] ~= a1_2
        local v2 = a2 and not a1.state[u253] and a1.placeholderOffset < a1_2

        if not v1 and not v2 then
            return
        end

        spawn(function() -- Line: 266; upvalues: a1 (upval), u252 (upval), a1_2 (val), a2 (val), u253 (upval)
            if not a1.isMounted then
                return
            end

            local v1 = {}

            if a1.state[u252] ~= a1_2 then
                v1[u252] = a1_2
            end

            if a2 and not a1.state[u253] and a1.placeholderOffset < a1_2 then
                v1[u253] = true
            end

            if next(v1) ~= nil then
                a1:setState(v1)
            end
        end)
    end

    local u255 = "selectedYearIndex"
    local u256 = "hasUserPickedYear"

    function a1.onSelectedIndexChangedForYear(a1_2, a2) -- Line: 256; upvalues: a1 (val), u255 (val), u256 (val)
        local v1 = a1.state[u255] ~= a1_2
        local v2 = a2 and not a1.state[u256] and a1.placeholderOffset < a1_2

        if not v1 and not v2 then
            return
        end

        spawn(function() -- Line: 266; upvalues: a1 (upval), u255 (upval), a1_2 (val), a2 (val), u256 (upval)
            if not a1.isMounted then
                return
            end

            local v1 = {}

            if a1.state[u255] ~= a1_2 then
                v1[u255] = a1_2
            end

            if a2 and not a1.state[u256] and a1.placeholderOffset < a1_2 then
                v1[u256] = true
            end

            if next(v1) ~= nil then
                a1:setState(v1)
            end
        end)
    end

    function a1.onActivated(a1_2) -- Line: 288; upvalues: a1 (val)
        if a1.props.focusedGuiObject and a1.datePickerRef and a1.defaultRef.current then
            a1.props.focusGuiObject(a1.defaultRef.current, true)
        end
    end

    function a1.onEntryActivated() -- Line: 294; upvalues: a1 (val)
        if a1.props.focusedGuiObject and a1.datePickerRef and a1.datePickerRef.current then
            a1.props.focusGuiObject(a1.datePickerRef.current, true)
        end
    end
end

function u111:getActualIndex(a2, a3, a4) -- Line: 303; types: self: table, a2: string, a3: string, a4: number
    if not self.state[a2] then
        return nil
    end

    local v1 = self.state[a3] - self.placeholderOffset

    if not (v1 < 1) and not (a4 < v1) then
        return v1
    end

    return nil
end

function u111:getActualMonth() -- Line: 314; upvalues: MonthsLocalizationKeys (val)
    return self:getActualIndex("hasUserPickedMonth", "selectedMonthIndex", #MonthsLocalizationKeys)
end

function u111:getActualDay() -- Line: 318; upvalues: u73 (val)
    return self:getActualIndex("hasUserPickedDay", "selectedDayIndex", #u73)
end

function u111:getActualYear() -- Line: 322
    local v1 = self:getActualIndex("hasUserPickedYear", "selectedYearIndex", #self.dummyYears)

    if v1 then
        return self.dummyYears[v1]
    end

    return nil
end

function u111.didMount(a1) -- Line: 327
    local updateBirthday = a1.props.updateBirthday

    if updateBirthday and not a1.props.skipUpdateOnMount then
        updateBirthday(a1:getActualMonth(), a1:getActualDay(), a1:getActualYear())
    end

    if a1.props.focusedGuiObject and a1.datePickerRef and a1.datePickerRef.current then
        a1.props.focusGuiObject(a1.datePickerRef.current, true)
    end

    a1.isMounted = true
end

function u111.willUnmount(a1) -- Line: 341
    a1.isMounted = false
end

function u111:updatePickerState() -- Line: 345; upvalues: DateHelper (val), ReasonDateInvalid (val)
    local v1 = self:getActualMonth()
    local v2 = self:getActualDay()
    local v3 = self:getActualYear()
    local u13 = false

    if v1 ~= nil then
        u13 = false

        if v2 ~= nil then
            u13 = v3 ~= nil
        end
    end

    local u34 = false
    local u43 = nil
    local u30 = false

    if u13 then
        local v4, v5 = DateHelper:isValidDate(v1, v2, v3)

        if not v4 and v5 == ReasonDateInvalid.IsInvalidDayOfMonth then
            u34 = true
            u43 = (DateHelper:getLastDayOfTheMonthInYear(v1, v3)) + self.placeholderOffset
        end
    end

    spawn(function() -- Line: 365; upvalues: self (val), u34 (ref), u43 (ref), u13 (val), u30 (ref)
        if self.isMounted then
            local v1 = {selectedDayIndex = u34 and u43 or nil}
            v1.continueButtonEnabled = u13 and u30

            self:setState(v1)
        end
    end)
end

function u111.didUpdate(a1) -- Line: 375; upvalues: DateHelper (val), ReasonDateInvalid (val)
    local v1
    local updateBirthday = a1.props.updateBirthday
    local v2 = a1:getActualMonth()
    local v3 = a1:getActualDay()
    local v4 = a1:getActualYear()
    local continueButtonEnabled = a1.state.continueButtonEnabled
    local v5 = false

    if v2 ~= nil then
        v5 = false

        if v3 ~= nil then
            v5 = v4 ~= nil
        end
    end

    local v6 = false
    local v7 = nil

    if v5 then
        local v8
        v1, v8 = DateHelper:isValidDate(v2, v3, v4)
        v6 = v1
        v7 = v8
    end

    v1 = not v6 and v7 == ReasonDateInvalid.IsInvalidDayOfMonth

    if v6 ~= continueButtonEnabled or v1 then
        a1:updatePickerState()
    end

    if updateBirthday then
        updateBirthday(v2, v3, v4)
    end
end

function u111.render(a1)
    -- Line: 402
    -- upvalues: LocalizationService (val), DateTypeOrder (val)
    -- upvalues: GetFFlagSignUpBirthdayPickerRequireManualSelection (val), MonthsLocalizationKeys (val), Cryo (val)
    -- upvalues: u73 (val), withStyle (val), withLocalization (val), Roact (val), FitChildren (val)
    -- upvalues: ScrollingPicker (val), TimeUnit (val), DateHelper (val)
    local RobloxLocaleId = LocalizationService.RobloxLocaleId
    local u4 = DateTypeOrder[RobloxLocaleId]
    local u10 = not a1.shouldExpandTapTarget

    if not u10 then
        u10 = a1.tapTargetExpansionSize <= 0
    end

    local layoutOrder = a1.props.layoutOrder
    local requireManualSelection = a1.props.requireManualSelection
        and GetFFlagSignUpBirthdayPickerRequireManualSelection()
    local placeholderTextMonth = a1.props.placeholderTextMonth
    local placeholderTextDay = a1.props.placeholderTextDay
    local placeholderTextYear = a1.props.placeholderTextYear
    local u35 = if not requireManualSelection then
        MonthsLocalizationKeys
    else
        Cryo.List.join(
            {placeholderTextMonth},
            MonthsLocalizationKeys
        )
    local u47 = if not requireManualSelection then
        u73
    else
        Cryo.List.join(
            {placeholderTextDay},
            u73
        )
    local dummyYears = a1.dummyYears
    local u62 = if not requireManualSelection then
        dummyYears
    else
        Cryo.List.join(
            {placeholderTextYear},
            dummyYears
        )
    local selectedMonthIndex = a1.state.selectedMonthIndex
    local selectedDayIndex = a1.state.selectedDayIndex
    local selectedYearIndex = a1.state.selectedYearIndex
    local u74 = if not requireManualSelection then
        1
    else
        if not a1.state.hasUserPickedMonth then 1 else 2
    local u82 = if not requireManualSelection then
        1
    else
        if not a1.state.hasUserPickedDay then 1 else 2
    local u90 = if not requireManualSelection then
        1
    else
        if not a1.state.hasUserPickedYear then 1 else 2
    local u95 = a1:getActualMonth()
    local u98 = a1:getActualYear()
    local hasUserPickedMonth = a1.state.hasUserPickedMonth
    local hasUserPickedDay = a1.state.hasUserPickedDay
    local hasUserPickedYear = a1.state.hasUserPickedYear

    return withStyle(function(a1_2)
        -- Line: 435
        -- upvalues: withLocalization (upval), Roact (upval), FitChildren (upval), layoutOrder (val), a1 (val)
        -- upvalues: u10 (val), ScrollingPicker (upval), u4 (val), TimeUnit (upval), placeholderTextMonth (val)
        -- upvalues: hasUserPickedMonth (val), withStyle (upval), u35 (val), selectedMonthIndex (val), u74 (val)
        -- upvalues: hasUserPickedDay (val), placeholderTextDay (val), DateHelper (upval), u47 (val)
        -- upvalues: selectedDayIndex (val), RobloxLocaleId (val), u95 (val), u98 (val), u82 (val)
        -- upvalues: hasUserPickedYear (val), placeholderTextYear (val), u62 (val), selectedYearIndex (val), u90 (val)
        return withLocalization({continueText = "Authentication.SignUp.Label.Continue"})(function(a1_2)
            -- Line: 438
            -- upvalues: Roact (upval), FitChildren (upval), layoutOrder (upval), a1 (upval), u10 (upval)
            -- upvalues: ScrollingPicker (upval), u4 (upval), TimeUnit (upval), placeholderTextMonth (upval)
            -- upvalues: hasUserPickedMonth (upval), withStyle (upval), withLocalization (upval), u35 (upval)
            -- upvalues: selectedMonthIndex (upval), u74 (upval), hasUserPickedDay (upval), placeholderTextDay (upval)
            -- upvalues: DateHelper (upval), u47 (upval), selectedDayIndex (upval), RobloxLocaleId (upval), u95 (upval)
            -- upvalues: u98 (upval), u82 (upval), hasUserPickedYear (upval), placeholderTextYear (upval), u62 (upval)
            -- upvalues: selectedYearIndex (upval), u90 (upval)
            local createElement = Roact.createElement
            local FitFrame = FitChildren.FitFrame
            local v1 = {
                BorderSizePixel = 0,
                BackgroundTransparency = 1,
                LayoutOrder = layoutOrder,
                Size = UDim2.new(1, 0, 0, 0),
                fitAxis = FitChildren.FitAxis.Height,
            }
            local v2 = {
                ListLayout = Roact.createElement(
                    "UIListLayout",
                    {
                        FillDirection = Enum.FillDirection.Vertical,
                        SortOrder = Enum.SortOrder.LayoutOrder,
                        Padding = UDim.new(0, 14),
                    }
                ),
            }
            local createElement_3 = Roact.createElement
            local FitFrame_2 = FitChildren.FitFrame
            local v3 = {
                LayoutOrder = 1,
                BorderSizePixel = 0,
                BackgroundTransparency = 1,
                Size = UDim2.new(1, 0, 0, 0),
                fitAxis = FitChildren.FitAxis.Height,
            }
            local v4 = {
                CenterFrame = Roact.createElement(
                    "ImageLabel",
                    {
                        Image = "rbxasset://textures/ui/LuaApp/graphic/Auth/DatePickerDivider.png",
                        BackgroundTransparency = 1,
                        ZIndex = 2,
                        Size = UDim2.new(1, 0, 0, 50),
                        ScaleType = Enum.ScaleType.Slice,
                        SliceCenter = Rect.new(2, 2, 4, 4),
                        Position = UDim2.new(0, 0, 0.5, 0),
                        AnchorPoint = Vector2.new(0, 0.5),
                    }
                ),
            }
            local createElement_5 = Roact.createElement
            local FitTextButton = FitChildren.FitTextButton
            local v5 = {
                Size = UDim2.new(1, 0, 0, 0),
                fitAxis = FitChildren.FitAxis.Height,
                BorderSizePixel = 0,
                BackgroundTransparency = 1,
                Selectable = true,
                NextSelectionUp = a1.props.NextSelectionUp,
                NextSelectionDown = a1.props.NextSelectionDown,
                NextSelectionLeft = a1.datePickerRef.current,
                NextSelectionRight = a1.datePickerRef.current,
                Text = "",
            }
            v5[Roact.Ref] = a1.datePickerRef
            v5[Roact.Event.Activated] = a1.onActivated
            v4.DatePicker = createElement_5(
                FitTextButton,
                v5,
                {
                    ListLayout = Roact.createElement(
                        "UIListLayout",
                        {
                            FillDirection = Enum.FillDirection.Vertical,
                            SortOrder = Enum.SortOrder.LayoutOrder,
                        }
                    ),
                    WheelContainer = a1.renderWheelContainerFunction({
                        ListLayout = Roact.createElement(
                            "UIListLayout",
                            {
                                FillDirection = Enum.FillDirection.Horizontal,
                                SortOrder = Enum.SortOrder.LayoutOrder,
                                VerticalAlignment = if not u10 then nil else Enum.VerticalAlignment.Center,
                            }
                        ),
                        Padding = Roact.createElement(
                            "UIPadding",
                            {
                                PaddingLeft = UDim.new(0, 5),
                                PaddingRight = UDim.new(0, 5),
                                PaddingTop = UDim.new(0, 5),
                                PaddingBottom = UDim.new(0, 5),
                            }
                        ),
                        MonthWheel = Roact.createElement(
                            ScrollingPicker,
                            {
                                entrySizeOnScrollingAxis = 50,
                                layoutOrder = u4[TimeUnit.Months],
                                size = UDim2.new(0.45, 0, 0, 200),
                                renderEntry = function(a1_2)
                                    -- Line: 503
                                    -- upvalues: placeholderTextMonth (upval), hasUserPickedMonth (upval), a1 (upval)
                                    -- upvalues: withStyle (upval), withLocalization (upval), u35 (upval)
                                    -- upvalues: selectedMonthIndex (upval)
                                    if a1_2 ~= placeholderTextMonth then
                                        return withStyle(function(a1_3)
                                            -- Line: 512
                                            -- upvalues: withLocalization (upval), a1_2 (val), u35 (upval)
                                            -- upvalues: selectedMonthIndex (upval), hasUserPickedMonth (upval)
                                            -- upvalues: a1 (upval)
                                            return withLocalization({monthText = a1_2})(function(a1_3)
                                                -- Line: 515
                                                -- upvalues: u35 (upval), selectedMonthIndex (upval), a1_2 (upval)
                                                -- upvalues: hasUserPickedMonth (upval), a1 (upval)
                                                local v1 = u35[selectedMonthIndex]
                                                local v2 = a1_2 == v1
                                                local v3 = "Default"

                                                if v2 and hasUserPickedMonth then
                                                    v3 = "Emphasized"
                                                end

                                                return a1.renderEntryTextfunction(a1_3.monthText, v3)
                                            end)
                                        end)
                                    end

                                    if hasUserPickedMonth then
                                        return a1.renderEntryTextfunction("", "Default")
                                    end

                                    return a1.renderEntryTextfunction(placeholderTextMonth, "Muted")
                                end,
                                getEntryWrapperProps = function(a1_2)
                                    -- Line: 531
                                    -- upvalues: u35 (upval), selectedMonthIndex (upval), Roact (upval), a1 (upval)
                                    local v1 = u35[selectedMonthIndex]
                                    local v2 = {}
                                    local Ref = Roact.Ref
                                    v2[Ref] = if a1_2 ~= v1 then nil else a1.defaultRef

                                    return v2
                                end,
                                entries = u35,
                                onSelectedIndexChanged = a1.onSelectedIndexChangedForMonth,
                                parentSpecifiedTarget = selectedMonthIndex,
                                minTargetIndex = u74,
                                onEntryActivated = a1.onEntryActivated,
                                shouldExpandTapTarget = a1.shouldExpandTapTarget,
                                tapTargetExpansionSize = a1.tapTargetExpansionSize,
                            }
                        ),
                        DayWheel = Roact.createElement(
                            ScrollingPicker,
                            {
                                entrySizeOnScrollingAxis = 50,
                                layoutOrder = u4[TimeUnit.Days],
                                size = UDim2.new(0.2, 0, 0, 200),
                                renderEntry = function(a1_2)
                                    -- Line: 549
                                    -- upvalues: hasUserPickedDay (upval), a1 (upval), placeholderTextDay (upval)
                                    -- upvalues: withLocalization (upval), DateHelper (upval), u47 (upval)
                                    -- upvalues: selectedDayIndex (upval), RobloxLocaleId (upval), u95 (upval)
                                    -- upvalues: u98 (upval)
                                    if type(a1_2) == "number" then
                                        return withLocalization({dayAffix = DateHelper.DayAffixLocalizationKey})(function(a1_3)
                                            -- Line: 558
                                            -- upvalues: u47 (upval), selectedDayIndex (upval), a1_2 (val)
                                            -- upvalues: DateHelper (upval), RobloxLocaleId (upval), u95 (upval)
                                            -- upvalues: u98 (upval), hasUserPickedDay (upval), a1 (upval)
                                            local v1 = a1_2 == u47[selectedDayIndex]
                                            local FormattedDayString = DateHelper:GetFormattedDayString(a1_2, a1_3.dayAffix, RobloxLocaleId)
                                            local v2 = "Default"

                                            if not u95 or not u98 then
                                                if v1 and hasUserPickedDay then
                                                    v2 = "Emphasized"
                                                end
                                            elseif DateHelper:isInvalidDayOfTheMonth(u95, a1_2, u98) then
                                                v2 = "Muted"
                                            elseif v1 and hasUserPickedDay then
                                                v2 = "Emphasized"
                                            end

                                            return a1.renderEntryTextfunction(FormattedDayString, v2)
                                        end)
                                    end

                                    if hasUserPickedDay then
                                        return a1.renderEntryTextfunction("", "Default")
                                    end

                                    return a1.renderEntryTextfunction(placeholderTextDay, "Muted")
                                end,
                                entries = u47,
                                onSelectedIndexChanged = a1.onSelectedIndexChangedForDay,
                                parentSpecifiedTarget = selectedDayIndex,
                                minTargetIndex = u82,
                                onEntryActivated = a1.onEntryActivated,
                                shouldExpandTapTarget = a1.shouldExpandTapTarget,
                                tapTargetExpansionSize = a1.tapTargetExpansionSize,
                            }
                        ),
                        YearWheel = Roact.createElement(
                            ScrollingPicker,
                            {
                                entrySizeOnScrollingAxis = 50,
                                layoutOrder = u4[TimeUnit.Years],
                                size = UDim2.new(0.35, 0, 0, 200),
                                renderEntry = function(a1_2)
                                    -- Line: 593
                                    -- upvalues: hasUserPickedYear (upval), a1 (upval), placeholderTextYear (upval)
                                    -- upvalues: withLocalization (upval), DateHelper (upval), u62 (upval)
                                    -- upvalues: selectedYearIndex (upval), RobloxLocaleId (upval)
                                    if type(a1_2) == "number" then
                                        return withLocalization({yearAffix = DateHelper.YearAffixLocalizationKey})(function(a1_3)
                                            -- Line: 602
                                            -- upvalues: u62 (upval), selectedYearIndex (upval), a1_2 (val)
                                            -- upvalues: DateHelper (upval), RobloxLocaleId (upval)
                                            -- upvalues: hasUserPickedYear (upval), a1 (upval)
                                            local v1 = a1_2 == u62[selectedYearIndex]
                                            local FormattedYearString = DateHelper:GetFormattedYearString(a1_2, a1_3.yearAffix, RobloxLocaleId)
                                            local v2 = "Default"

                                            if v1 and hasUserPickedYear then
                                                v2 = "Emphasized"
                                            end

                                            return a1.renderEntryTextfunction(FormattedYearString, v2)
                                        end)
                                    end

                                    if hasUserPickedYear then
                                        return a1.renderEntryTextfunction("", "Default")
                                    end

                                    return a1.renderEntryTextfunction(placeholderTextYear, "Muted")
                                end,
                                entries = u62,
                                onSelectedIndexChanged = a1.onSelectedIndexChangedForYear,
                                parentSpecifiedTarget = selectedYearIndex,
                                minTargetIndex = u90,
                                onEntryActivated = a1.onEntryActivated,
                                shouldExpandTapTarget = a1.shouldExpandTapTarget,
                                tapTargetExpansionSize = a1.tapTargetExpansionSize,
                            }
                        ),
                    }),
                }
            )
            v2.DatePickerWrap = createElement_3(FitFrame_2, v3, v4)

            return createElement(FitFrame, v1, v2)
        end)
    end)
end

return function(a1)
    -- Line: 635
    -- upvalues: ReactFocusNavigation (val), useFocusNavigationBindings (val), Roact (val), u111 (val), Cryo (val)
    return Roact.createElement(
        u111,
        Cryo.Dictionary.join(
            a1,
            {
                focusedGuiObject = ReactFocusNavigation.useFocusedGuiObject(),
                focusGuiObject = ReactFocusNavigation.useFocusGuiObject(),
                focusNavigationRef = useFocusNavigationBindings(nil),
            }
        )
    )
end