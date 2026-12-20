-- Script path: game:GetService("CoreGui").RobloxGui.Modules.DevConsole.Components.DevConsoleTopBar
-- Decompile time: 6.63 ms

local CorePackages = game:GetService("CorePackages")
local RobloxGui = game:GetService("CoreGui").RobloxGui
local TextService = game:GetService("TextService")
local Roact = require(CorePackages.Packages.Roact)
local RoactRodux = require(CorePackages.Packages.RoactRodux)
local Constants = require(script.Parent.Parent.Constants)
local FrameHeight = Constants.TopBarFormatting.FrameHeight
local u33 = 0.5 * FrameHeight
local u35 = (FrameHeight - u33) / 2
local UserInputService = game:GetService("UserInputService")
local TextSize = TextService:GetTextSize("Developer Console", Constants.DefaultFontSize.TopBar, Constants.Font.TopBar, (Vector2.new(0, 0)))
local LiveUpdateElement = require(script.Parent.Parent.Components.LiveUpdateElement)
local SetDevConsolePosition = require(script.Parent.Parent.Actions.SetDevConsolePosition)
local v1 = Roact.Component:extend("DevConsoleTopBar")

function v1.init(a1) -- Line: 24; upvalues: UserInputService (val), Roact (val)
    a1.inputChangedConnection = nil
    a1.inputChangedDisconnectRetries = 0

    function a1.inputBegan(a1_2, a2) -- Line: 29; upvalues: a1 (val), UserInputService (upval)
        if a1.props.isMinimized then
            return
        end

        if a2.UserInputType == Enum.UserInputType.MouseButton1 then
            local AbsolutePosition = a1.ref.current.AbsolutePosition
            local v1 = Vector3.new(AbsolutePosition.X, AbsolutePosition.Y, 0)

            if a1.inputChangedConnection then
                a1.inputChangedConnection:Disconnect()

                a1.inputChangedConnection = nil
            end

            a1.inputChangedConnection = UserInputService.InputChanged:Connect(function(a1_2)
                -- Line: 44
                -- upvalues: a1 (upval)
                a1.inputChanged(nil, a1_2)
            end)
            a1:setState({moving = true, startPos = v1, startOffset = a2.Position})

            a1.inputChangedDisconnectRetries = 1
        end
    end

    function a1.inputChanged(a1_2, a2) -- Line: 58; upvalues: a1 (val)
        if a1.state.moving then
            if a2.UserInputType ~= Enum.UserInputType.MouseMovement then
                return
            end

            local v1 = a1.state.startPos - a1.state.startOffset + a2.Position
            a1.props.dispatchSetDevConsolePosition((UDim2.new(0, v1.X, 0, v1.Y)))

            return
        end

        if a1.inputChangedConnection then
            if 0 < a1.inputChangedDisconnectRetries then
                a1.inputChangedDisconnectRetries = a1.inputChangedDisconnectRetries - 1
                return
            end

            a1.inputChangedConnection:Disconnect()

            a1.inputChangedConnection = nil
        end
    end

    function a1.inputEnded(a1_2, a2) -- Line: 75; upvalues: a1 (val)
        if a2.UserInputType == Enum.UserInputType.MouseButton1
            and a2.UserInputState == Enum.UserInputState.End then
            if a1.inputChangedConnection then
                a1.inputChangedConnection:Disconnect()

                a1.inputChangedConnection = nil
            end

            a1:setState({moving = false})
        end
    end

    a1.ref = Roact.createRef()
end

