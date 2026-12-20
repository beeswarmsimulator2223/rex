-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AuthSignup.AuthSignup.Components.CollapsingTextInputValidator
-- Decompile time: 29.85 ms

local Parent = script:FindFirstAncestor("AuthSignup").Parent
local Roact = require(Parent.Roact)

require(Parent.React)

local Otter = require(Parent.Otter)
local UIBlox = require(Parent.UIBlox)
local Foundation = require(Parent.Foundation)
local IconSize = Foundation.Enums.IconSize
local Loading = Foundation.Loading
local OpenTypeSupport = UIBlox.Utility.OpenTypeSupport
local withStyle = UIBlox.Style.withStyle
local withLocalization = require(Parent.Localization).withLocalization
local AuthCommon = require(Parent.AuthCommon)
local formatBoldRichText = AuthCommon.Utils.formatBoldRichText
local FitChildren = AuthCommon.Components.FitChildren
local FitTextLabel = AuthCommon.Components.FitTextLabel
local AuthStatefulRoundCornerBorder = AuthCommon.Components.AuthStatefulRoundCornerBorder
local PasswordBox = AuthCommon.Components.PasswordBox
local GenericTextBox = AuthCommon.Components.GenericTextBox
local IssueTracker = AuthCommon.Components.IssueTracker
local InputValidity = AuthCommon.Enums.InputValidity
local RegisterAuditContent = AuthCommon.Components.RegisterAuditContent
local TextInput = Foundation.TextInput
local InputLabel = Foundation.InputLabel
local v1 = Roact.PureComponent:extend("CollapsingTextInputValidator")
local SharedFlags = require(Parent.SharedFlags)
local GetFFlagLuaAppEnable10ftSignUpView = SharedFlags.GetFFlagLuaAppEnable10ftSignUpView
local GetFFlagEnableAuthStatefulTextInputUpdates = SharedFlags.GetFFlagEnableAuthStatefulTextInputUpdates
local FFlagSignUpTrackFailedRequest = SharedFlags.FFlagSignUpTrackFailedRequest
local GetFFlagLuaAppEnableOpenTypeSupport = SharedFlags.GetFFlagLuaAppEnableOpenTypeSupport
local GetFFlagLuaAppEnableOpenTypeSignUpPageFix = SharedFlags.GetFFlagLuaAppEnableOpenTypeSignUpPageFix
local EngineFeature = game:GetEngineFeature("EnableAndroidPasswordSuggestion")
local GetFFlagEnableAuditForSinglePageSignUp = SharedFlags.GetFFlagEnableAuditForSinglePageSignUp
local GetFFlagAuthCollapsingValidatorFoundationInput = SharedFlags.GetFFlagAuthCollapsingValidatorFoundationInput
local FFlagAuthValidatorStyleOverrides = SharedFlags.FFlagAuthValidatorStyleOverrides
local FFlagAuthValidatorRebindTextBoxRef = SharedFlags.FFlagAuthValidatorRebindTextBoxRef

local function computeIsInErrorState(a1, a2)
    -- Line: 149
    -- upvalues: FFlagSignUpTrackFailedRequest (val), InputValidity (val)
    -- types: a1: table, a2: table
    if FFlagSignUpTrackFailedRequest and a1.hasFieldFailed then
        return true
    end

    if not a1.prerequisiteMet then
        return a2.textBoxFocused or a2.interactionBegan and a2.inputTextToValidate ~= ""
    end

    if a2.inputTextToValidate == "" then
        return false
    end

    if a2.isInputTextValid == InputValidity.Invalid then
        return a2.interactionBegan
    end

    return false
end

v1.defaultProps = {prerequisiteMet = true, captureFocusOnTapStart = true}

