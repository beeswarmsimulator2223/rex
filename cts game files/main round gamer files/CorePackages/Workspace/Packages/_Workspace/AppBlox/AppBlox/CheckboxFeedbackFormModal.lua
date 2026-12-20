-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppBlox.AppBlox.CheckboxFeedbackFormModal
-- Decompile time: 24.24 ms

local Parent = script:FindFirstAncestor("AppBlox").Parent
local CentralOverlay = require(Parent.CentralOverlay)
local Cryo = require(Parent.Cryo)
local Foundation = require(Parent.Foundation)
local Localization = require(Parent.Localization)
local NavigationRodux = require(Parent.NavigationRodux)
local React = require(Parent.React)
local RoactUtils = require(Parent.RoactUtils)
local RobloxAppEnums = require(Parent.RobloxAppEnums)
local SharedFlags = require(Parent.SharedFlags)
local UniversalAppPolicy = require(Parent.UniversalAppPolicy)
local UrlBuilder_2 = require(Parent.UrlBuilder)
local CloseCentralOverlay = CentralOverlay.Thunks.CloseCentralOverlay
local ButtonVariant = Foundation.Enums.ButtonVariant
local Checkbox = Foundation.Checkbox
local Dialog = Foundation.Dialog
local Text = Foundation.Text
local useStyleTags = Foundation.Hooks.useStyleTags
local useTokens = Foundation.Hooks.useTokens
local normalizeFontFace = Foundation.Utility.normalizeFontFace
local useLocalization = Localization.Hooks.useLocalization
local NavigateDown = NavigationRodux.Thunks.NavigateDown
local FFlagSignalsNavP3Dispatch = SharedFlags.FFlagSignalsNavP3Dispatch
local NavigationCommands = if not FFlagSignalsNavP3Dispatch then
    nil
else
    require(Parent.RobloxAppNavigation).NavigationCommands
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch
local AppPage = RobloxAppEnums.AppPage
local useAppPolicy = UniversalAppPolicy.useAppPolicy
local UrlBuilder = UrlBuilder_2.UrlBuilder
local FFlagLuaAppMakeDisclaimerOptInForFeedbackForm = SharedFlags.FFlagLuaAppMakeDisclaimerOptInForFeedbackForm
local FFlagLuaAppNotInterestedFeedbackFormTelemetry = SharedFlags.FFlagLuaAppNotInterestedFeedbackFormTelemetry
local u80 = game:DefineFastFlag("LuaAppCheckboxFeedbackFormTitleTextWrapping", false)
local u86 = game:DefineFastFlag("LuaAppCheckboxFeedbackFormTextBoxSpacing", false)