function v1.render(a1)
    -- Line: 95
    -- upvalues: Roact (val), Constants (val), TextSize (val), FrameHeight (val), LiveUpdateElement (val), u33 (val)
    -- upvalues: u35 (val)
    local isMinimized = a1.props.isMinimized
    local formFactor = a1.props.formFactor
    local onMinimizeClicked = a1.props.onMinimizeClicked
    local onMaximizeClicked = a1.props.onMaximizeClicked
    local onCloseClicked = a1.props.onCloseClicked
    local moving = a1.state.moving
    local v1 = {
        WindowTitle = Roact.createElement(
            "TextLabel",
            {
                Text = "Developer Console",
                BackgroundTransparency = 1,
                TextSize = Constants.DefaultFontSize.TopBar,
                TextColor3 = Color3.new(1, 1, 1),
                Font = Constants.Font.TopBar,
                Size = UDim2.new(0, TextSize.X, 0, FrameHeight),
                Position = UDim2.new(0, 4, 0, 0),
                BackgroundColor3 = Constants.Color.BaseGray,
                TextXAlignment = Enum.TextXAlignment.Left,
            }
        ),
    }
    local v2 = TextSize.X + 8
    local v3 = UDim2.new(0, v2, 0, 0)
    local v4 = UDim2.new(1, -2 * v2, 0, FrameHeight)

    if isMinimized then
        v3 = UDim2.new(0, 0, 1, 0)
        v4 = UDim2.new(1, 0, 1, 0)
    elseif a1.ref.current then
        v4 = UDim2.new(0, a1.ref.current.AbsoluteSize.X - 2 * TextSize.X, 0, FrameHeight)
    end

    v1.LiveStatsModule = Roact.createElement(
        LiveUpdateElement,
        {topBarLiveUpdate = a1.props.topBarLiveUpdate, size = v4, position = v3}
    )

    if formFactor == Constants.FormFactor.Large then
        if isMinimized then
            v1.MaxButton = Roact.createElement(
                "ImageButton",
                {
                    Size = UDim2.new(0, u33, 0, u33),
                    Position = UDim2.new(1, -2 * FrameHeight + u35, 0, u35),
                    BorderColor3 = Color3.new(0, 0, 1),
                    BackgroundColor3 = Constants.Color.BaseGray,
                    BackgroundTransparency = 1,
                    Image = Constants.Image.Maximize,
                    [Roact.Event.Activated] = onMaximizeClicked,
                }
            )
        else
            v1.MinButton = Roact.createElement(
                "ImageButton",
                {
                    Size = UDim2.new(0, u33, 0, u33),
                    Position = UDim2.new(1, -2 * FrameHeight + u35, 0, u35),
                    BorderColor3 = Color3.new(1, 0, 0),
                    BackgroundColor3 = Constants.Color.BaseGray,
                    BackgroundTransparency = 1,
                    Image = Constants.Image.Minimize,
                    [Roact.Event.Activated] = onMinimizeClicked,
                }
            )
        end
    end

    v1.CloseButton = Roact.createElement(
        "ImageButton",
        {
            Size = UDim2.new(0, u33, 0, u33),
            Position = UDim2.new(1, -FrameHeight + u35, 0, u35),
            BorderColor3 = Color3.new(0, 1, 0),
            BackgroundColor3 = Constants.Color.BaseGray,
            BackgroundTransparency = 1,
            ZIndex = 2,
            Image = Constants.Image.Close,
            [Roact.Event.Activated] = onCloseClicked,
        }
    )
    local createElement_6 = Roact.createElement
    local v5 = {
        Size = UDim2.new(1, 0, 0, FrameHeight),
        BackgroundColor3 = Constants.Color.Black,
        BackgroundTransparency = 0.5,
        AutoButtonColor = false,
        LayoutOrder = 1,
    }
    v5[Roact.Ref] = a1.ref
    v5[Roact.Event.InputBegan] = a1.inputBegan
    v5[Roact.Event.InputEnded] = a1.inputEnded

    return createElement_6("ImageButton", v5, v1)
end

return RoactRodux.UNSTABLE_connect2(
    nil,
    function(a1) -- Line: 191; upvalues: SetDevConsolePosition (val)
        return {
            dispatchSetDevConsolePosition = function(a1_2) -- Line: 193; upvalues: a1 (val), SetDevConsolePosition (upval)
                a1(SetDevConsolePosition(a1_2))
            end,
        }
    end
)(v1)