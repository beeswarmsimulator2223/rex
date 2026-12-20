-- Script path: game:GetService("CoreGui").RobloxGui.Modules.PublishAssetPrompt.Components.Common.NameTextBox
-- Decompile time: 7.22 ms

local CorePackages = game:GetService("CorePackages")
local Roact = require(CorePackages.Packages.Roact)
local t = require(CorePackages.Packages.t)
local RoactGamepad = require(CorePackages.Packages.RoactGamepad)
local RobloxTranslator = require(CorePackages.Workspace.Packages.RobloxTranslator)
local Focusable = RoactGamepad.Focusable
local UIBlox = require(CorePackages.Packages.UIBlox)
local normalizeFontFace = require(CorePackages.Packages.Foundation).Utility.normalizeFontFace
local withStyle = UIBlox.Style.withStyle
local withSelectionCursorProvider = UIBlox.App.SelectionImage.withSelectionCursorProvider
local CursorKind = UIBlox.App.SelectionImage.CursorKind
local v1 = Roact.PureComponent:extend("NameTextBox")
local u51 = game:DefineFastFlag("RemoveNameRegex", false)
local FFlagPublishAssetPromptHandleInvalidUtf8 = require(script.Parent.Parent.Parent.Flags.FFlagPublishAssetPromptHandleInvalidUtf8)
v1.validateProps = t.strictInterface({
    Size = t.optional(t.UDim2),
    Position = t.optional(t.UDim2),
    centerText = t.optional(t.boolean),
    maxLength = t.optional(t.number),
    onNameUpdated = t.callback,
    LayoutOrder = t.optional(t.number),
    nameTextBoxRef = t.optional(t.table),
    NextSelectionDown = t.optional(t.table),
    defaultName = t.optional(t.string),
    invalidInputText = t.optional(t.string),
})
v1.defaultProps = {
    maxLength = 50,
    centerText = true,
    invalidInputText = RobloxTranslator:FormatByKey("CoreScripts.PublishAssetPrompt.InvalidName"),
}

local function isNameTooLong(a1, a2) -- Line: 51; types: a1: string, a2: number
    local v1 = utf8.len(utf8.nfcnormalize(a1))

    if v1 == nil then
        return true
    end

    return a2 < v1
end

function v1.init(a1) -- Line: 60; upvalues: FFlagPublishAssetPromptHandleInvalidUtf8 (val)
    a1:setState({lastValidName = "", isNameValid = true, name = a1.props.defaultName or ""})

    a1.wasInitiallyFocused = false

    function a1.tryFocusTextBox() -- Line: 69; upvalues: a1 (val)
        if a1.wasInitiallyFocused then
            return
        end

        local nameTextBoxRef = a1.props.nameTextBoxRef
            and a1.props.nameTextBoxRef:getValue()

        if nameTextBoxRef and nameTextBoxRef:IsDescendantOf(game) then
            nameTextBoxRef:CaptureFocus()

            a1.wasInitiallyFocused = true
        end
    end

    function a1.onTextChanged(a1_2) -- Line: 81; upvalues: FFlagPublishAssetPromptHandleInvalidUtf8 (upval), a1 (val)
        local Text = a1_2.Text
        local v1 = not FFlagPublishAssetPromptHandleInvalidUtf8 or utf8.len(Text) ~= nil
        local maxLength = a1.props.maxLength

        if v1 then
            local v2 = utf8.len(utf8.nfcnormalize(Text))

            if if v2 ~= nil then maxLength < v2 else true then
                Text = string.sub(Text, 1, (utf8.offset(Text, maxLength + 1)) - 1)
                a1_2.Text = Text
            end
        end

        local v3 = v1 and a1:checkIsNameValid(Text)
        local lastValidName = a1.state.lastValidName

        if v3 then
            lastValidName = a1_2.Text
        end

        a1:setState({lastValidName = lastValidName, isNameValid = v3, name = Text})
        a1.props.onNameUpdated(Text, v3)
    end
end

function v1.checkIsNameValid(a1, a2) -- Line: 111; upvalues: u51 (val)
    if not u51
        and (not string.match(a2, "[0-9a-zA-Z_'%s]+$") or string.sub(a2, 1, 1) == " ") then
        return false
    end

    if string.match(a2, "^%s*$") then
        return false
    end

    return true
