-- Script path: game:GetService("CorePackages").Packages._Index.SocialLibraries.SocialLibraries.Components.AlertViews.InputAlertView
-- Decompile time: 3.04 ms

local SocialLibraries = script:FindFirstAncestor("SocialLibraries")
local dependencies = require(SocialLibraries.dependencies)
local Roact = dependencies.Roact
local ButtonType = dependencies.UIBlox.App.Button.Enum.ButtonType
local Components = SocialLibraries.Components
local UserInputService = dependencies.UserInputService
local AlertViewBuilder = require(Components.AlertViewBuilder.AlertViewBuilder)
local v1 = Roact.Component:extend("InputAlertView")
v1.defaultProps = {
    titleText = "TestTitle",
    cancelText = "TestCancel",
    confirmText = "TestConfirm",
    inputText = "TestInput",
    maxCharacters = 150,
    soakAreaTransparency = 0.9,
    shouldAdjustForKeyboard = true,
    onActivated = function() -- Line: 23
    end,
    onModalClose = function() -- Line: 25
    end,
    screenSize = Vector2.new(0, 0),
    soakAreaColor3 = Color3.fromRGB(0, 0, 255),
}

function v1.init(a1) -- Line: 34; upvalues: Roact (val), UserInputService (val)
    a1.ref = Roact.createRef()

    function a1.onTextChanged(a1_2) -- Line: 36; upvalues: a1 (val)
        a1:setState({inputText = a1_2, inputLengthExceeded = a1.props.maxCharacters < #a1_2})
    end

    function a1.onButtonActivated() -- Line: 43; upvalues: a1 (val)
        a1.closing = true
    end

    function a1.updateModalPosition() -- Line: 47; upvalues: a1 (val), UserInputService (upval)
        local v1 = {}
        local v2 = UserInputService.OnScreenKeyboardVisible
            and a1.state.yPosition + a1.ref:getValue().AbsoluteSize.Y
                - UserInputService.OnScreenKeyboardPosition.Y
            or 0
        v1.keyboardOffset = v2

        a1:setState(v1)
    end

    function a1.onModalStayOpen() -- Line: 57; upvalues: a1 (val)
        a1.closing = false

        if a1.props.shouldAdjustForKeyboard then
            a1.updateModalPosition()
        end
    end

    if a1.props.shouldAdjustForKeyboard then
        a1.keyboardConnection = (UserInputService:GetPropertyChangedSignal("OnScreenKeyboardVisible")):connect(function()
            -- Line: 69
            -- upvalues: a1 (val)
            spawn(function() -- Line: 71; upvalues: a1 (upval)
                if a1.isMounted and not a1.closing then
                    a1.updateModalPosition()
                end
            end)
        end)
    end

    function a1.onPositionChanged(a1_2) -- Line: 82; upvalues: a1 (val)
        if not a1.isMounted then
            return
        end

        if a1_2.AbsolutePosition.Y ~= a1.state.yPosition then
            a1:setState({yPosition = a1_2.AbsolutePosition.Y})
        end
    end

    a1.closing = false
    a1.state = {
        inputLengthExceeded = false,
        keyboardOffset = 0,
        yPosition = 0,
        inputText = a1.props.inputText,
    }
end

function v1.render(a1) -- Line: 102; upvalues: ButtonType (val), Roact (val), AlertViewBuilder (val)
    local v1
    local props = a1.props
    local maxCharacters = props.maxCharacters

    if props.displayFailed then
        v1 = {
            {
                buttonType = ButtonType.Alert,
                props = {text = props.failedText, onActivated = props.onActivated},
            },
        }
    else
        v1 = {
            {
                buttonType = ButtonType.Secondary,
                props = {
                    text = props.cancelText,
                    onActivated = function() -- Line: 113
                    end,
                },
            },
            {
                buttonType = ButtonType.PrimarySystem,
                props = {
                    text = props.confirmText,
                    isDisabled = a1.state.inputLengthExceeded,
                    onActivated = props.onActivated,
                },
            },
        }
    end

    local createElement = Roact.createElement
    local v2 = {Size = UDim2.new(1, 0, 1, -a1.state.keyboardOffset), Transparency = 1}
    v2[Roact.Change.AbsolutePosition] = a1.onPositionChanged
    v2[Roact.Ref] = a1.ref

    return createElement(
        "Frame",
        v2,
        {
            AlertView = Roact.createElement(
                AlertViewBuilder,
                {
                    buttons = v1,
                    inputLengthExceeded = a1.state.inputLengthExceeded,
                    onActivated = a1.onButtonActivated,
                    onModalClose = props.onModalClose,
                    onModalStayOpen = a1.onModalStayOpen,
                    soakAreaColor3 = a1.props.soakAreaColor3,
                    soakAreaTransparency = a1.props.soakAreaTransparency,
                    textboxes = {
                        InputBox = {
                            LayoutOrder = 1,
                            belowText = maxCharacters and #a1.state.inputText .. "/" .. maxCharacters,
                            belowTextAlignment = Enum.TextXAlignment.Right,
                            onTextChanged = a1.onTextChanged,
                            PlaceholderText = props.placeholderText,
                            Text = props.inputText,
                            warningText = a1.props.warningText,
                        },
                    },
                    title = props.titleText,
                    screenSize = props.screenSize,
                }
            ),
        }
    )
end

function v1.didMount(a1) -- Line: 168
    a1.isMounted = true
end

function v1.willUnmount(a1) -- Line: 172
    a1.isMounted = false

    if a1.keyboardConnection then
        a1.keyboardConnection:Disconnect()

        a1.keyboardConnection = nil
    end
end

return v1