function v1.init(a1)
    -- Line: 170
    -- upvalues: InputValidity (val), Roact (val), FFlagAuthValidatorRebindTextBoxRef (val)
    -- upvalues: FFlagAuthValidatorStyleOverrides (val), GetFFlagLuaAppEnable10ftSignUpView (val)
    -- upvalues: FFlagSignUpTrackFailedRequest (val), withStyle (val), EngineFeature (val), PasswordBox (val)
    -- upvalues: GenericTextBox (val), GetFFlagLuaAppEnableOpenTypeSupport (val)
    -- upvalues: GetFFlagLuaAppEnableOpenTypeSignUpPageFix (val), OpenTypeSupport (val), TextInput (val)
    local props = a1.props
    a1.state = {
        inputTextToValidate = "",
        validatedInputText = "",
        interactionBegan = false,
        textBoxFocused = false,
        textBoxHover = false,
        issueSummaryHeight = 0,
        issueFullListHeight = 0,
        isInputTextValid = InputValidity.Unvalidated,
    }
    a1.isMounted = false
    a1.frameRef = Roact.createRef()

    if a1:isUsingFoundationTextInput() then
        a1.foundationTextBoxRef = Roact.createRef()
        a1.foundationProxyText = props.prefilledText or ""
        a1.foundationTextBoxProxy = nil
    end

    if FFlagAuthValidatorRebindTextBoxRef and a1.foundationTextBoxRef == nil then
        a1.foundationTextBoxRef = Roact.createRef()
    end

    function a1.getFrameRef() -- Line: 199; upvalues: a1 (val)
        return a1.props.frameRef or a1.frameRef
    end

    local v1, v2 = Roact.createBinding(1)
    a1.issueSummaryTextTransparency = v1
    a1.updateIssueSummaryTextTransparency = v2
    v1, v2 = Roact.createBinding(1)
    a1.issueFullListTextTransparency = v1
    a1.updateIssueFullListTextTransparency = v2
    v1, v2 = Roact.createBinding(1)
    a1.issueCheckmarkTransparency = v1
    a1.updateIssueCheckmarkTransparency = v2
    v1, v2 = Roact.createBinding(UDim2.new(1, 0, 0, 0))
    a1.issueTrackerHeight = v1
    a1.updateIssueTrackerHeight = v2

    function a1.getContentGap()
        -- Line: 211
        -- upvalues: a1 (val), FFlagAuthValidatorStyleOverrides (upval), GetFFlagLuaAppEnable10ftSignUpView (upval)
        local props = a1.props

        if FFlagAuthValidatorStyleOverrides and props.contentGapOverride then
            return props.contentGapOverride
        end

        if GetFFlagLuaAppEnable10ftSignUpView() and props.tokens then
            return props.tokens.boxPadding
        end

        return 5
    end

    a1.issueTrailingPadding = a1.issueTrackerHeight:map(function(a1_2)
        -- Line: 224
        -- upvalues: a1 (val)
        -- types: a1_2: userdata
        return UDim.new(0, -math.max(0, (a1.getContentGap()) - a1_2.Y.Offset))
    end)
    a1.springOptions = {frequency = 3}

    function a1.onSizeChange(a1_2, a2) -- Line: 232; upvalues: a1 (val)
        local AbsoluteSize = a2.AbsoluteSize

        if 0 < AbsoluteSize.X and 0 < AbsoluteSize.Y then
            spawn(function() -- Line: 238; upvalues: a1 (upval), a1_2 (val), AbsoluteSize (val)
                if a1.isMounted then
                    local v1 = a1
                    local v2 = {}
                    v2[a1_2] = AbsoluteSize.Y

                    v1:setState(v2)
                end
            end)
        end
    end

    function a1.onIssueSummarySizeChange(a1_2) -- Line: 248; upvalues: a1 (val)
        a1.onSizeChange("issueSummaryHeight", a1_2)
    end

    function a1.onIssueFullListSizeChange(a1_2) -- Line: 252; upvalues: a1 (val)
        a1.onSizeChange("issueFullListHeight", a1_2)
    end

    function a1.textInputChangedCallback(a1_2) -- Line: 256; upvalues: a1 (val), InputValidity (upval)
        spawn(function() -- Line: 257; upvalues: a1 (upval), a1_2 (val), InputValidity (upval)
            local props = a1.props

            if a1.isMounted then
                local Text = a1_2.Text
                local onInputTextChanged = props.onInputTextChanged

                if onInputTextChanged then
                    onInputTextChanged(Text, InputValidity.Unvalidated)
                end

                a1:setState({
                    interactionBegan = true,
                    inputTextToValidate = Text,
                    isInputTextValid = InputValidity.Unvalidated,
                })
            end
        end)
    end

    function a1.foundationTextInputChangedCallback(a1_2) -- Line: 276; upvalues: a1 (val)
        a1.foundationProxyText = a1_2
        a1.textInputChangedCallback({Text = a1_2})
    end

    function a1.bindFoundationTextBoxProxy() -- Line: 281; upvalues: a1 (val)
        local textBoxRef = a1.props.textBoxRef

        if textBoxRef ~= nil and a1.foundationTextBoxProxy == nil then
            local u5 = {}

            function u5.CaptureFocus() -- Line: 289; upvalues: a1 (upval)
                local current = a1.foundationTextBoxRef.current

                if current and current.focus then
                    current.focus()
                end
            end

            function u5.ReleaseFocus() -- Line: 295; upvalues: a1 (upval)
                local current = a1.foundationTextBoxRef.current

                if current and current.releaseFocus then
                    current.releaseFocus()
                end
            end

            function u5.IsFocused() -- Line: 301; upvalues: a1 (upval)
                local current = a1.foundationTextBoxRef.current

                if current and current.getIsFocused then
                    return current.getIsFocused() == true
                end

                return false
            end

            a1.foundationTextBoxProxy = u5
            textBoxRef.current = u5
            local v1 = {
                __index = function(a1_2, a2) -- Line: 318; upvalues: a1 (upval)
                    if a2 == "Text" then
                        return a1.foundationProxyText or ""
                    end

                    return nil
                end,
                __newindex = function(a1_2, a2, a3) -- Line: 324; upvalues: a1 (upval), u5 (val)
                    if a2 ~= "Text" then
                        rawset(u5, a2, a3)
                        return
                    end

                    local v1 = if typeof(a3) ~= "string" then "" else a3
                    a1.foundationProxyText = v1

                    a1.foundationTextInputChangedCallback(v1)
                end,
            }

            setmetatable(u5, v1)
        end
    end

    function a1.onTextValidated(a1_2, a2, a3) -- Line: 336; upvalues: a1 (val), FFlagSignUpTrackFailedRequest (upval)
        spawn(function()
            -- Line: 337
            -- upvalues: a1 (upval), a1_2 (val), FFlagSignUpTrackFailedRequest (upval), a2 (val), a3 (val)
            local props = a1.props

            if a1.isMounted and a1.state.inputTextToValidate == a1_2 then
                local onInputTextValidated = props.onInputTextValidated

                if onInputTextValidated then
                    if not FFlagSignUpTrackFailedRequest then
                        onInputTextValidated(a1_2, a2)
                    else
                        onInputTextValidated(a1_2, a2, a3)
                    end
                end

                a1:setState({validatedInputText = a1_2, isInputTextValid = a2})
            end
        end)
    end

    function a1.onTextInputBoxFocused() -- Line: 358; upvalues: a1 (val)
        spawn(function() -- Line: 359; upvalues: a1 (upval)
            local props = a1.props

            if a1.isMounted then
                local v1 = a1.getFrameRef()

                if props.textBoxFocusedCallback and v1.current then
                    props.textBoxFocusedCallback(v1.current.AbsolutePosition)
                end

                a1:setState({textBoxFocused = true})
            end
        end)
    end

    function a1.onMouseEnter() -- Line: 374; upvalues: a1 (val)
        if a1.isMounted then
            a1:setState({textBoxHover = true})
        end
    end

    function a1.onMouseLeave() -- Line: 382; upvalues: a1 (val)
        if a1.isMounted then
            a1:setState({textBoxHover = false})
        end
    end

    function a1.onTextInputBoxFocusLost() -- Line: 390; upvalues: a1 (val)
        spawn(function() -- Line: 391; upvalues: a1 (upval)
            local props = a1.props

            if a1.isMounted then
                if props.textBoxFocusLostCallback then
                    props.textBoxFocusLostCallback()
                end

                a1:setState({textBoxFocused = false})
            end
        end)
    end

    function a1.onPositionChanged() -- Line: 405; upvalues: a1 (val)
        spawn(function() -- Line: 406; upvalues: a1 (upval)
            local props = a1.props

            if a1.isMounted and a1.state.textBoxFocused then
                local v1 = a1.getFrameRef()

                if props.focusedTextBoxPositionChangedCallback and v1.current then
                    props.focusedTextBoxPositionChangedCallback(v1.current.AbsolutePosition)
                end
            end
        end)
    end

    function a1.isInErrorState()
        -- Line: 417
        -- upvalues: a1 (val), FFlagSignUpTrackFailedRequest (upval), InputValidity (upval)
        local props = a1.props
        local state = a1.state

        if FFlagSignUpTrackFailedRequest and props.hasFieldFailed then
            return true
        end

        if props.prerequisiteMet then
            if state.inputTextToValidate == "" then
                return false
            end

            if state.isInputTextValid == InputValidity.Invalid then
                return state.interactionBegan
            end

            return false
        end

        local textBoxFocused = state.textBoxFocused

        if not textBoxFocused then
            textBoxFocused = state.interactionBegan

            if textBoxFocused then
                return state.inputTextToValidate ~= ""
            end
        end

        return textBoxFocused
    end

    function a1.textInputBoxWithBorder()
        -- Line: 425
        -- upvalues: withStyle (upval), a1 (val), GetFFlagLuaAppEnable10ftSignUpView (upval), EngineFeature (upval)
        -- upvalues: Roact (upval), PasswordBox (upval), GenericTextBox (upval)
        -- upvalues: GetFFlagLuaAppEnableOpenTypeSupport (upval), GetFFlagLuaAppEnableOpenTypeSignUpPageFix (upval)
        -- upvalues: OpenTypeSupport (upval)
        return withStyle(function(a1_2)
            -- Line: 426
            -- upvalues: a1 (upval), GetFFlagLuaAppEnable10ftSignUpView (upval), EngineFeature (upval), Roact (upval)
            -- upvalues: PasswordBox (upval), GenericTextBox (upval), GetFFlagLuaAppEnableOpenTypeSupport (upval)
            -- upvalues: GetFFlagLuaAppEnableOpenTypeSignUpPageFix (upval), OpenTypeSupport (upval)
            local createElement_2, v1, v2, v3
            local props = a1.props
            local tokens = props.tokens
            local Font = a1_2.Font.Body.Font
            local textBodySize = a1_2.Font.BaseSize * a1_2.Font.Body.RelativeSize

            if GetFFlagLuaAppEnable10ftSignUpView() and tokens then
                textBodySize = tokens.textBodySize
            end

            local Color = a1_2.Theme.TextDefault.Color
            local Transparency = a1_2.Theme.TextDefault.Transparency
            local Color_2 = a1_2.Theme.BackgroundUIContrast.Color
            local Transparency_2 = a1_2.Theme.BackgroundUIContrast.Transparency
            local Color_3 = a1_2.Theme.TextDefault.Color
            local placeholderText = props.placeholderText
            local textInputType = props.textInputType
            local returnKeyType = props.returnKeyType
            local v4 = props.prefilledText or ""

            if textInputType == Enum.TextInputType.Password then
                createElement_2 = Roact.createElement
                v1 = PasswordBox
                v2 = {
                    Text = "",
                    ManualFocusRelease = false,
                    Size = UDim2.new(1, 0, 1, 0),
                    Color = Color_2,
                    Transparency = Transparency_2,
                    TextSize = textBodySize,
                    TextColor = Color,
                    TextTransparency = Transparency,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    PlaceholderText = placeholderText,
                    PlaceholderColor = Color_3,
                    ReturnKeyType = returnKeyType,
                    CaptureFocusOnTapStart = props.captureFocusOnTapStart,
                    Disabled = props.disabled,
                    onChangeText = a1.textInputChangedCallback,
                    onFocused = a1.onTextInputBoxFocused,
                    onFocusLost = a1.onTextInputBoxFocusLost,
                    onMouseEnter = a1.onMouseEnter,
                    onMouseLeave = a1.onMouseLeave,
                    onReturnPressedFromOnScreenKeyboard = props.onReturnPressedFromOnScreenKeyboard,
                    IsKeyboardOverlayUsed = props.IsKeyboardOverlayUsed,
                    TextBoxRef = props.textBoxRef,
                    CentralOverlayBlocksInput = props.centralOverlayBlocksInput,
                    hidePassword = props.hidePassword,
                    onToggleCallback = props.onToggleCallback,
                }
                v3 = EngineFeature

                if v3 then
                    v3 = true

                    if textInputType ~= Enum.TextInputType.NewPassword then
                        v3 = textInputType == Enum.TextInputType.NewPasswordShown
                    end
                end

                v2.IsNewPassword = v3

                return createElement_2(v1, v2)
            end

            if EngineFeature and textInputType == Enum.TextInputType.NewPassword then
                createElement_2 = Roact.createElement
                v1 = PasswordBox
                v2 = {
                    Text = "",
                    ManualFocusRelease = false,
                    Size = UDim2.new(1, 0, 1, 0),
                    Color = Color_2,
                    Transparency = Transparency_2,
                    TextSize = textBodySize,
                    TextColor = Color,
                    TextTransparency = Transparency,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    PlaceholderText = placeholderText,
                    PlaceholderColor = Color_3,
                    ReturnKeyType = returnKeyType,
                    CaptureFocusOnTapStart = props.captureFocusOnTapStart,
                    Disabled = props.disabled,
                    onChangeText = a1.textInputChangedCallback,
                    onFocused = a1.onTextInputBoxFocused,
                    onFocusLost = a1.onTextInputBoxFocusLost,
                    onMouseEnter = a1.onMouseEnter,
                    onMouseLeave = a1.onMouseLeave,
                    onReturnPressedFromOnScreenKeyboard = props.onReturnPressedFromOnScreenKeyboard,
                    IsKeyboardOverlayUsed = props.IsKeyboardOverlayUsed,
                    TextBoxRef = props.textBoxRef,
                    CentralOverlayBlocksInput = props.centralOverlayBlocksInput,
                    hidePassword = props.hidePassword,
                    onToggleCallback = props.onToggleCallback,
                }
                v3 = EngineFeature

                if v3 then
                    v3 = true

                    if textInputType ~= Enum.TextInputType.NewPassword then
                        v3 = textInputType == Enum.TextInputType.NewPasswordShown
                    end
                end

                v2.IsNewPassword = v3

                return createElement_2(v1, v2)
            end

            local createElement = Roact.createElement
            v1 = GenericTextBox
            v2 = {ClearTextOnFocus = false, PaddingX = 12, PaddingY = 7}
            v2.Size = UDim2.new(1, 0, 1, 0)
            v2.Text = v4
            v2.Font = Font
            v2.TextSize = textBodySize
            v2.TextColor = Color
            v2.TextTransparency = Transparency
            v2.TextXAlignment = Enum.TextXAlignment.Left
            v2.Color = Color_2
            v2.Transparency = Transparency_2
            v2.TextInputType = textInputType
            v2.openTypeFeatures = if not GetFFlagLuaAppEnableOpenTypeSupport() then
                nil
            else
                if not GetFFlagLuaAppEnableOpenTypeSignUpPageFix() then
                    nil
                else
                    OpenTypeSupport:getUserNameStylisticAlternative()
            v2.ReturnKeyType = returnKeyType
            v2.PlaceholderText = placeholderText
            v2.PlaceholderColor = Color_3
            v2.onChangeText = a1.textInputChangedCallback
            v2.onFocused = a1.onTextInputBoxFocused
            v2.onFocusLost = a1.onTextInputBoxFocusLost
            v2.onMouseEnter = a1.onMouseEnter
            v2.onMouseLeave = a1.onMouseLeave
            v2.onReturnPressedFromOnScreenKeyboard = props.onReturnPressedFromOnScreenKeyboard
            v2.NextSelectionDown = props.NextSelectionDown
            v2.TextBoxRef = props.textBoxRef

            return createElement(v1, v2)
        end)
    end

    function a1.textInputBoxFoundation()
        -- Line: 521
        -- upvalues: a1 (val), FFlagAuthValidatorStyleOverrides (upval), Roact (upval), TextInput (upval)
        local props = a1.props
        local foundationInputSize = nil
        local foundationIconTrailing = nil

        if FFlagAuthValidatorStyleOverrides then
            foundationInputSize = props.foundationInputSize
            foundationIconTrailing = props.foundationIconTrailing
        end

        return Roact.createElement(
            TextInput,
            {
                LayoutOrder = 1,
                label = "",
                width = UDim.new(1, 0),
                size = foundationInputSize,
                iconTrailing = foundationIconTrailing,
                text = a1.foundationProxyText or "",
                placeholder = props.placeholderText,
                textInputType = props.textInputType,
                hasError = a1.isInErrorState(),
                isDisabled = props.disabled,
                onChanged = a1.foundationTextInputChangedCallback,
                onFocusGained = a1.onTextInputBoxFocused,
                onFocusLost = a1.onTextInputBoxFocusLost,
                onReturnPressed = props.onReturnPressedFromOnScreenKeyboard,
                textBoxRef = a1.foundationTextBoxRef,
                inputRef = props.foundationInputRef,
                NextSelectionDown = props.NextSelectionDown,
            }
        )
    end