end

function v1:renderWithProviders(a2, a3)
    -- Line: 131
    -- upvalues: Roact (val), Focusable (val), normalizeFontFace (val), CursorKind (val)
    local Font = a2.Font
    local Theme = a2.Theme
    local Body = Font.Body
    local isNameValid = self.state.isNameValid
    local createElement = Roact.createElement
    local v1 = {
        BackgroundTransparency = 1,
        Size = self.props.Size,
        Position = self.props.Position,
        LayoutOrder = self.props.LayoutOrder,
    }
    local v2 = {}
    local createElement_2 = Roact.createElement
    local v3 = {
        LayoutOrder = 1,
        BackgroundColor3 = Theme.BackgroundMuted.Color,
        Size = self.props.Size,
    }
    local v4 = {}
    local createElement_3 = Roact.createElement
    local TextBox = Focusable.TextBox
    local v5 = {
        Text = self.state.name,
        BackgroundTransparency = 1,
        ClearTextOnFocus = false,
        FontFace = normalizeFontFace(a2.Tokens.Typography.BodyLarge.Font),
        TextSize = Font.BaseSize * Body.RelativeSize,
        PlaceholderColor3 = Theme.PlaceHolder.Color,
        PlaceholderText = self.props.defaultName,
        Position = UDim2.fromOffset(6, 0),
        Size = UDim2.new(1, -12, 1, 0),
        TextColor3 = Theme.TextDefault.Color,
        TextTruncate = Enum.TextTruncate.AtEnd,
        TextWrapped = true,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = if self.props.centerText then nil else Enum.TextYAlignment.Top,
        OverlayNativeInput = true,
    }
    v5[Roact.Change.Text] = self.onTextChanged
    v5.SelectionImageObject = a3(CursorKind.InputFields)
    v5.NextSelectionDown = self.props.NextSelectionDown
    v5[Roact.Ref] = self.props.nameTextBoxRef
    v5[Roact.Event.AncestryChanged] = self.tryFocusTextBox
    v4.Textbox = createElement_3(
        TextBox,
        v5,
        {
            UIPadding = Roact.createElement(
                "UIPadding",
                {
                    PaddingLeft = UDim.new(0, 6),
                    PaddingRight = UDim.new(0, 6),
                    PaddingTop = if self.props.centerText then nil else UDim.new(0, 6),
                }
            ),
        }
    )
    v4.UICorner = Roact.createElement(
        "UICorner",
        {CornerRadius = UDim.new(0, 8)}
    )
    v4.UIStroke = Roact.createElement(
        "UIStroke",
        {
            Thickness = 0.5,
            Transparency = Theme.Divider.Transparency,
            Color = Theme.Divider.Color,
            ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
        }
    )
    v2.TextBoxContainer = createElement_2("Frame", v3, v4)
    v2.WarningText = not isNameValid
        and Roact.createElement(
            "TextLabel",
            {
                BackgroundTransparency = 1,
                LayoutOrder = 2,
                TextWrapped = true,
                TextSize = 12,
                Position = UDim2.new(0, 0, 1, 0),
                Text = self.props.invalidInputText,
                TextXAlignment = Enum.TextXAlignment.Left,
                TextYAlignment = Enum.TextYAlignment.Top,
                Size = UDim2.new(1, 0, 0, 20),
                TextColor3 = Theme.Alert.Color,
                FontFace = normalizeFontFace(a2.Tokens.Typography.BodyLarge.Font),
            }
        )

    return createElement("Frame", v1, v2)
end

function v1.render(a1) -- Line: 207; upvalues: withStyle (val), withSelectionCursorProvider (val)
    return withStyle(function(a1_2) -- Line: 208; upvalues: withSelectionCursorProvider (upval), a1 (val)
        return withSelectionCursorProvider(function(a1_3) -- Line: 209; upvalues: a1 (upval), a1_2 (val)
            return a1:renderWithProviders(a1_2, a1_3)
        end)
    end)
end

function v1.didMount(a1) -- Line: 215
    a1.tryFocusTextBox()
end

return v1