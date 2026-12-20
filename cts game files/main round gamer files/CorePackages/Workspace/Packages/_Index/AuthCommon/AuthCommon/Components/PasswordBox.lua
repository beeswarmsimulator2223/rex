-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AuthCommon.AuthCommon.Components.PasswordBox
-- Decompile time: 11.94 ms

local UserInputService = game:GetService("UserInputService")
local AuthCommon = script:FindFirstAncestor("AuthCommon")
local Parent = AuthCommon.Parent
local RoactRodux = require(Parent.RoactRodux)
local RoactAppExperiment = require(Parent.RoactAppExperiment)
local Roact = require(Parent.Roact)
local UIBlox = require(Parent.UIBlox)
local normalizeFontFace = require(Parent.Foundation).Utility.normalizeFontFace
local withStyle = UIBlox.Style.withStyle
local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel
local GetImageData = require(Parent.RobloxAppAssets).GetImageData
local AreaTest = require(AuthCommon.Utils.AreaTest)
local withSelectionCursorProvider = UIBlox.App.SelectionImage.withSelectionCursorProvider
local CursorKind = UIBlox.App.SelectionImage.CursorKind
local OpenTypeSupport = UIBlox.Utility.OpenTypeSupport
local GetFFlagLuaAppFixSelectionCursor = require(Parent.SharedFlags).GetFFlagLuaAppFixSelectionCursor
local GetFFlagEnableTextFieldContentType = require(Parent.SharedFlags).GetFFlagEnableTextFieldContentType
local GetFFlagLuaAppEnableOpenTypeSupport = require(Parent.SharedFlags).GetFFlagLuaAppEnableOpenTypeSupport
local EngineFeature = game:GetEngineFeature("GuiObjectInputSink")
local u71 = game:DefineFastFlag("EnableKeyboardVisibilityCheckOnPasswordFocus", false)
local EngineFeature_2 = game:GetEngineFeature("EnableAndroidPasswordSuggestion")
local FFlagAndroidPasswordSuggestionExperimentEnrollmentBypass = require(Parent.SharedFlags).FFlagAndroidPasswordSuggestionExperimentEnrollmentBypass
local FStringLuaMultiPageSignupIxpLayer = require(Parent.SharedFlags).FStringLuaMultiPageSignupIxpLayer
local v1 = Roact.PureComponent:extend("PasswordBox")

function v1.init(a1) -- Line: 95; upvalues: Roact (val), AreaTest (val), u71 (val), UserInputService (val)
    a1.state = {hidePassword = true, containerSize = Vector2.new(0, 0)}

    function a1.getHidePassword() -- Line: 102; upvalues: a1 (val)
        local props = a1.props

        if props.hidePassword ~= nil then
            return props.hidePassword
        end

        return a1.state.hidePassword
    end

    a1.isMounted = false
    a1.passwordBoxRef = Roact.createRef()
    local u13 = Roact.createRef()

    function a1.getPasswordTextBoxRef() -- Line: 115; upvalues: a1 (val), u13 (val)
        return a1.props.TextBoxRef or u13
    end

    function a1.isTouchPositionInPasswordBox(a1_2) -- Line: 120; upvalues: a1 (val), AreaTest (upval)
        if not a1.passwordBoxRef.current then
            return false
        end

        local AbsolutePosition = a1.passwordBoxRef.current.AbsolutePosition

        return AreaTest.IsPointInRect(Rect.new(AbsolutePosition, AbsolutePosition + a1.passwordBoxRef.current.AbsoluteSize), a1_2)
    end

    a1.tapBeganInTextbox = false

    function a1.tapEventBegan(a1_2, a2) -- Line: 134; upvalues: a1 (val), u71 (upval), UserInputService (upval)
        local props = a1.props

        if props.CentralOverlayBlocksInput
            and props.centralOverlay
            and props.centralOverlay.OverlayType ~= nil then
            return
        end

        if u71 and not UserInputService.OnScreenKeyboardVisible then
            return
        end

        a1.tapBeganInTextbox = a1.isTouchPositionInPasswordBox(a1_2)
        local current = a1.getPasswordTextBoxRef().current
        local FocusedTextBox = UserInputService:GetFocusedTextBox()

        if current
            and FocusedTextBox ~= current
            and a1.tapBeganInTextbox
            and props.CaptureFocusOnTapStart then
            if FocusedTextBox then
                FocusedTextBox:ReleaseFocus()
            end

            current:CaptureFocus()
        end
    end

    function a1.tapEventEnded(a1_2, a2) -- Line: 169; upvalues: a1 (val), UserInputService (upval)
        if a1.tapBeganInTextbox then
            a1.tapBeganInTextbox = false
            return
        end

        local FocusedTextBox = UserInputService:GetFocusedTextBox()
        local current = a1.getPasswordTextBoxRef().current

        if FocusedTextBox and FocusedTextBox == current then
            if not a1.isTouchPositionInPasswordBox(a1_2) then
                current:ReleaseFocus()
            end
        end
    end

    function a1.onAbsoluteSizeChanged(a1_2) -- Line: 187; upvalues: a1 (val)
        local containerSize = a1.state.containerSize
        local AbsoluteSize = a1_2.AbsoluteSize

        if 0 < AbsoluteSize.X and 0 < AbsoluteSize.Y and containerSize ~= AbsoluteSize then
            spawn(function() -- Line: 193; upvalues: a1 (upval), AbsoluteSize (val)
                if a1.isMounted then
                    a1:setState({containerSize = AbsoluteSize})
                end
            end)
        end
    end

    function a1.onTogglerActivated(a1_2) -- Line: 203; upvalues: a1 (val)
        local onToggleCallback = a1.props.onToggleCallback
        local v1 = a1.getHidePassword()

        if onToggleCallback then
            onToggleCallback(v1)
        end

        if a1.isMounted then
            a1:setState({hidePassword = not v1})
        end
    end

    function a1.shouldTakeInput(a1_2) -- Line: 219; upvalues: a1 (val)
        local props = a1.props

        if props.Disabled then
            return false
        end

        local v1 = true

        if a1_2.UserInputType ~= Enum.UserInputType.MouseButton1 then
            v1 = a1_2.UserInputType == Enum.UserInputType.Touch
        end

        return not props.ManualFocusRelease and v1
    end