end

function v1:isUsingFoundationTextInput()
    -- Line: 554
    -- upvalues: FFlagAuthValidatorStyleOverrides (val), GetFFlagAuthCollapsingValidatorFoundationInput (val)
    local props = self.props

    if FFlagAuthValidatorStyleOverrides then
        return props.useFoundationTextInput
    end

    return props.useFoundationTextInput and GetFFlagAuthCollapsingValidatorFoundationInput()
end

function v1.didMount(a1) -- Line: 563; upvalues: Otter (val), InputValidity (val)
    local props = a1.props
    a1.isMounted = true

    if a1:isUsingFoundationTextInput() then
        a1.bindFoundationTextBoxProxy()
    end

    a1.motor = Otter.createGroupMotor({
        issueSummaryTextTransparency = 1,
        issueFullListTextTransparency = 1,
        issueCheckmarkTransparency = 1,
        issueTrackerHeight = 0,
    })
    a1.motor:onStep(function(a1_2) -- Line: 578; upvalues: a1 (val)
        a1.updateIssueSummaryTextTransparency(a1_2.issueSummaryTextTransparency)
        a1.updateIssueFullListTextTransparency(a1_2.issueFullListTextTransparency)
        a1.updateIssueCheckmarkTransparency(a1_2.issueCheckmarkTransparency)
        a1.updateIssueTrackerHeight(UDim2.new(1, 0, 0, a1_2.issueTrackerHeight))
    end)

    a1.motor:onComplete(function() -- Line: 585; upvalues: a1 (val)
        local props = a1.props

        if props.onAnimationStateChangeCallback then
            props.onAnimationStateChangeCallback(props.textInputType, false)
        end
    end)

    a1.motor:start()

    local prefilledText = props.prefilledText

    if prefilledText and prefilledText ~= "" then
        a1:setState({
            interactionBegan = false,
            inputTextToValidate = prefilledText,
            isInputTextValid = InputValidity.Unvalidated,
        })
    end
