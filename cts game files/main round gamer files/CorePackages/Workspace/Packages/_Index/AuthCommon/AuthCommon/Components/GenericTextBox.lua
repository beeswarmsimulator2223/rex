-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AuthCommon.AuthCommon.Components.GenericTextBox
-- Decompile time: 9.29 ms

local Parent = script:FindFirstAncestor("AuthCommon").Parent
local Roact = require(Parent.Roact)
local UIBlox = require(Parent.UIBlox)
local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel
local GetImageData = require(Parent.RobloxAppAssets).GetImageData
local withSelectionCursorProvider = UIBlox.App.SelectionImage.withSelectionCursorProvider
local CursorKind = UIBlox.App.SelectionImage.CursorKind
local OpenTypeSupport = UIBlox.Utility.OpenTypeSupport
local GetFFlagLuaAppFixSelectionCursor = require(Parent.SharedFlags).GetFFlagLuaAppFixSelectionCursor
local v1 = Roact.PureComponent:extend("GenericTextBox")
local GetFFlagLuaAppEnableOpenTypeSupport = require(Parent.SharedFlags).GetFFlagLuaAppEnableOpenTypeSupport
local EngineFeature = game:GetEngineFeature("EnableAndroidPasswordSuggestion")
v1.defaultProps = {PaddingX = 0, PaddingY = 0}

function v1.render(a1)
    -- Line: 27
    -- upvalues: GetFFlagLuaAppFixSelectionCursor (val), withSelectionCursorProvider (val)
    if GetFFlagLuaAppFixSelectionCursor() then
        return withSelectionCursorProvider(function(a1_2) -- Line: 29; upvalues: a1 (val)
            return a1:renderWithSelectionCursor(a1_2)
        end)
    end

    return a1:renderWithSelectionCursor(nil)
end