end

v1.defaultProps = {
    PaddingX = 10,
    PaddingY = 7,
    ClearTextOnFocus = false,
    IsKeyboardOverlayUsed = true,
    TextXAlignment = Enum.TextXAlignment.Left,
}

function v1.didMount(a1) -- Line: 240; upvalues: UserInputService (val)
    local props = a1.props
    a1.isMounted = true

    if props.IsKeyboardOverlayUsed then
        a1.inputBeganConnection = UserInputService.InputBegan:Connect(function(a1_2, a2)
            -- Line: 245
            -- upvalues: a1 (val)
            if a1.shouldTakeInput(a1_2) then
                a1.tapEventBegan(a1_2.Position, a2)
            end
        end)
        a1.inputEndedConnection = UserInputService.InputEnded:Connect(function(a1_2, a2)
            -- Line: 251
            -- upvalues: a1 (val)
            if a1.shouldTakeInput(a1_2) then
                a1.tapEventEnded(a1_2.Position, a2)
            end
        end)
    end
end

function v1.willUnmount(a1) -- Line: 259
    local props = a1.props
    a1.isMounted = false

    if props.IsKeyboardOverlayUsed then
        if a1.inputBeganConnection then
            a1.inputBeganConnection:disconnect()
        end

        if a1.inputEndedConnection then
            a1.inputEndedConnection:disconnect()
        end
    end
end

function v1.render(a1)
    -- Line: 272
    -- upvalues: GetFFlagLuaAppFixSelectionCursor (val), withSelectionCursorProvider (val)
    if GetFFlagLuaAppFixSelectionCursor() then
        return withSelectionCursorProvider(function(a1_2) -- Line: 274; upvalues: a1 (val)
            return a1:renderWithSelectionCursor(a1_2)
        end)
    end

    return a1:renderWithSelectionCursor(nil)
end