end

function v1.didUpdate(a1, a2, a3)
    -- Line: 604
    -- upvalues: FFlagAuthValidatorRebindTextBoxRef (val), FFlagSignUpTrackFailedRequest (val), InputValidity (val)
    -- upvalues: Otter (val)
    -- types: a1: table, a2: table, a3: table
    local props = a1.props

    if a1:isUsingFoundationTextInput() and a2.prefilledText ~= props.prefilledText then
        a1.foundationTextInputChangedCallback(props.prefilledText or "")
    end

    if FFlagAuthValidatorRebindTextBoxRef and a2.useFoundationTextInput ~= props.useFoundationTextInput then
        if not a1:isUsingFoundationTextInput() then
            a1.foundationTextBoxProxy = nil
            a1.foundationProxyText = nil
        else
            a1.bindFoundationTextBoxProxy()
        end
    end

    local textBoxFocused = a1.state.textBoxFocused
    local issueSummaryHeight = a1.state.issueSummaryHeight
    local issueFullListHeight = a1.state.issueFullListHeight
    local showDetailedError = props.showDetailedError
    local v1 = a3.validatedInputText ~= ""
    local v2 = not textBoxFocused or not props.prerequisiteMet
    local v3 = a1.state.validatedInputText ~= ""
    local state = a1.state
    local textBoxFocused_2 = if not FFlagSignUpTrackFailedRequest then
        if props.prerequisiteMet then
            if state.inputTextToValidate ~= "" then
                if state.isInputTextValid ~= InputValidity.Invalid then
                    false
                else
                    state.interactionBegan
            else
                false
        else
            state.textBoxFocused
                or state.interactionBegan and state.inputTextToValidate ~= ""
    else
        if not props.hasFieldFailed then
            if props.prerequisiteMet then
                if state.inputTextToValidate ~= "" then
                    if state.isInputTextValid ~= InputValidity.Invalid then
                        false
                    else
                        state.interactionBegan
                else
                    false
            else
                state.textBoxFocused
                    or state.interactionBegan and state.inputTextToValidate ~= ""
        else
            true
    local textBoxFocused_3 = if not FFlagSignUpTrackFailedRequest then
        if a2.prerequisiteMet then
            if a3.inputTextToValidate ~= "" then
                if a3.isInputTextValid ~= InputValidity.Invalid then
                    false
                else
                    a3.interactionBegan
            else
                false
        else
            a3.textBoxFocused or a3.interactionBegan and a3.inputTextToValidate ~= ""
    else
        if not a2.hasFieldFailed then
            if a2.prerequisiteMet then
                if a3.inputTextToValidate ~= "" then
                    if a3.isInputTextValid ~= InputValidity.Invalid then
                        false
                    else
                        a3.interactionBegan
                else
                    false
            else
                a3.textBoxFocused or a3.interactionBegan and a3.inputTextToValidate ~= ""
        else
            true

    if showDetailedError and textBoxFocused_2 then
        v2 = false
        v3 = true
    end

    local v4 = if textBoxFocused then
        if not props.prerequisiteMet then issueSummaryHeight else issueFullListHeight
    else
        if not showDetailedError then
            if not textBoxFocused_2 then 0 else issueSummaryHeight
        else
            if not textBoxFocused_2 then
                if not textBoxFocused_2 then 0 else issueSummaryHeight
            else
                if not props.prerequisiteMet then issueSummaryHeight else issueFullListHeight
    local v5 = false

    if props.pillClicked then
        issueSummaryHeight = 0
        v4 = 0
        local resetPillClicked = props.resetPillClicked

        assert(resetPillClicked, "pillClicked requires resetPillClicked")
        resetPillClicked()

        v5 = true
    end

    if textBoxFocused == a3.textBoxFocused and v1 == v3 then
        if showDetailedError and textBoxFocused_2 then
            a1.motor:setGoal({
                issueSummaryTextTransparency = Otter.spring(if not v2 then 1 else 0, a1.springOptions),
                issueFullListTextTransparency = Otter.spring(if not v2 then 0 else 1, a1.springOptions),
                issueCheckmarkTransparency = Otter.spring(if not v3 then 1 else 0, a1.springOptions),
                issueTrackerHeight = Otter.spring(v4, a1.springOptions),
            })

            if not props.onAnimationStateChangeCallback then
                return
            end

            props.onAnimationStateChangeCallback(props.textInputType, true)

            return
        end

        if textBoxFocused_2 == textBoxFocused_3 then
            if issueSummaryHeight ~= a3.issueSummaryHeight
                or issueFullListHeight ~= a3.issueFullListHeight then
                if not v5 then
                    a1.motor:setGoal({issueTrackerHeight = Otter.instant(v4)})
                else
                    a1.motor:setGoal({issueTrackerHeight = Otter.spring(v4, a1.springOptions)})
                end

                if props.onAnimationStateChangeCallback then
                    props.onAnimationStateChangeCallback(props.textInputType, true)
                end
            end

            return
        end
    end

    a1.motor:setGoal({
        issueSummaryTextTransparency = Otter.spring(if not v2 then 1 else 0, a1.springOptions),
        issueFullListTextTransparency = Otter.spring(if not v2 then 0 else 1, a1.springOptions),
        issueCheckmarkTransparency = Otter.spring(if not v3 then 1 else 0, a1.springOptions),
        issueTrackerHeight = Otter.spring(v4, a1.springOptions),
    })

    if not props.onAnimationStateChangeCallback then
        return
    end

    props.onAnimationStateChangeCallback(props.textInputType, true)
