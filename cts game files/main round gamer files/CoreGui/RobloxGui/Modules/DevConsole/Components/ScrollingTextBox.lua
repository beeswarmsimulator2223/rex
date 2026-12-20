-- Script path: game:GetService("CoreGui").RobloxGui.Modules.DevConsole.Components.ScrollingTextBox
-- Decompile time: 3.48 ms

local CorePackages = game:GetService("CorePackages")
local UserInputService = game:GetService("UserInputService")
local TextService = game:GetService("TextService")
local Cryo = require(CorePackages.Packages.Cryo)
local Roact = require(CorePackages.Packages.Roact)
local u27 = Roact.Component:extend("ScrollingTextBox")

function u27.init(a1, a2) -- Line: 12; upvalues: TextService (val), Roact (val)
    local TextSize_2 = TextService:GetTextSize("A", a2.TextSize, a2.Font, (Vector2.new(0, 0)))

    function a1.adjustOffset() -- Line: 15; upvalues: a1 (val)
        if a1.clipBox.current and a1.textboxRef.current then
            local fontDims = a1.state.fontDims
            local v1 = a1.textboxRef.current.CursorPosition - 1
            local v2 = v1 - math.ceil(a1.state.innerXOffset / fontDims.X)
            local v3 = math.floor(a1.clipBox.current.AbsoluteSize.X * 0.9 / fontDims.X)

            if v3 < v2 then
                a1:setState({innerXOffset = (v1 - v3) * fontDims.X})
                return
            end

            if v2 < 0 then
                a1:setState({innerXOffset = v1 * fontDims.X})
            end
        end
    end

    a1.clipBox = Roact.createRef()
    local forwardRef = a1.props.forwardRef or Roact.createRef()
    a1.textboxRef = forwardRef
    a1.state = {innerXOffset = 0, fontDims = TextSize_2}
end

function u27.didMount(a1) -- Line: 49; upvalues: UserInputService (val)
    if not a1.onFocusConnection then
        a1.onFocusConnection = UserInputService.InputBegan:Connect(function(a1_2) -- Line: 51; upvalues: a1 (val)
            if a1.textboxRef.current and a1.textboxRef.current:IsFocused() then
                if a1_2.KeyCode == Enum.KeyCode.Home then
                    a1.textboxRef.current.CursorPosition = 0
                    return
                end

                if a1_2.KeyCode == Enum.KeyCode.End then
                    a1.textboxRef.current.CursorPosition = #a1.textboxRef.current.text + 1
                    return
                end

                a1.adjustOffset()
            end
        end)
    end
end

function u27.willUnmount(a1) -- Line: 66
    if a1.onFocusConnection then
        a1.onFocusConnection:Disconnect()

        a1.onFocusConnection = nil
    end
end

function u27.render(a1) -- Line: 73; upvalues: Roact (val)
    local Position = a1.props.Position
    local Size = a1.props.Size
    local PlaceholderText = a1.props.PlaceholderText
    local TextColor3 = a1.props.TextColor3
    local TextSize = a1.props.TextSize
    local Font = a1.props.Font
    local Text = a1.props.Text
    local ClearTextOnFocus = a1.props.ClearTextOnFocus
    local ShowNativeInput = a1.props.ShowNativeInput
    local TextBoxFocusLost = a1.props.TextBoxFocusLost
    local innerXOffset = a1.state.innerXOffset
    local createElement = Roact.createElement
    local v1 = {Position = Position, Size = Size, BackgroundTransparency = 1, ClipsDescendants = true}
    v1[Roact.Ref] = a1.clipBox
    local v2 = {}
    local createElement_2 = Roact.createElement
    local v3 = {
        Position = UDim2.new(0, -innerXOffset, 0, 0),
        Size = UDim2.new(1, innerXOffset, 1, 0),
        BackgroundTransparency = 1,
        ShowNativeInput = ShowNativeInput,
        ClearTextOnFocus = ClearTextOnFocus,
        TextColor3 = TextColor3,
        TextXAlignment = 0,
        TextSize = TextSize,
        Text = Text,
        Font = Font,
        PlaceholderText = PlaceholderText,
    }
    v3[Roact.Ref] = a1.textboxRef
    v3[Roact.Change.CursorPosition] = a1.adjustOffset
    v3[Roact.Event.FocusLost] = TextBoxFocusLost
    v2.TextBox = createElement_2("TextBox", v3)

    return createElement("Frame", v1, v2)
end

return Roact.forwardRef(function(a1, a2) -- Line: 119; upvalues: Roact (val), u27 (val), Cryo (val)
    return Roact.createElement(
        u27,
        Cryo.Dictionary.join(
            a1,
            {forwardRef = a2}
        )
    )
end)