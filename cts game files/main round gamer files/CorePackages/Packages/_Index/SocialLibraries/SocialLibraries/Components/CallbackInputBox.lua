-- Script path: game:GetService("CorePackages").Packages._Index.SocialLibraries.SocialLibraries.Components.CallbackInputBox
-- Decompile time: 5.39 ms

local SocialLibraries = script:FindFirstAncestor("SocialLibraries")
local dependencies = require(SocialLibraries.dependencies)
local Roact = dependencies.Roact
local ImageSetLabel = dependencies.UIBlox.Core.ImageSet.ImageSetLabel
local normalizeFontFace = dependencies.Foundation.Utility.normalizeFontFace
local v1 = Roact.PureComponent:extend("CallbackInputBox")
local v2 = {
    initialInputText = "",
    inputTextFont = Enum.Font.BuilderSans,
    inputTextColor3 = Color3.new(1, 0, 1),
    inputTextSize = 14,
    inputTextYAlignment = Enum.TextYAlignment.Center,
    inputTextXAlignment = Enum.TextXAlignment.Center,
    inputTextTransparency = 0,
    placeholderTextTransparency = 0.6,
    placeholderTextColor3 = Color3.new(1, 0, 0),
    placeholderText = "Test placeholder text",
    clearIcon = "rbxasset://textures/ui/LuaChat/icons/ic-close-white.png",
    clearIconColor3 = Color3.new(1, 1, 0),
    clearIconTransparency = 0,
    clearButtonSize = 24,
    clipsDescendants = true,
    manualFocusRelease = false,
    captureFocusOnMount = false,
    multiLine = false,
    textWrapped = false,
    showCancelIconOnLoad = false,
    textInputType = Enum.TextInputType.Default,
    returnKeyType = Enum.ReturnKeyType.Default,
    inputBoxSelectionImageObject = nil,
    clearButtonSelectionImageObject = nil,
    clearButtonDisabled = nil,
    textChangedCallback = nil,
    focusChangedCallback = function() -- Line: 41
    end,
    onSelectCallback = function() -- Line: 42
    end,
    returnPressedFromOnScreenKeyboardCallback = function() -- Line: 43
    end,
    inputBoxRef = nil,
}

v2[Roact.Change.AbsoluteSize] = function() -- Line: 47
end

v1.defaultProps = v2

function v1.init(a1) -- Line: 50; upvalues: Roact (val)
    a1.clearRef = Roact.createRef()
    local inputBoxRef = a1.props.inputBoxRef or Roact.createRef()
    a1.inputBoxRef = inputBoxRef
    a1.inputText = a1.props.initialInputText
    a1.textChangedEventUnlocked = false

    function a1.focusTextbox() -- Line: 61; upvalues: a1 (val)
        a1.props.onSelectCallback()

        if not a1.inputBoxRef.current:IsFocused() then
            a1.inputBoxRef.current:captureFocus()
        end
    end
end