function v1:renderWithSelectionCursor(a2)
    -- Line: 38
    -- upvalues: GetFFlagLuaAppFixSelectionCursor (val), CursorKind (val), GetFFlagLuaAppEnableOpenTypeSupport (val)
    -- upvalues: EngineFeature (val), OpenTypeSupport (val), Roact (val), ImageSetLabel (val), GetImageData (val)
    local Size = self.props.Size
    local Position = self.props.Position
    local LayoutOrder = self.props.LayoutOrder
    local Text = self.props.Text
    local Font = self.props.Font
    local TextSize = self.props.TextSize
    local PlaceholderText = self.props.PlaceholderText
    local TextXAlignment = self.props.TextXAlignment
    local TextColor = self.props.TextColor
    local PlaceholderColor = self.props.PlaceholderColor
    local ClearTextOnFocus = self.props.ClearTextOnFocus
    local TextInputType = self.props.TextInputType
    local ReturnKeyType = self.props.ReturnKeyType
    local ManualFocusRelease = self.props.ManualFocusRelease
    local NextSelectionDown = self.props.NextSelectionDown
    local NextSelectionLeft = self.props.NextSelectionLeft
    local NextSelectionRight = self.props.NextSelectionRight
    local NextSelectionUp = self.props.NextSelectionUp
    local Color = self.props.Color
    local Transparency = self.props.Transparency
    local TextTransparency = self.props.TextTransparency
    local maxLength = self.props.maxLength
    local onChangeText = self.props.onChangeText
    local onAncestryChanged = self.props.onAncestryChanged
    local onReturnPressedFromOnScreenKeyboard = self.props.onReturnPressedFromOnScreenKeyboard
    local onFocused = self.props.onFocused
    local onFocusLost = self.props.onFocusLost
    local onMouseEnter = self.props.onMouseEnter
    local onMouseLeave = self.props.onMouseLeave
    local PaddingX = self.props.PaddingX
    local PaddingY = self.props.PaddingY
    local TextBoxRef = self.props.TextBoxRef
    local v1 = nil

    if GetFFlagLuaAppFixSelectionCursor() then
        v1 = a2(CursorKind.InputButton)
    end

    local openTypeFeatures = nil

    if not GetFFlagLuaAppEnableOpenTypeSupport() then
        openTypeFeatures = nil
    elseif self.props.openTypeFeatures ~= nil then
        openTypeFeatures = self.props.openTypeFeatures
    elseif TextInputType == Enum.TextInputType.Password
        or TextInputType == Enum.TextInputType.PasswordShown
        or TextInputType == Enum.TextInputType.OneTimePassword then
        openTypeFeatures = OpenTypeSupport:getPasswordStylisticAlternative()
    elseif not EngineFeature then
        if not EngineFeature then
            if TextInputType == Enum.TextInputType.Username then
                openTypeFeatures = OpenTypeSupport:getUserNameStylisticAlternative()
            end
        elseif TextInputType == Enum.TextInputType.NewPasswordShown then
            openTypeFeatures = OpenTypeSupport:getPasswordStylisticAlternative()
        elseif TextInputType == Enum.TextInputType.Username then
            openTypeFeatures = OpenTypeSupport:getUserNameStylisticAlternative()
        end
    elseif TextInputType == Enum.TextInputType.NewPassword then
        openTypeFeatures = OpenTypeSupport:getPasswordStylisticAlternative()
    elseif not EngineFeature then
        if TextInputType == Enum.TextInputType.Username then
            openTypeFeatures = OpenTypeSupport:getUserNameStylisticAlternative()
        end
    elseif TextInputType == Enum.TextInputType.NewPasswordShown then
        openTypeFeatures = OpenTypeSupport:getPasswordStylisticAlternative()
    elseif TextInputType == Enum.TextInputType.Username then
        openTypeFeatures = OpenTypeSupport:getUserNameStylisticAlternative()
    end

    local createElement = Roact.createElement
    local v2 = {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Size = Size,
        Position = Position,
        LayoutOrder = LayoutOrder,
        Image = GetImageData("LuaApp/buttons/buttonFill") or "LuaApp/buttons/buttonFill",
        ImageColor3 = Color,
        ImageTransparency = Transparency,
        ScaleType = Enum.ScaleType.Slice,
        SliceCenter = Rect.new(8, 8, 9, 9),
    }
    local v3 = {
        UIPadding = Roact.createElement(
            "UIPadding",
            {
                PaddingTop = UDim.new(0, PaddingY),
                PaddingBottom = UDim.new(0, PaddingY),
                PaddingLeft = UDim.new(0, PaddingX),
                PaddingRight = UDim.new(0, PaddingX),
            }
        ),
    }
    local createElement_3 = Roact.createElement
    local v4 = {
        Size = UDim2.new(1, 0, 1, 0),
        Position = UDim2.new(0.5, 0, 0.5, 0),
        AnchorPoint = Vector2.new(0.5, 0.5),
        Text = Text,
        PlaceholderText = PlaceholderText,
        PlaceholderColor3 = PlaceholderColor,
        Font = Font,
        TextSize = TextSize,
        TextColor3 = TextColor,
        TextTransparency = TextTransparency,
        TextXAlignment = TextXAlignment,
        TextYAlignment = Enum.TextYAlignment.Center,
        BackgroundTransparency = 1,
        ClearTextOnFocus = ClearTextOnFocus,
        OverlayNativeInput = true,
        ClipsDescendants = true,
        TextInputType = TextInputType,
        ReturnKeyType = ReturnKeyType,
        ManualFocusRelease = ManualFocusRelease,
        NextSelectionDown = NextSelectionDown,
        NextSelectionLeft = NextSelectionLeft,
        NextSelectionRight = NextSelectionRight,
        NextSelectionUp = NextSelectionUp,
        SelectionImageObject = v1,
        OpenTypeFeatures = openTypeFeatures or nil,
        RichText = if not openTypeFeatures then nil else true,
        [Roact.Ref] = TextBoxRef,
    }

    v4[Roact.Change.Text] = function(a1) -- Line: 102; upvalues: maxLength (val), onChangeText (val)
        if maxLength then
            local v1 = string.sub(a1.Text, 1, maxLength)

            if v1 ~= a1.Text then
                a1.Text = v1
                return
            end
        end

        if onChangeText then
            onChangeText(a1)
        end
    end

    v4[Roact.Event.AncestryChanged] = onAncestryChanged
    v4[Roact.Event.ReturnPressedFromOnScreenKeyboard] = onReturnPressedFromOnScreenKeyboard
    v4[Roact.Event.Focused] = onFocused
    v4[Roact.Event.FocusLost] = onFocusLost
    v4[Roact.Event.MouseEnter] = onMouseEnter
    v4[Roact.Event.MouseLeave] = onMouseLeave
    v3.TextBox = createElement_3("TextBox", v4)

    return createElement(ImageSetLabel, v2, v3)
end

return v1