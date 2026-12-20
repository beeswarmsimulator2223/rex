-- Script path: game:GetService("CoreGui").RobloxGui.Modules.DevConsole.Components.Log.DevConsoleCommandLine
-- Decompile time: 5.10 ms

local CorePackages = game:GetService("CorePackages")
local UserInputService = game:GetService("UserInputService")
local LogService = game:GetService("LogService")
local Roact = require(CorePackages.Packages.Roact)
local DataConsumer = require(script.Parent.Parent.DataConsumer)
local ScrollingTextBox = require(script.Parent.Parent.ScrollingTextBox)
local Constants = require(script.Parent.Parent.Parent.Constants)
local CommandLineIndent = Constants.LogFormatting.CommandLineIndent
local CommandLine = Constants.DefaultFontSize.CommandLine
local Log = Constants.Font.Log
local v1 = Roact.PureComponent:extend("DevConsoleCommandLine")

function v1.init(a1) -- Line: 17; upvalues: LogService (val), Roact (val)
    function a1.onFocusLost(a1, a2, a3) -- Line: 18; upvalues: LogService (upval)
        if a2 then
            LogService:ExecuteScript(a1.Text)
            a1:CaptureFocus()
        end
    end

    a1.textbox = Roact.createRef()
end

function v1.didMount(a1) -- Line: 28; upvalues: UserInputService (val)
    if not a1.onFocusConnection then
        a1.onFocusConnection = UserInputService.InputBegan:Connect(function(a1_2) -- Line: 30; upvalues: a1 (val)
            if a1.textbox.current and a1.textbox.current:IsFocused() then
                local v1
                local current = a1.textbox.current
                local ServerLogData = a1.props.ServerLogData
                local v2 = ServerLogData:getCommandLineHistory()
                local v3 = ServerLogData:getCommandLineIndex()

                if a1_2.KeyCode == Enum.KeyCode.Up then
                    v1 = v3 + 1
                    v1 = math.min(v2:getSize(), v1)
                    v3 = v1
                    current.Text = v2:reverseAt(v1) or ""
                elseif a1_2.KeyCode == Enum.KeyCode.Down then
                    v1 = math.max(0, v3 - 1)
                    v3 = v1
                    current.Text = v2:reverseAt(v1) or ""
                elseif a1_2.KeyCode == Enum.KeyCode.Return then
                    if #current.Text:gsub("%s+", "") > 0 and (v2:reverseAt(1)) ~= current.Text then
                        v2:push_back(current.Text)
                    end

                    v3 = 0
                elseif v3 ~= 0 then
                    v3 = 0
                end

                ServerLogData:setCommandLineIndex(v3)
            end
        end)
    end

    if not a1.fixUnwantedReturnCapture then
        a1.fixUnwantedReturnCapture = UserInputService.InputEnded:Connect(function(a1_2)
            -- Line: 70
            -- upvalues: a1 (val)
            if a1.textbox.current
                and a1.textbox.current:IsFocused()
                and a1_2.KeyCode == Enum.KeyCode.Return then
                a1.textbox.current.Text = ""
            end
        end)
    end
end

function v1.willUnmount(a1) -- Line: 80
    if a1.onFocusConnection then
        a1.onFocusConnection:Disconnect()

        a1.onFocusConnection = nil
    end

    if a1.fixUnwantedReturnCapture then
        a1.fixUnwantedReturnCapture:Disconnect()

        a1.fixUnwantedReturnCapture = nil
    end
end

function v1.render(a1)
    -- Line: 91
    -- upvalues: Roact (val), Constants (val), CommandLineIndent (val), CommandLine (val), Log (val)
    -- upvalues: ScrollingTextBox (val)
    local height = a1.props.height
    local pos = a1.props.pos
    local v1 = ""
    local v2 = a1.props.ServerLogData:getCommandLineIndex()

    if v2 ~= 0 then
        v1 = a1.props.ServerLogData:getCommandLineHistory():reverseAt(v2) or ""
    end

    local createElement = Roact.createElement
    local v3 = {
        BackgroundTransparency = 0,
        BorderSizePixel = 1,
        Position = pos,
        Size = UDim2.new(1, 0, 0, height),
        BackgroundColor3 = Constants.Color.TextBoxGray,
        BorderColor3 = Constants.Color.BorderGray,
    }
    local v4 = {
        Arrow = Roact.createElement(
            "TextLabel",
            {
                BackgroundTransparency = 1,
                Text = "> ",
                Size = UDim2.new(0, CommandLineIndent, 1, 0),
                TextSize = CommandLine,
                Font = Log,
                TextColor3 = Constants.Color.Text,
                TextXAlignment = Enum.TextXAlignment.Right,
            }
        ),
    }
    local createElement_3 = Roact.createElement
    local v5 = {
        Position = UDim2.new(0, CommandLineIndent, 0, 0),
        Size = UDim2.new(1, -CommandLineIndent, 0, height),
        ShowNativeInput = true,
        ClearTextOnFocus = false,
        TextColor3 = Constants.Color.Text,
        TextXAlignment = 0,
        TextSize = CommandLine,
        Text = v1,
        Font = Log,
        PlaceholderText = "command line",
    }
    v5[Roact.Ref] = a1.textbox
    v5.TextBoxFocusLost = a1.onFocusLost
    v4.InputField = createElement_3(ScrollingTextBox, v5)

    return createElement("Frame", v3, v4)
end

return DataConsumer(v1, "ServerLogData")