function v1.render(a1) -- Line: 69; upvalues: Roact (val), normalizeFontFace (val), ImageSetLabel (val)
    local placeholderTextTransparency = a1.props.placeholderTextTransparency
    local inputTextTransparency = a1.props.inputTextTransparency
    local v1 = if not a1.inputText then
        placeholderTextTransparency
    else
        if a1.inputText ~= "" then inputTextTransparency else placeholderTextTransparency
    local createElement = Roact.createElement
    local v2 = {BackgroundTransparency = 1, Size = UDim2.new(1, 0, 1, 0)}
    local v3 = {
        layout = Roact.createElement(
            "UIListLayout",
            {
                VerticalAlignment = Enum.VerticalAlignment.Center,
                HorizontalAlignment = Enum.HorizontalAlignment.Left,
                FillDirection = Enum.FillDirection.Horizontal,
                SortOrder = Enum.SortOrder.LayoutOrder,
            }
        ),
    }
    local createElement_3 = Roact.createElement
    local v4 = {BackgroundTransparency = 1, LayoutOrder = 1, Size = UDim2.new(1, 0, 1, 0)}
    local v5 = {
        layout = Roact.createElement(
            "UIListLayout",
            {
                VerticalAlignment = Enum.VerticalAlignment.Center,
                HorizontalAlignment = Enum.HorizontalAlignment.Left,
                FillDirection = Enum.FillDirection.Horizontal,
                SortOrder = Enum.SortOrder.LayoutOrder,
            }
        ),
    }
    local createElement_5 = Roact.createElement
    local v6 = {
        BackgroundTransparency = 1,
        Size = UDim2.new(1, -a1.props.clearButtonSize, 1, 0),
        Position = UDim2.new(0, 0, 0, 0),
        TextColor3 = a1.props.inputTextColor3,
        TextSize = a1.props.inputTextSize,
        TextTransparency = v1,
        FontFace = normalizeFontFace(a1.props.inputTextFont),
        PlaceholderText = a1.props.placeholderText,
        PlaceholderColor3 = a1.props.placeholderTextColor3,
        TextXAlignment = a1.props.inputTextXAlignment,
        TextYAlignment = a1.props.inputTextYAlignment,
        OverlayNativeInput = true,
        ClearTextOnFocus = false,
        ClipsDescendants = a1.props.clipsDescendants,
        LayoutOrder = 1,
        ManualFocusRelease = a1.props.manualFocusRelease,
        MultiLine = a1.props.multiLine,
        TextWrapped = a1.props.textWrapped,
        TextInputType = a1.props.textInputType,
        ReturnKeyType = a1.props.returnKeyType,
        SelectionImageObject = a1.props.inputBoxSelectionImageObject,
    }
    v6[Roact.Event.ReturnPressedFromOnScreenKeyboard] = a1.props.returnPressedFromOnScreenKeyboardCallback
    v6[Roact.Event.TouchTap] = a1.focusTextbox

    v6[Roact.Event.Focused] = function(a1_2)
        -- Line: 135
        -- upvalues: a1 (val), inputTextTransparency (val), placeholderTextTransparency (val)
        if not a1.inputBoxRef.current or a1.inputBoxRef.current.Text == "" then
            a1_2.TextColor3 = a1.props.placeholderTextColor3
            a1_2.TextTransparency = placeholderTextTransparency
        else
            if a1.clearRef.current and not a1.props.clearButtonDisabled then
                a1.clearRef.current.Visible = true
            end

            a1_2.TextColor3 = a1.props.inputTextColor3
            a1_2.TextTransparency = inputTextTransparency
        end

        a1.props.focusChangedCallback(true)
    end

    v6[Roact.Event.FocusLost] = function(a1_2, a2) -- Line: 151; upvalues: a1 (val), placeholderTextTransparency (val)
        if a1.inputBoxRef.current and a1.inputBoxRef.current.Text == "" then
            a1_2.TextColor3 = a1.props.placeholderTextColor3
            a1_2.TextTransparency = placeholderTextTransparency
        end

        a1.props.focusChangedCallback(false, a2)
    end

    v6[Roact.Change.Text] = function(a1_2)
        -- Line: 160
        -- upvalues: a1 (val), inputTextTransparency (val), placeholderTextTransparency (val)
        if a1_2.Text ~= "" or a1.textChangedEventUnlocked then
            if a1_2.Text == "" then
                if a1.clearRef.current then
                    a1.clearRef.current.Visible = false
                end

                a1_2.TextColor3 = a1.props.placeholderTextColor3
                a1_2.TextTransparency = placeholderTextTransparency
            else
                if a1.clearRef.current and not a1.props.clearButtonDisabled then
                    a1.clearRef.current.Visible = true
                end

                a1_2.TextColor3 = a1.props.inputTextColor3
                a1_2.TextTransparency = inputTextTransparency
            end

            a1.inputText = a1_2.Text

            if a1.props.textChangedCallback then
                a1.props.textChangedCallback(a1_2.Text)
            end
        end

        a1.textChangedEventUnlocked = true
    end

    v6[Roact.Ref] = a1.inputBoxRef
    v6[Roact.Change.AbsoluteSize] = a1.props[Roact.Change.AbsoluteSize]
    v5.inputTextBox = createElement_5("TextBox", v6)
    local createElement_6 = Roact.createElement
    v6 = {
        BackgroundTransparency = 1,
        Size = UDim2.new(0, a1.props.clearButtonSize, 0, a1.props.clearButtonSize),
        AutoButtonColor = false,
        LayoutOrder = 2,
        Visible = not a1.props.clearButtonDisabled,
        SelectionImageObject = a1.props.clearButtonSelectionImageObject,
    }
    local current = a1.clearRef.current and a1.clearRef.current.Visible == true
    v6.Selectable = current

    v6[Roact.Event.Activated] = function() -- Line: 201; upvalues: a1 (val)
        if a1.inputBoxRef.current then
            a1.inputBoxRef.current.Text = ""
        end

        a1.inputText = ""

        if a1.clearRef.current then
            a1.clearRef.current.Visible = false
        end
    end

    local v7 = {
        layout = Roact.createElement(
            "UIListLayout",
            {VerticalAlignment = "Center", HorizontalAlignment = "Center"}
        ),
    }
    local createElement_7 = Roact.createElement
    local v8 = {
        BackgroundTransparency = 1,
        Size = UDim2.new(0, a1.props.clearButtonSize, 0, a1.props.clearButtonSize),
        Image = a1.props.clearIcon,
        ImageColor3 = a1.props.clearIconColor3,
        ImageTransparency = a1.props.clearIconTransparency,
        Visible = a1.props.showCancelIconOnLoad,
    }
    v8[Roact.Ref] = a1.clearRef
    v7.Icon = createElement_7(ImageSetLabel, v8)
    v5.Clear = createElement_6("ImageButton", v6, v7)
    v3.inputBox = createElement_3("Frame", v4, v5)

    return createElement("Frame", v2, v3)
end

function v1.didMount(a1) -- Line: 233
    if a1.inputBoxRef.current then
        a1.inputBoxRef.current.Text = a1.inputText

        if a1.props.captureFocusOnMount then
            spawn(function() -- Line: 238; upvalues: a1 (val)
                if a1.inputBoxRef and a1.inputBoxRef.current then
                    a1.inputBoxRef.current:captureFocus()
                end
            end)
        end
    end
end

return v1