end

function v1.willUnmount(a1) -- Line: 708
    local props = a1.props
    a1.isMounted = false

    a1.motor:destroy()

    if a1.foundationTextBoxProxy ~= nil
        and props.textBoxRef ~= nil
        and props.textBoxRef.current == a1.foundationTextBoxProxy then
        props.textBoxRef.current = nil
        a1.foundationTextBoxProxy = nil
    end
end

function v1.render(a1)
    -- Line: 723
    -- upvalues: AuthStatefulRoundCornerBorder (val), FFlagAuthValidatorRebindTextBoxRef (val)
    -- upvalues: FFlagAuthValidatorStyleOverrides (val), withStyle (val), GetFFlagLuaAppEnable10ftSignUpView (val)
    -- upvalues: withLocalization (val), Roact (val), FitChildren (val), InputLabel (val), formatBoldRichText (val)
    -- upvalues: FitTextLabel (val), Loading (val), IconSize (val), GetFFlagEnableAuditForSinglePageSignUp (val)
    -- upvalues: RegisterAuditContent (val), GetFFlagEnableAuthStatefulTextInputUpdates (val), IssueTracker (val)
    -- upvalues: FFlagSignUpTrackFailedRequest (val)
    local props = a1.props
    local layoutOrder = props.layoutOrder
    local titleTextKey = props.titleTextKey
    local summaryErrorTextKey = props.summaryErrorTextKey
    local validator = props.validator
    local validatorAdditionalProps = props.validatorAdditionalProps
    local inputTextToValidate = a1.state.inputTextToValidate
    local tokens = props.tokens

    if not props.prerequisiteMet then
        inputTextToValidate = ""
    end

    local Default = AuthStatefulRoundCornerBorder.BorderState.Default

    if a1.isInErrorState() then
        Default = AuthStatefulRoundCornerBorder.BorderState.Error
    elseif a1.state.textBoxFocused then
        Default = AuthStatefulRoundCornerBorder.BorderState.Focused
    elseif a1.state.textBoxHover then
        Default = AuthStatefulRoundCornerBorder.BorderState.Hover
    end

    local u34 = a1:isUsingFoundationTextInput()

    if FFlagAuthValidatorRebindTextBoxRef and u34 and a1.foundationProxyText == nil then
        a1.foundationProxyText = a1.state.inputTextToValidate
    end

    local paddingTopOverride = nil
    local useTrailingPadding = nil
    local colorContentOverride = nil
    local useFoundationTitle = nil
    local foundationTitleIsRequired = nil
    local u58 = nil
    local foundationTitleSize = nil

    if FFlagAuthValidatorStyleOverrides then
        paddingTopOverride = props.paddingTopOverride
        useTrailingPadding = props.useTrailingPadding
        colorContentOverride = props.colorContentOverride
        useFoundationTitle = props.useFoundationTitle
        foundationTitleSize = props.foundationTitleSize
        foundationTitleIsRequired = props.foundationTitleIsRequired
        u58 = props.foundationTitleIsBold == true
    end

    return (withStyle(function(a1_2)
        -- Line: 768
        -- upvalues: a1 (val), GetFFlagLuaAppEnable10ftSignUpView (upval), tokens (val), withLocalization (upval)
        -- upvalues: titleTextKey (val), summaryErrorTextKey (val), Roact (upval), FitChildren (upval)
        -- upvalues: layoutOrder (val), paddingTopOverride (ref), useTrailingPadding (ref), props (val)
        -- upvalues: useFoundationTitle (ref), InputLabel (upval), u58 (ref), formatBoldRichText (upval)
        -- upvalues: foundationTitleIsRequired (ref), foundationTitleSize (ref), FitTextLabel (upval), u34 (val)
        -- upvalues: AuthStatefulRoundCornerBorder (upval), Default (ref), Loading (upval), IconSize (upval)
        -- upvalues: GetFFlagEnableAuditForSinglePageSignUp (upval), RegisterAuditContent (upval)
        -- upvalues: GetFFlagEnableAuthStatefulTextInputUpdates (upval), IssueTracker (upval), validator (val)
        -- upvalues: validatorAdditionalProps (val), inputTextToValidate (ref), FFlagSignUpTrackFailedRequest (upval)
        -- upvalues: colorContentOverride (ref)
        local textCaptionHeaderSize = a1_2.Font.BaseSize
            * a1_2.Font.CaptionHeader.RelativeSize
        local u9 = a1.getContentGap()

        if GetFFlagLuaAppEnable10ftSignUpView() and tokens then
            textCaptionHeaderSize = tokens.textCaptionHeaderSize
        end

        return (withLocalization({titleText = titleTextKey, summaryErrorText = summaryErrorTextKey})(function(a1_3)
            -- Line: 779
            -- upvalues: Roact (upval), FitChildren (upval), layoutOrder (upval), a1 (upval), u9 (val)
            -- upvalues: paddingTopOverride (upval), useTrailingPadding (upval), props (upval)
            -- upvalues: useFoundationTitle (upval), InputLabel (upval), u58 (upval), formatBoldRichText (upval)
            -- upvalues: foundationTitleIsRequired (upval), foundationTitleSize (upval), FitTextLabel (upval)
            -- upvalues: a1_2 (val), textCaptionHeaderSize (ref), u34 (upval), AuthStatefulRoundCornerBorder (upval)
            -- upvalues: GetFFlagLuaAppEnable10ftSignUpView (upval), tokens (upval), Default (upval), Loading (upval)
            -- upvalues: IconSize (upval), GetFFlagEnableAuditForSinglePageSignUp (upval), RegisterAuditContent (upval)
            -- upvalues: titleTextKey (upval), GetFFlagEnableAuthStatefulTextInputUpdates (upval), IssueTracker (upval)
            -- upvalues: validator (upval), validatorAdditionalProps (upval), inputTextToValidate (upval)
            -- upvalues: FFlagSignUpTrackFailedRequest (upval), colorContentOverride (upval)
            local v1, v2
            local createElement = Roact.createElement
            local FitFrame = FitChildren.FitFrame
            local v3 = {
                LayoutOrder = layoutOrder,
                Size = UDim2.new(1, 0, 0, 0),
                fitAxis = FitChildren.FitAxis.Height,
                BackgroundTransparency = 1,
            }
            v3[Roact.Ref] = (a1.getFrameRef())
            v3[Roact.Change.AbsolutePosition] = a1.onPositionChanged
            local v4 = {
                UIListLayout = Roact.createElement(
                    "UIListLayout",
                    {
                        FillDirection = Enum.FillDirection.Vertical,
                        SortOrder = Enum.SortOrder.LayoutOrder,
                        Padding = UDim.new(0, u9),
                    }
                ),
            }
            local createElement_3 = Roact.createElement
            local v5 = {
                PaddingTop = UDim.new(0, if not paddingTopOverride then 5 else paddingTopOverride),
            }
            local issueTrailingPadding = if not useTrailingPadding then
                UDim.new(0, if not props.paddingBottomOverride then 5 else props.paddingBottomOverride)
            else
                a1.issueTrailingPadding
            v5.PaddingBottom = issueTrailingPadding
            v4.Padding = createElement_3("UIPadding", v5)

            if not useFoundationTitle then
                v1 = Roact.createElement(
                    FitTextLabel,
                    {
                        LayoutOrder = 0,
                        BackgroundTransparency = 1,
                        TextWrapped = true,
                        Size = UDim2.new(1, 0, 0, 0),
                        fitAxis = FitChildren.FitAxis.Height,
                        Text = a1_3.titleText or "",
                        Font = a1_2.Font.CaptionHeader.Font,
                        TextSize = textCaptionHeaderSize,
                        TextColor3 = a1_2.Theme.TextEmphasis.Color,
                        TextTransparency = a1_2.Theme.TextEmphasis.Transparency,
                        TextXAlignment = Enum.TextXAlignment.Left,
                    }
                )
            else
                local createElement_4 = Roact.createElement
                v5 = {
                    LayoutOrder = 0,
                    Text = if not u58 then
                        a1_3.titleText or ""
                    else
                        formatBoldRichText(a1_3.titleText or ""),
                    RichText = u58,
                    isRequired = foundationTitleIsRequired,
                    size = foundationTitleSize,
                }
                v1 = createElement_4(InputLabel, v5)
            end

            v4.Title = v1

            if not u34 then
                local createElement_6 = Roact.createElement
                v5 = {
                    layoutOrder = 1,
                    size = UDim2.new(1, 0, 0, if not GetFFlagLuaAppEnable10ftSignUpView() then 36 else if not tokens then 36 else tokens.textboxHeight),
                    borderState = Default,
                }
                v2 = {
                    textbox = Roact.createElement(a1.textInputBoxWithBorder),
                    loadingSpinner = if not props.shouldShowLoadingIcon then
                        nil
                    else
                        Roact.createElement(
                            Loading,
                            {
                                size = IconSize.Small,
                                Position = UDim2.new(1, -22, 0.5, 0),
                                AnchorPoint = Vector2.new(0.5, 0.5),
                            }
                        ),
                }
                v1 = createElement_6(AuthStatefulRoundCornerBorder, v5, v2)
            else
                v1 = Roact.createElement(a1.textInputBoxFoundation)
            end

            v4.TextInputBox = v1
            v4.RegisterTitleAuditContent = if not GetFFlagEnableAuditForSinglePageSignUp()
                or not props.enableAuditContentCapture or not RegisterAuditContent then
                nil
            else
                Roact.createElement(
                    RegisterAuditContent,
                    {translationKey = titleTextKey, translatedSourceString = a1_3.titleText}
                )
            local createElement_9 = Roact.createElement
            v5 = {
                LayoutOrder = 2,
                BackgroundTransparency = 1,
                ClipsDescendants = true,
                Size = a1.issueTrackerHeight,
            }
            v2 = {}
            local createElement_10 = Roact.createElement
            local v6 = {PaddingRight = UDim.new(0, 12)}
            local v7 = if not GetFFlagEnableAuthStatefulTextInputUpdates() then
                UDim.new(0, 12)
            else
                UDim.new(0, 0)
            v6.PaddingLeft = v7
            v2.Padding = createElement_10("UIPadding", v6)
            local createElement_11 = Roact.createElement
            local FitFrame_2 = FitChildren.FitFrame
            v6 = {
                LayoutOrder = 2,
                Size = UDim2.new(1, 0, 0, 0),
                fitAxis = FitChildren.FitAxis.Height,
                BackgroundTransparency = 1,
            }
            v6[Roact.Change.AbsoluteSize] = a1.onIssueSummarySizeChange
            v7 = {}
            local v8 = a1.isInErrorState()
                and Roact.createElement(
                    FitTextLabel,
                    {
                        BackgroundTransparency = 1,
                        TextWrapped = true,
                        Size = UDim2.new(1, 0, 0, 0),
                        fitAxis = FitChildren.FitAxis.Height,
                        Text = a1_3.summaryErrorText or "",
                        Font = a1_2.Font.CaptionBody.Font,
                        TextSize = a1_2.Font.BaseSize * a1_2.Font.CaptionBody.RelativeSize,
                        TextColor3 = a1_2.Theme.Alert.Color,
                        TextTransparency = a1.issueSummaryTextTransparency,
                        TextXAlignment = Enum.TextXAlignment.Left,
                    }
                )
            v7.IssueSummaryText = v8
            v2.IssueSummaryWrapper = createElement_11(FitFrame_2, v6, v7)
            local createElement_13 = Roact.createElement
            local FitFrame_3 = FitChildren.FitFrame
            v6 = {
                LayoutOrder = 2,
                Size = UDim2.new(1, 0, 0, 0),
                fitAxis = FitChildren.FitAxis.Height,
                BackgroundTransparency = 1,
            }
            v6[Roact.Change.AbsoluteSize] = a1.onIssueFullListSizeChange
            v7 = {}
            local createElement_14 = Roact.createElement
            local v9 = {
                validator = validator,
                validatorAdditionalProps = validatorAdditionalProps,
                textToValidate = inputTextToValidate,
                onTextValidated = a1.onTextValidated,
                contentTransparency = a1.issueFullListTextTransparency,
                checkmarkTransparency = a1.issueCheckmarkTransparency,
                updateIssueCondition = props.updateIssueCondition,
                debounceTime = if not FFlagSignUpTrackFailedRequest then nil else props.debounceTime,
                colorContentOverride = colorContentOverride,
            }
            v7.IssueTracker = createElement_14(IssueTracker, v9)
            v2.IssueTrackerWrapper = createElement_13(FitFrame_3, v6, v7)
            v4.AnimatedWrapper = createElement_9("Frame", v5, v2)

            return createElement(FitFrame, v3, v4)
        end))
    end))
end

return v1