function v1:renderWithSelectionCursor(a2)
    -- Line: 283
    -- upvalues: EngineFeature_2 (val), GetFFlagEnableTextFieldContentType (val), withStyle (val)
    -- upvalues: GetFFlagLuaAppFixSelectionCursor (val), CursorKind (val), Roact (val), ImageSetLabel (val)
    -- upvalues: GetImageData (val), normalizeFontFace (val), EngineFeature (val)
    -- upvalues: GetFFlagLuaAppEnableOpenTypeSupport (val), OpenTypeSupport (val)
    local NewPassword, NewPasswordShown
    local props = self.props
    local Size = props.Size
    local Position = props.Position
    local LayoutOrder = props.LayoutOrder
    local Text = props.Text
    local TextSize = props.TextSize
    local PlaceholderText = props.PlaceholderText
    local TextXAlignment = props.TextXAlignment
    local TextColor = props.TextColor
    local PlaceholderColor = props.PlaceholderColor
    local ClearTextOnFocus = props.ClearTextOnFocus
    local Color = props.Color
    local Transparency = props.Transparency
    local TextTransparency = props.TextTransparency
    local ReturnKeyType = props.ReturnKeyType
    local NextSelectionDown = props.NextSelectionDown
    local NextSelectionLeft = props.NextSelectionLeft
    local NextSelectionRight = props.NextSelectionRight
    local NextSelectionUp = props.NextSelectionUp
    local PaddingX = props.PaddingX
    local PaddingY = props.PaddingY
    local u24 = self.getHidePassword()
    local Y = self.state.containerSize.Y
    local onFocused = props.onFocused
    local onFocusLost = props.onFocusLost
    local onMouseEnter = props.onMouseEnter
    local onMouseLeave = props.onMouseLeave
    local IsNewPassword = props.IsNewPassword and props.enablePasswordSuggestion

    if not IsNewPassword or not EngineFeature_2 then
        NewPassword = Enum.TextInputType.Password
    else
        NewPassword = Enum.TextInputType.NewPassword

        if not NewPassword then
            NewPassword = Enum.TextInputType.Password
        end
    end

    if not IsNewPassword then
        if not GetFFlagEnableTextFieldContentType() then
            NewPasswordShown = Enum.TextInputType.NoSuggestions
        else
            NewPasswordShown = Enum.TextInputType.PasswordShown

            if not NewPasswordShown then
                NewPasswordShown = Enum.TextInputType.NoSuggestions
            end
        end
    elseif EngineFeature_2 then
        NewPasswordShown = Enum.TextInputType.NewPasswordShown

        if not NewPasswordShown then
            if not GetFFlagEnableTextFieldContentType() then
                NewPasswordShown = Enum.TextInputType.NoSuggestions
            else
                NewPasswordShown = Enum.TextInputType.PasswordShown

                if not NewPasswordShown then
                    NewPasswordShown = Enum.TextInputType.NoSuggestions
                end
            end
        end
    elseif not GetFFlagEnableTextFieldContentType() then
        NewPasswordShown = Enum.TextInputType.NoSuggestions
    else
        NewPasswordShown = Enum.TextInputType.PasswordShown

        if not NewPasswordShown then
            NewPasswordShown = Enum.TextInputType.NoSuggestions
        end
    end

    return withStyle(function(a1)
        -- Line: 331
        -- upvalues: GetFFlagLuaAppFixSelectionCursor (upval), a2 (val), CursorKind (upval), Roact (upval)
        -- upvalues: ImageSetLabel (upval), Size (val), Position (val), LayoutOrder (val), GetImageData (upval)
        -- upvalues: Color (val), Transparency (val), self (val), Y (val), Text (val), PlaceholderText (val)
        -- upvalues: PlaceholderColor (val), normalizeFontFace (upval), EngineFeature (upval)
        -- upvalues: GetFFlagLuaAppEnableOpenTypeSupport (upval), OpenTypeSupport (upval), TextSize (val)
        -- upvalues: TextColor (val), TextTransparency (val), TextXAlignment (val), ClearTextOnFocus (val), props (val)
        -- upvalues: u24 (val), NewPassword (val), NewPasswordShown (val), ReturnKeyType (val), NextSelectionDown (val)
        -- upvalues: NextSelectionLeft (val), NextSelectionRight (val), NextSelectionUp (val), onFocused (val)
        -- upvalues: onFocusLost (val), onMouseEnter (val), onMouseLeave (val), PaddingY (val), PaddingX (val)
        local v1 = nil

        if GetFFlagLuaAppFixSelectionCursor() then
            v1 = a2(CursorKind.InputButton)
        end

        local createElement = Roact.createElement
        local v2 = ImageSetLabel
        local v3 = {
            Size = Size,
            Position = Position,
            LayoutOrder = LayoutOrder,
            BackgroundTransparency = 1,
            Image = GetImageData("LuaApp/buttons/buttonFill") or "LuaApp/buttons/buttonFill",
            ImageColor3 = Color,
            ImageTransparency = Transparency,
            BorderSizePixel = 0,
            ScaleType = Enum.ScaleType.Slice,
            SliceCenter = Rect.new(8, 8, 9, 9),
        }
        v3[Roact.Ref] = self.passwordBoxRef
        v3[Roact.Change.AbsoluteSize] = self.onAbsoluteSizeChanged
        local v4 = {}
        local createElement_2 = Roact.createElement
        local v5 = {BackgroundTransparency = 1, Size = UDim2.new(1, -Y, 1, 0)}
        local v6 = {}
        local createElement_3 = Roact.createElement
        local v7 = {
            Size = UDim2.new(1, 0, 1, 0),
            Position = UDim2.new(0.5, 0, 0.5, 0),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Text = Text,
            PlaceholderText = PlaceholderText,
            PlaceholderColor3 = PlaceholderColor,
            FontFace = normalizeFontFace(a1.Tokens.Typography.BodyLarge.Font),
        }
        v7.InputSink = if not EngineFeature then nil else Enum.InputSink.None
        v7.OpenTypeFeatures = if not GetFFlagLuaAppEnableOpenTypeSupport() then
            nil
        else
            OpenTypeSupport:getPasswordStylisticAlternative()
        v7.TextSize = TextSize
        v7.TextColor3 = TextColor
        v7.TextTransparency = TextTransparency
        v7.TextXAlignment = TextXAlignment
        v7.TextYAlignment = Enum.TextYAlignment.Center
        v7.BackgroundTransparency = 1
        v7.ClearTextOnFocus = ClearTextOnFocus
        v7.OverlayNativeInput = true
        v7.ManualFocusRelease = props.IsKeyboardOverlayUsed
        v7.ClipsDescendants = true
        v7.TextInputType = u24 and NewPassword or NewPasswordShown
        v7.ReturnKeyType = ReturnKeyType
        v7.NextSelectionDown = NextSelectionDown
        v7.NextSelectionLeft = NextSelectionLeft
        v7.NextSelectionRight = NextSelectionRight
        v7.NextSelectionUp = NextSelectionUp
        v7.SelectionImageObject = v1
        v7[Roact.Ref] = (self.getPasswordTextBoxRef())
        v7[Roact.Change.Text] = props.onChangeText
        v7[Roact.Event.ReturnPressedFromOnScreenKeyboard] = props.onReturnPressedFromOnScreenKeyboard
        v7[Roact.Event.Focused] = onFocused
        v7[Roact.Event.FocusLost] = onFocusLost
        v7[Roact.Event.MouseEnter] = onMouseEnter
        v7[Roact.Event.MouseLeave] = onMouseLeave
        v6.TextBox = createElement_3("TextBox", v7)
        v6.UIPadding = Roact.createElement(
            "UIPadding",
            {
                PaddingTop = UDim.new(0, PaddingY),
                PaddingBottom = UDim.new(0, PaddingY),
                PaddingLeft = UDim.new(0, PaddingX),
                PaddingRight = UDim.new(0, PaddingX),
            }
        )
        v4.TextBoxContainer = createElement_2("Frame", v5, v6)
        local createElement_5 = Roact.createElement
        v5 = {
            Position = UDim2.new(1, 0, 0.5, 0),
            Size = UDim2.new(0, Y, 1, 0),
            AnchorPoint = Vector2.new(1, 0.5),
            Text = "",
            BackgroundTransparency = 1,
            SelectionImageObject = v1,
        }
        v5[Roact.Event.Activated] = self.onTogglerActivated
        v6 = {}
        local createElement_6 = Roact.createElement
        v7 = {
            BackgroundTransparency = 1,
            Size = UDim2.new(0, 16, 0, 16),
            Position = UDim2.new(0.5, 0, 0.5, 0),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Image = if not u24 then
                GetImageData("LuaApp/icons/actions_edit_hide") or "LuaApp/icons/actions_edit_hide"
            else
                GetImageData("LuaApp/icons/actions_privacy_show") or "LuaApp/icons/actions_privacy_show",
            ImageColor3 = a1.Theme.IconDefault.Color,
            ImageTransparency = a1.Theme.IconDefault.Transparency,
        }
        v6.ImageLabel = createElement_6(ImageSetLabel, v7)
        v4.Toggler = createElement_5("TextButton", v5, v6)

        return createElement(v2, v3, v4)
    end)
end

v1 = RoactRodux.connect(function(a1, a2) -- Line: 423
    return {centralOverlay = a1.CentralOverlay}
end)(v1)

if EngineFeature_2 then
    v1 = RoactAppExperiment.connectBrowserTrackerLayer(
        {FStringLuaMultiPageSignupIxpLayer},
        function(a1, a2)
            -- Line: 432
            -- upvalues: FStringLuaMultiPageSignupIxpLayer (val)
            -- upvalues: FFlagAndroidPasswordSuggestionExperimentEnrollmentBypass (val)
            local v1 = a1[FStringLuaMultiPageSignupIxpLayer] or {}
            local v2 = {}
            local enablePasswordSuggestion = v1.enablePasswordSuggestion
                or FFlagAndroidPasswordSuggestionExperimentEnrollmentBypass or false
            v2.enablePasswordSuggestion = enablePasswordSuggestion

            return v2
        end
    )(v1)
end

return v1