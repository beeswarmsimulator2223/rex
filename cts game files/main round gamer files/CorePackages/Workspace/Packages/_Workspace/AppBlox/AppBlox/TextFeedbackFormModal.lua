-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppBlox.AppBlox.TextFeedbackFormModal
-- Decompile time: 15.00 ms

local Parent = script:FindFirstAncestor("AppBlox").Parent
local CentralOverlay = require(Parent.CentralOverlay)
local Foundation = require(Parent.Foundation)
local normalizeFontFace = Foundation.Utility.normalizeFontFace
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
local Dialog = Foundation.Dialog
local useTokens = Foundation.Hooks.useTokens
local useLocalization = Localization.Hooks.useLocalization
local NavigateDown = NavigationRodux.Thunks.NavigateDown
local FFlagSignalsNavP3Dispatch = SharedFlags.FFlagSignalsNavP3Dispatch
local u55 = game:DefineFastFlag("LuaAppTextFeedbackFormModalStandardInput", false)
local NavigationCommands = if not FFlagSignalsNavP3Dispatch then
    nil
else
    require(Parent.RobloxAppNavigation).NavigationCommands
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch
local AppPage = RobloxAppEnums.AppPage
local useAppPolicy = UniversalAppPolicy.useAppPolicy
local UrlBuilder = UrlBuilder_2.UrlBuilder

