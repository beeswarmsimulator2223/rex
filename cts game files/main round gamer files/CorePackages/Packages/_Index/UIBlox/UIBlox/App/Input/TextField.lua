-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.Input.TextField
-- Decompile time: 12.75 ms

local Parent_4 = script.Parent
local Parent = Parent_4.Parent
local Parent_2 = Parent.Parent
local Parent_3 = Parent_2.Parent
local React = require(Parent_3.React)
local normalizeFontFace = require(Parent_3.Foundation).Utility.normalizeFontFace
local InputLabel = require(Parent_4.InputLabel)
local HelperText = require(Parent_4.HelperText)
local ImageSetComponent = require(Parent_2.Core.ImageSet.ImageSetComponent)

require(Parent.ImageSet.ImagesTypes)

local useStyle = require(Parent_2.Core.Style.useStyle)
local useCursor = require(Parent_2.App.SelectionCursor.useCursor)
local UIBloxConfig = require(Parent_2.UIBloxConfig)
local u41 = {}
u41.width = UDim.new(0, 400)

return function(a1)
    -- Line: 58
    -- upvalues: useStyle (val), React (val), useCursor (val), u41 (val), InputLabel (val), ImageSetComponent (val)
    -- upvalues: normalizeFontFace (val), UIBloxConfig (val), HelperText (val)
    -- types: a1: table
    local v1
    local Tokens = useStyle().Tokens
    local u7 = React.useRef(nil)
    local v2, u12 = React.useState(false)
    local v3, u17 = React.useState(false)
    local Thick = Tokens.Stroke.Thick
    local Size_400 = Tokens.Size.Size_400
    local Standard = Tokens.Stroke.Standard
    local v4 = math.ceil(Standard) * 2
    local Thick_2 = Tokens.Stroke.Thick
    local v5 = math.ceil(Thick_2) * 2
    local v6 = useCursor(UDim.new(0, Tokens.Radius.Medium), Thick, Thick)
    local v7 = useCursor(UDim.new(0.5), Size_400 / 2, Thick)
    local width = if a1.width == nil then u41.width else a1.width

    local function canUseTextInputType() -- Line: 79
        local success, err = pcall(function() -- Line: 80
            local CoreGui = game:GetService("CoreGui")
            local Name = CoreGui.Name

            return CoreGui
        end)
        return success and err ~= nil
    end

    local function getTextBoxWidthOffset() -- Line: 88; upvalues: a1 (val), Size_400 (val), Tokens (val)
        local v1 = 0

        if a1.iconLeading then
            v1 = v1 - Size_400
            v1 = v1 - Tokens.Gap.Small * 2
        end

        if a1.iconButton then
            v1 = v1 - Size_400
            v1 = v1 - Tokens.Gap.Small * 2
        end

        return v1
    end

    local function onTextChange(a1_2) -- Line: 101; upvalues: a1 (val); types: a1_2: userdata?
        if a1_2 == nil then
            a1.onChange("")
            return
        end

        a1.onChange(a1_2.Text)
    end

    local function onFocusGained() -- Line: 109; upvalues: a1 (val), u7 (val), u17 (val)
        if a1.disabled and u7.current then
            u7.current:ReleaseFocus()
            return
        end

        u17(true)

        if a1.onFocusGained then
            a1.onFocusGained()
        end
    end

    local function onFocusLost() -- Line: 120; upvalues: u17 (val)
        u17(false)
    end

    local createElement = React.createElement
    local v8 = {
        BackgroundTransparency = 1,
        Size = UDim2.new(width, UDim.new(0, 0)),
        AutomaticSize = Enum.AutomaticSize.Y,
        LayoutOrder = a1.LayoutOrder,
    }
    local v9 = {
        Layout = React.createElement(
            "UIListLayout",
            {
                FillDirection = Enum.FillDirection.Vertical,
                SortOrder = Enum.SortOrder.LayoutOrder,
                Padding = UDim.new(0, Tokens.Size.Size_100),
            }
        ),
    }
    v9.InputLabel = if not a1.label then
        nil
    else
        React.createElement(
            InputLabel,
            {LayoutOrder = 1, text = a1.label, required = a1.required}
        )
    local createElement_4 = React.createElement
    local v10 = {
        BackgroundTransparency = 1,
        LayoutOrder = 2,
        Size = UDim2.new(1, 0, 0, Tokens.Size.Size_1200),
    }
    v10.GroupTransparency = if not a1.disabled then 0 else 0.68
    local v11 = {}
    local createElement_5 = React.createElement
    local v12 = {
        Size = UDim2.new(1, -v4, 1, -v4),
        Position = UDim2.new(0, v4 / 2, 0, v4 / 2),
        BackgroundTransparency = 1,
        Selectable = not a1.disabled,
        Image = "",
        SelectionImageObject = v6,
    }

    v12[React.Event.Activated] = function() -- Line: 158; upvalues: u7 (val)
        if u7.current then
            u7.current:CaptureFocus()
        end
    end

    v12[React.Event.MouseEnter] = function() -- Line: 163; upvalues: u12 (val)
        u12(true)
    end

    v12[React.Event.MouseLeave] = function() -- Line: 166; upvalues: u12 (val)
        u12(false)
    end

    local v13 = {
        Corner = React.createElement(
            "UICorner",
            {CornerRadius = UDim.new(0, Tokens.Radius.Medium)}
        ),
    }
    local createElement_7 = React.createElement
    local v14 = {}
    local Color3 = if not a1.error then
        Tokens.Color.Stroke.Emphasis.Color3
    else
        Tokens.Color.ActionAlert.Border.Color3
    v14.Color = Color3
    v14.Transparency = if not a1.error then
        if not v3 then Tokens.Color.Stroke.Emphasis.Transparency else 0
    else
        Tokens.Color.ActionAlert.Border.Transparency
    v14.Thickness = Standard
    v13.Border = createElement_7("UIStroke", v14)
    local createElement_8 = React.createElement
    v14 = {
        BackgroundTransparency = 1,
        Size = UDim2.new(1, -v5, 1, -v5),
        Position = UDim2.new(0, v5 / 2, 0, v5 / 2),
    }
    local v15 = {
        Corner = React.createElement(
            "UICorner",
            {CornerRadius = UDim.new(0, Tokens.Radius.Medium - v5 / 2)}
        ),
    }
    v15.Focus = if a1.disabled then
        nil
    else
        if v2 then
            React.createElement(
                "UIStroke",
                {
                    Transparency = 0.88,
                    Color = Tokens.Color.Stroke.Emphasis.Color3,
                    Thickness = Thick_2,
                }
            )
        else
            if not v3 then
                nil
            else
                React.createElement(
                    "UIStroke",
                    {
                        Transparency = 0.88,
                        Color = Tokens.Color.Stroke.Emphasis.Color3,
                        Thickness = Thick_2,
                    }
                )
    v15.Padding = React.createElement(
        "UIPadding",
        {
            PaddingLeft = UDim.new(0, Tokens.Size.Size_300),
            PaddingRight = UDim.new(0, Tokens.Size.Size_300),
        }
    )
    v15.Layout = React.createElement(
        "UIListLayout",
        {
            FillDirection = Enum.FillDirection.Horizontal,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, Tokens.Gap.Small * 2),
        }
    )
    v15.IconLeading = if not a1.iconLeading then
        nil
    else
        React.createElement(
            ImageSetComponent.Label,
            {
                BackgroundTransparency = 1,
                LayoutOrder = 1,
                Image = a1.iconLeading,
                Size = UDim2.new(0, Size_400, 0, Size_400),
                ImageColor3 = Tokens.Color.Content.Muted.Color3,
                ImageTransparency = Tokens.Color.Content.Muted.Transparency,
            }
        )
    local createElement_14 = React.createElement
    local v16 = {ref = u7, Text = a1.text}
    local success, err = pcall(function() -- Line: 80
        local CoreGui = game:GetService("CoreGui")
        local Name = CoreGui.Name

        return CoreGui
    end)
    v16.TextInputType = success and err ~= nil and a1.textInputType or nil
    v16.ClearTextOnFocus = false
    local new = UDim2.new
    local v17 = 0

    if a1.iconLeading then
        v17 = v17 - Size_400 - Tokens.Gap.Small * 2
    end

    if a1.iconButton then
        v17 = v17 - Size_400 - Tokens.Gap.Small * 2
    end

    v16.Size = new(1, v17, 1, 0)
    v16.TextEditable = not a1.disabled
    v16.BackgroundTransparency = 1
    v16.TextXAlignment = Enum.TextXAlignment.Left
    v16.TextYAlignment = Enum.TextYAlignment.Center
    v16.FontFace = normalizeFontFace(Tokens.Typography.BodyLarge.Font)
    v16.OpenTypeFeatures = if not UIBloxConfig.enableOpenTypeSupport then
        nil
    else
        if not a1.openTypeFeatures then nil else a1.openTypeFeatures
    v16.TextSize = Tokens.Typography.BodyLarge.FontSize
    v16.LineHeight = 1
    v16.TextColor3 = Tokens.Color.Content.Emphasis.Color3
    v16.TextTransparency = Tokens.Color.Content.Emphasis.Transparency
    v16.PlaceholderText = a1.placeholder
    v16.PlaceholderColor3 = Tokens.Color.Content.Default.Color3
    v16.ClipsDescendants = true
    v16.Selectable = false
    v16.LayoutOrder = 2
    v16[React.Event.Focused] = onFocusGained
    v16[React.Event.FocusLost] = onFocusLost
    v16[React.Change.Text] = onTextChange
    v15.TextBox = createElement_14("TextBox", v16)

    if not a1.iconButton then
        v1 = nil
    else
        local createElement_15 = React.createElement
        local Button = ImageSetComponent.Button
        v16 = {
            BackgroundTransparency = 1,
            Image = a1.iconButton,
            Size = UDim2.new(0, Size_400, 0, Size_400),
            ImageColor3 = Tokens.Color.Content.Muted.Color3,
            Selectable = not a1.disabled,
            SelectionImageObject = v7,
            LayoutOrder = 3,
        }
        local Activated_2 = React.Event.Activated
        v16[Activated_2] = if a1.disabled then nil else a1.onButtonPress
        v1 = createElement_15(Button, v16)
    end

    v15.IconButton = v1
    v13.BorderFrame = createElement_8("Frame", v14, v15)
    v11.Input = createElement_5("ImageButton", v12, v13)
    v9.InputCanvas = createElement_4("CanvasGroup", v10, v11)
    v9.HelperText = if not a1.hint then
        nil
    else
        React.createElement(
            HelperText,
            {LayoutOrder = 3, text = a1.hint, error = a1.error}
        )

    return createElement("Frame", v8, v9)
end