return React.memo(function(a1)
    -- Line: 61
    -- upvalues: useDispatch (val), useTokens (val), useLocalization (val), React (val), CloseCentralOverlay (val)
    -- upvalues: FFlagLuaAppNotInterestedFeedbackFormTelemetry (val), Cryo (val), Checkbox (val), useStyleTags (val)
    -- upvalues: u86 (val), useAppPolicy (val), AppPage (val), UrlBuilder (val), FFlagSignalsNavP3Dispatch (val)
    -- upvalues: NavigationCommands (val), NavigateDown (val), Dialog (val), Text (val), u80 (val)
    -- upvalues: normalizeFontFace (val), ButtonVariant (val), FFlagLuaAppMakeDisclaimerOptInForFeedbackForm (val)
    -- types: a1: table
    local v1, v2
    local u2 = useDispatch()
    local v3 = useTokens()
    local v4 = useLocalization({
        submitText = "CommonUI.Controls.Action.Submit",
        otherPlaceholderText = "Feature.GameDetails.Label.TellUsMorePlaceholder",
        termsOfUseText = {
            "Feature.GameDetails.Message.AnonymousFeedbackTermsOfUse",
            underlineStart = "<u>",
            underlineEnd = "</u>",
        },
    })
    local useCallback = React.useCallback
    local v5 = {u2, a1.onClose}
    local u18 = useCallback(
        function(a1_2)
            -- Line: 74
            -- upvalues: u2 (val), CloseCentralOverlay (upval), FFlagLuaAppNotInterestedFeedbackFormTelemetry (upval)
            -- upvalues: a1 (val)
            -- types: a1_2: boolean?
            u2(CloseCentralOverlay())

            if FFlagLuaAppNotInterestedFeedbackFormTelemetry and a1.onClose then
                a1.onClose(a1_2)
            end
        end,
        v5
    )
    local u22, u23 = React.useState({})
    local useMemo = React.useMemo
    local v6 = {a1.checkboxItems, u22}
    local v7 = useMemo(
        function()
            -- Line: 83
            -- upvalues: Cryo (upval), a1 (val), React (upval), Checkbox (upval), u22 (val), u23 (val)
            return Cryo.List.map(
                a1.checkboxItems,
                function(a1, a2)
                    -- Line: 84
                    -- upvalues: React (upval), Checkbox (upval), u22 (upval), u23 (upval)
                    -- types: a1: table, a2: number
                    local id = a1.id
                    return React.createElement(
                        Checkbox,
                        {
                            label = a1.text,
                            isChecked = not not u22[id],
                            LayoutOrder = a2,
                            onActivated = function() -- Line: 90; upvalues: u22 (upval), id (val), u23 (upval)
                                local v1 = table.clone(u22)

                                if v1[id] then
                                    v1[id] = false
                                    u23(v1)

                                    return
                                end

                                v1[id] = true
                                u23(v1)
                            end,
                        }
                    )
                end
            )
        end,
        v6
    )
    local useMemo_2 = React.useMemo
    local v8 = {a1.checkboxItems, u22}
    v2, v6 = useMemo_2(
        function() -- Line: 104; upvalues: a1 (val), u22 (val)
            local v1 = false
            local v2 = false

            for i, j in a1.checkboxItems do
                if u22[j.id] then
                    if not j.triggersOtherTextbox then
                        v1 = true
                    else
                        v2 = true
                    end
                end
            end

            return v1, v2
        end,
        v8
    )
    v8 = useStyleTags(if not u86 then nil else if not v6 then nil else "padding-bottom-large")
    local u50 = React.useRef("")
    local v9, u55 = React.useState(false)
    local u64 = if not v6 then
        if v2 then true else if not v6 then false else not not v9
    else
        if v9 then if v2 then true else if not v6 then false else not not v9 else false
    local v10 = React.useCallback(
        function(a1) -- Line: 131; upvalues: u50 (val), u55 (val); types: a1: userdata?
            if not a1 then
                return
            end

            if 500 < (a1.Text:len()) then
                a1.Text = a1.Text:sub(1, 500)
            end

            u50.current = a1.Text
            u55(10 <= (a1.Text:len()))
        end,
        {}
    )
    local useCallback_3 = React.useCallback
    local v11 = {u64, a1.onSubmit, u22, u18}
    local v12 = useCallback_3(
        function()
            -- Line: 142
            -- upvalues: u64 (val), u18 (val), FFlagLuaAppNotInterestedFeedbackFormTelemetry (upval), a1 (val)
            -- upvalues: u22 (val), u50 (val)
            if not u64 then
                return
            end

            u18(if not FFlagLuaAppNotInterestedFeedbackFormTelemetry then nil else true)
            a1.onSubmit(u22, u50.current)
        end,
        v11
    )
    local v13 = useAppPolicy(function(a1) -- Line: 150
        return a1.getWebViewSupport()
    end)
    local v14 = {u2, u18}
    v11 = React.useCallback(
        function()
            -- Line: 155
            -- upvalues: AppPage (upval), UrlBuilder (upval), FFlagSignalsNavP3Dispatch (upval)
            -- upvalues: NavigationCommands (upval), u2 (val), NavigateDown (upval), u18 (val)
            -- upvalues: FFlagLuaAppNotInterestedFeedbackFormTelemetry (upval)
            local v1 = {
                name = AppPage.GenericWebPage,
                detail = UrlBuilder.static.about.terms(),
                extraProps = {title = ""},
            }

            if not FFlagSignalsNavP3Dispatch then
                u2(NavigateDown(v1, nil))
            else
                NavigationCommands.down(NavigationCommands.fromLegacyPage(v1), nil)
            end

            u18(if not FFlagLuaAppNotInterestedFeedbackFormTelemetry then nil else false)
        end,
        v14
    )

    if not FFlagLuaAppNotInterestedFeedbackFormTelemetry then
        v1 = nil
    else
        local v15 = {u18}
        v1 = React.useCallback(
            function() -- Line: 177; upvalues: u18 (val)
                u18(false)
            end,
            v15
        )
    end

    local createElement = React.createElement
    local Root = Dialog.Root
    local v16 = {
        DialogTitle = if not a1.dialogTitle then
            nil
        else
            React.createElement(
                Dialog.Title,
                {text = a1.dialogTitle}
            ),
        DialogText = React.createElement(
            Dialog.Text,
            {LayoutOrder = 2, Text = a1.dialogText}
        ),
    }
    v16.DialogContent = React.createElement(
        Dialog.Content,
        {LayoutOrder = 3},
        {
            CheckboxListWrapper = React.createElement(
                "Frame",
                {
                    AutomaticSize = Enum.AutomaticSize.Y,
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    LayoutOrder = 1,
                    Size = UDim2.fromScale(1, 0),
                    [React.Tag] = v8,
                },
                Cryo.Dictionary.union(
                    v7,
                    {
                        Title = React.createElement(
                            Text,
                            {
                                LayoutOrder = 0,
                                AutomaticSize = Enum.AutomaticSize.Y,
                                fontStyle = v3.Typography.TitleLarge,
                                Size = UDim2.fromScale(1, 0),
                                Text = a1.checkboxListTitle,
                                TextWrapped = if not u80 then nil else true,
                                TextXAlignment = Enum.TextXAlignment.Left,
                            }
                        ),
                        UIListLayout = React.createElement(
                            "UIListLayout",
                            {
                                FillDirection = Enum.FillDirection.Vertical,
                                HorizontalAlignment = Enum.HorizontalAlignment.Left,
                                Padding = UDim.new(0, v3.Padding.Medium),
                                SortOrder = Enum.SortOrder.LayoutOrder,
                                VerticalAlignment = Enum.VerticalAlignment.Top,
                            }
                        ),
                    }
                )
            ),
            OtherTextBoxContainer = if not v6 then
                nil
            else
                React.createElement(
                    "Frame",
                    {
                        BorderSizePixel = 0,
                        LayoutOrder = 2,
                        AutomaticSize = Enum.AutomaticSize.Y,
                        BackgroundColor3 = v3.Color.Shift.Shift_200.Color3,
                        BackgroundTransparency = v3.Color.Shift.Shift_200.Transparency,
                        Size = UDim2.fromScale(1, 0),
                    },
                    {
                        InputBox = React.createElement(
                            "TextBox",
                            {
                                AutomaticSize = Enum.AutomaticSize.Y,
                                BackgroundTransparency = 1,
                                ClearTextOnFocus = false,
                                FontFace = normalizeFontFace(v3.Typography.CaptionMedium.Font),
                                LineHeight = v3.LineHeight.LineHeight_140,
                                MultiLine = true,
                                PlaceholderColor3 = v3.Color.Content.Muted.Color3,
                                PlaceholderText = v4.otherPlaceholderText,
                                Size = UDim2.new(1, 0, 0, v3.Size.Size_1000),
                                Text = u50.current,
                                TextColor3 = v3.Color.Content.Default.Color3,
                                TextSize = v3.Typography.CaptionMedium.FontSize,
                                TextTransparency = v3.Color.Content.Default.Transparency,
                                TextTruncate = Enum.TextTruncate.SplitWord,
                                TextWrapped = true,
                                TextXAlignment = Enum.TextXAlignment.Left,
                                TextYAlignment = Enum.TextYAlignment.Top,
                                [React.Change.Text] = v10,
                            },
                            {
                                UISizeConstraint = React.createElement(
                                    "UISizeConstraint",
                                    {MaxSize = Vector2.new((1 / 0), v3.Size.Size_3000)}
                                ),
                            }
                        ),
                        UIPadding = React.createElement(
                            "UIPadding",
                            {
                                PaddingBottom = UDim.new(0, v3.Padding.Small),
                                PaddingLeft = UDim.new(0, v3.Padding.Small),
                                PaddingRight = UDim.new(0, v3.Padding.Small),
                                PaddingTop = UDim.new(0, v3.Padding.Small),
                            }
                        ),
                        UICorner = React.createElement(
                            "UICorner",
                            {CornerRadius = UDim.new(0, v3.Radius.Medium)}
                        ),
                    }
                ),
            UIListLayout = React.createElement(
                "UIListLayout",
                {
                    FillDirection = Enum.FillDirection.Vertical,
                    HorizontalAlignment = Enum.HorizontalAlignment.Center,
                    Padding = UDim.new(0, v3.Padding.XLarge),
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    VerticalAlignment = Enum.VerticalAlignment.Top,
                }
            ),
        }
    )
    v16.DialogActions = React.createElement(
        Dialog.Actions,
        {
            LayoutOrder = 4,
            actions = {
                {
                    isDisabled = not u64,
                    onActivated = v12,
                    text = v4.submitText,
                    variant = ButtonVariant.Standard,
                },
            },
        }
    )
    v16.DisclaimerText = if not FFlagLuaAppMakeDisclaimerOptInForFeedbackForm then
        if not v13 then
            nil
        else
            React.createElement(
                "TextButton",
                {
                    AutomaticSize = Enum.AutomaticSize.Y,
                    BackgroundTransparency = 1,
                    Font = Enum.Font.BuilderSansMedium,
                    LayoutOrder = 5,
                    LineHeight = v3.LineHeight.LineHeight_140,
                    RichText = true,
                    Size = UDim2.fromScale(1, 0),
                    Text = v4.termsOfUseText,
                    TextColor3 = v3.Color.Content.Muted.Color3,
                    TextSize = v3.FontSize.FontSize_300,
                    TextTransparency = v3.Color.Content.Muted.Transparency,
                    TextWrapped = true,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    TextYAlignment = Enum.TextYAlignment.Top,
                    [React.Event.Activated] = v11,
                }
            )
    else
        if not a1.showTermsOfUseDisclaimer or not v13 then
            nil
        else
            React.createElement(
                "TextButton",
                {
                    AutomaticSize = Enum.AutomaticSize.Y,
                    BackgroundTransparency = 1,
                    Font = Enum.Font.BuilderSansMedium,
                    LayoutOrder = 5,
                    LineHeight = v3.LineHeight.LineHeight_140,
                    RichText = true,
                    Size = UDim2.fromScale(1, 0),
                    Text = v4.termsOfUseText,
                    TextColor3 = v3.Color.Content.Muted.Color3,
                    TextSize = v3.FontSize.FontSize_300,
                    TextTransparency = v3.Color.Content.Muted.Transparency,
                    TextWrapped = true,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    TextYAlignment = Enum.TextYAlignment.Top,
                    [React.Event.Activated] = v11,
                }
            )

    return createElement(
        Root,
        {
            hasBackdrop = true,
            onClose = if not FFlagLuaAppNotInterestedFeedbackFormTelemetry then u18 else v1,
        },
        v16
    )
end)