return React.memo(function(a1)
    -- Line: 48
    -- upvalues: useDispatch (val), useTokens (val), useLocalization (val), React (val), CloseCentralOverlay (val)
    -- upvalues: useAppPolicy (val), AppPage (val), UrlBuilder (val), FFlagSignalsNavP3Dispatch (val)
    -- upvalues: NavigationCommands (val), NavigateDown (val), Dialog (val), u55 (val), normalizeFontFace (val)
    -- upvalues: ButtonVariant (val)
    -- types: a1: table
    local u2 = useDispatch()
    local v1 = useTokens()
    local v2 = useLocalization({
        submitText = "CommonUI.Controls.Action.Submit",
        defaultPlaceholderText = "Feature.GameDetails.Label.TellUsMorePlaceholder",
        termsOfUseText = {
            "Feature.GameDetails.Message.AnonymousFeedbackTermsOfUse",
            underlineStart = "<u>",
            underlineEnd = "</u>",
        },
    })
    local u15 = React.useRef("")
    local u19, u20 = React.useState(false)
    local useCallback = React.useCallback
    local v3 = {u2, a1.onClose}
    local u27 = useCallback(
        function(a1_2) -- Line: 64; upvalues: u2 (val), CloseCentralOverlay (upval), a1 (val); types: a1_2: boolean?
            u2(CloseCentralOverlay())

            if a1.onClose then
                a1.onClose(a1_2)
            end
        end,
        v3
    )
    local v4 = React.useCallback(
        function(a1) -- Line: 72; upvalues: u15 (val), u20 (val); types: a1: userdata?
            if not a1 then
                return
            end

            if 500 < (a1.Text:len()) then
                a1.Text = a1.Text:sub(1, 500)
            end

            u15.current = a1.Text
            u20(10 <= (a1.Text:len()))
        end,
        {}
    )
    local useCallback_3 = React.useCallback
    local v5 = {u19, a1.onSubmit, u27}
    v3 = useCallback_3(
        function() -- Line: 85; upvalues: u19 (val), u27 (val), a1 (val), u15 (val)
            if not u19 then
                return
            end

            u27(true)
            a1.onSubmit(u15.current)
        end,
        v5
    )
    local v6 = useAppPolicy(function(a1) -- Line: 94
        return a1.getWebViewSupport()
    end)
    local v7 = {u2, u27}
    v5 = React.useCallback(
        function()
            -- Line: 99
            -- upvalues: AppPage (upval), UrlBuilder (upval), FFlagSignalsNavP3Dispatch (upval)
            -- upvalues: NavigationCommands (upval), u2 (val), NavigateDown (upval), u27 (val)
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

            u27(false)
        end,
        v7
    )
    local v8 = {u27}
    local v9 = React.useCallback(
        function() -- Line: 122; upvalues: u27 (val)
            u27(false)
        end,
        v8
    )
    local createElement = React.createElement
    local Root = Dialog.Root
    local v10 = {
        DialogTitle = React.createElement(
            Dialog.Title,
            {text = a1.dialogTitle}
        ),
    }
    v10.DialogText = if not a1.dialogText then
        nil
    else
        React.createElement(
            Dialog.Text,
            {LayoutOrder = 2, Text = a1.dialogText}
        )
    local createElement_4 = React.createElement
    local Content = Dialog.Content
    local v11 = {}
    local createElement_5 = React.createElement
    local v12 = {
        BorderSizePixel = 0,
        AutomaticSize = Enum.AutomaticSize.Y,
        BackgroundColor3 = if not u55 then v1.Color.Shift.Shift_200.Color3 else nil,
        BackgroundTransparency = if not u55 then v1.Color.Shift.Shift_200.Transparency else 1,
        Size = UDim2.fromScale(1, 0),
    }
    local v13 = {}
    local createElement_6 = React.createElement
    local v14 = {
        AutomaticSize = Enum.AutomaticSize.Y,
        BackgroundTransparency = 1,
        ClearTextOnFocus = false,
        FontFace = normalizeFontFace(if not u55 then v1.Typography.CaptionMedium.Font else v1.Typography.BodyMedium.Font),
    }
    local LineHeight = if not u55 then
        v1.LineHeight.LineHeight_140
    else
        v1.Typography.BodyMedium.LineHeight
    v14.LineHeight = LineHeight
    v14.MultiLine = true
    v14.PlaceholderColor3 = v1.Color.Content.Muted.Color3
    local placeholderText = a1.placeholderText or v2.defaultPlaceholderText
    v14.PlaceholderText = placeholderText
    v14.Size = UDim2.new(1, 0, 0, v1.Size.Size_1000)
    v14.Text = u15.current
    local Color3_2 = if not u55 then
        v1.Color.Content.Default.Color3
    else
        v1.Color.Content.Emphasis.Color3
    v14.TextColor3 = Color3_2
    local FontSize = if not u55 then
        v1.Typography.CaptionMedium.FontSize
    else
        v1.Typography.BodyMedium.FontSize
    v14.TextSize = FontSize
    local Transparency_2 = if not u55 then
        v1.Color.Content.Default.Transparency
    else
        v1.Color.Content.Emphasis.Transparency
    v14.TextTransparency = Transparency_2
    v14.TextTruncate = Enum.TextTruncate.SplitWord
    v14.TextWrapped = true
    v14.TextXAlignment = Enum.TextXAlignment.Left
    v14.TextYAlignment = Enum.TextYAlignment.Top
    v14[React.Change.Text] = v4
    v13.InputBox = createElement_6(
        "TextBox",
        v14,
        {
            UISizeConstraint = React.createElement(
                "UISizeConstraint",
                {MaxSize = Vector2.new((1 / 0), v1.Size.Size_3000)}
            ),
        }
    )
    v13.UIPadding = React.createElement(
        "UIPadding",
        {
            PaddingBottom = UDim.new(0, v1.Padding.Small),
            PaddingLeft = UDim.new(0, v1.Padding.Small),
            PaddingRight = UDim.new(0, v1.Padding.Small),
            PaddingTop = UDim.new(0, v1.Padding.Small),
        }
    )
    v13.UICorner = React.createElement(
        "UICorner",
        {CornerRadius = UDim.new(0, v1.Radius.Medium)}
    )
    v13.UIStroke = if not u55 then
        nil
    else
        React.createElement(
            "UIStroke",
            {
                Color = v1.Color.Stroke.Emphasis.Color3,
                Transparency = v1.Color.Stroke.Emphasis.Transparency,
                Thickness = v1.Stroke.Standard,
                BorderStrokePosition = Enum.BorderStrokePosition.Inner,
            }
        )
    v11.TextBoxContainer = createElement_5("Frame", v12, v13)
    v10.DialogContent = createElement_4(
        Content,
        {LayoutOrder = 3},
        v11
    )
    local createElement_11 = React.createElement
    local Actions = Dialog.Actions
    local v15 = {LayoutOrder = 4}
    v11 = {}
    local v16 = {isDisabled = not u19, onActivated = v3, text = v2.submitText}
    local buttonVariant = a1.buttonVariant or ButtonVariant.Standard
    v16.variant = buttonVariant
    v11[1] = v16
    v15.actions = v11
    v10.DialogActions = createElement_11(Actions, v15)
    v10.DisclaimerText = if not a1.showTermsOfUseDisclaimer or not v6 then
        nil
    else
        React.createElement(
            "TextButton",
            {
                AutomaticSize = Enum.AutomaticSize.Y,
                BackgroundTransparency = 1,
                Font = Enum.Font.BuilderSansMedium,
                LayoutOrder = 5,
                LineHeight = v1.LineHeight.LineHeight_140,
                RichText = true,
                Size = UDim2.fromScale(1, 0),
                Text = v2.termsOfUseText,
                TextColor3 = v1.Color.Content.Muted.Color3,
                TextSize = v1.FontSize.FontSize_300,
                TextTransparency = v1.Color.Content.Muted.Transparency,
                TextWrapped = true,
                TextXAlignment = Enum.TextXAlignment.Left,
                TextYAlignment = Enum.TextYAlignment.Top,
                [React.Event.Activated] = v5,
            }
        )

    return createElement(
        Root,
        {hasBackdrop = true, onClose = v9},
        v10
    )
end)