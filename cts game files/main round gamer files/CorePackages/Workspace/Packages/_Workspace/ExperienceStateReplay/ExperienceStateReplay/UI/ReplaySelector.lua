-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExperienceStateReplay.ExperienceStateReplay.UI.ReplaySelector
-- Decompile time: 4.92 ms

local Parent_2 = script.Parent.Parent
local GetFStringPlaybackGuid = require(Parent_2.Flags.GetFStringPlaybackGuid)

return {
    create = function(a1, a2) -- Line: 7; upvalues: GetFStringPlaybackGuid (val)
        local Frame = Instance.new("Frame")
        Frame.Name = "ReplaySelector"
        Frame.Size = UDim2.fromOffset(300, 250)
        Frame.Position = UDim2.fromScale(0.5, 0.5)
        Frame.AnchorPoint = Vector2.new(0.5, 0.5)
        Frame.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
        Frame.BorderSizePixel = 0
        Frame.Parent = a1.screenGui
        local UICorner = Instance.new("UICorner")
        UICorner.CornerRadius = UDim.new(0, 8)
        UICorner.Parent = Frame
        local TextLabel = Instance.new("TextLabel")
        TextLabel.Name = "TitleLabel"
        TextLabel.Size = UDim2.new(1, 0, 0, 30)
        TextLabel.Position = UDim2.new(0, 0, 0, 10)
        TextLabel.BackgroundTransparency = 1
        TextLabel.Text = "Enter Engine Context"
        TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
        TextLabel.Font = Enum.Font.SourceSansBold
        TextLabel.TextSize = 16
        TextLabel.Parent = Frame
        local TextBox = Instance.new("TextBox")
        TextBox.Name = "GuidInput"
        TextBox.Size = UDim2.new(0.9, 0, 0, 40)
        TextBox.Position = UDim2.new(0.5, 0, 0, 50)
        TextBox.AnchorPoint = Vector2.new(0.5, 0)
        TextBox.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
        TextBox.TextColor3 = Color3.fromRGB(255, 255, 255)
        TextBox.PlaceholderText = "Paste GUID here..."
        TextBox.Font = Enum.Font.SourceSans
        TextBox.TextSize = 14
        TextBox.Text = GetFStringPlaybackGuid()
        TextBox.Parent = Frame
        local UICorner_2 = Instance.new("UICorner")
        UICorner_2.CornerRadius = UDim.new(0, 4)
        UICorner_2.Parent = TextBox
        local TextButton_2 = Instance.new("TextButton")
        TextButton_2.Name = "CloseButton"
        TextButton_2.Size = UDim2.fromOffset(30, 30)
        TextButton_2.Position = UDim2.new(1, -4, 0, 4)
        TextButton_2.AnchorPoint = Vector2.new(1, 0)
        TextButton_2.BackgroundTransparency = 1
        TextButton_2.Text = "X"
        TextButton_2.TextColor3 = Color3.fromRGB(200, 200, 200)
        TextButton_2.Font = Enum.Font.SourceSansBold
        TextButton_2.TextSize = 18
        TextButton_2.Parent = Frame
        local TextButton = Instance.new("TextButton")
        TextButton.Name = "OpenReplaySelectorButton"
        TextButton.Size = UDim2.fromOffset(100, 30)
        TextButton.Position = UDim2.new(0, 10, 0, 10)
        TextButton.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
        TextButton.TextColor3 = Color3.fromRGB(255, 255, 255)
        TextButton.Text = "Replay Input"
        TextButton.Font = Enum.Font.SourceSansBold
        TextButton.TextSize = 14
        TextButton.Visible = false
        TextButton.Parent = a1.screenGui
        local UICorner_3 = Instance.new("UICorner")
        UICorner_3.CornerRadius = UDim.new(0, 4)
        UICorner_3.Parent = TextButton

        TextButton.MouseButton1Click:Connect(function() -- Line: 77; upvalues: Frame (val), TextButton (val)
            Frame.Visible = true
            TextButton.Visible = false
        end)

        TextButton_2.MouseButton1Click:Connect(function() -- Line: 82; upvalues: Frame (val), TextButton (val)
            Frame.Visible = false
            TextButton.Visible = true
        end)

        local TextButton_3 = Instance.new("TextButton")
        TextButton_3.Name = "SubmitButton"
        TextButton_3.Size = UDim2.new(0.5, 0, 0, 30)
        TextButton_3.Position = UDim2.new(0.5, 0, 0, 200)
        TextButton_3.AnchorPoint = Vector2.new(0.5, 0)
        TextButton_3.BackgroundColor3 = Color3.fromRGB(0, 120, 215)
        TextButton_3.TextColor3 = Color3.fromRGB(255, 255, 255)
        TextButton_3.Text = "Load Replay"
        TextButton_3.Font = Enum.Font.SourceSansBold
        TextButton_3.TextSize = 14
        TextButton_3.Parent = Frame
        local UICorner_4 = Instance.new("UICorner")
        UICorner_4.CornerRadius = UDim.new(0, 4)
        UICorner_4.Parent = TextButton_3

        TextButton_3.MouseButton1Click:Connect(function() -- Line: 103; upvalues: a2 (val), TextBox (val)
            if a2 then
                a2(TextBox.Text)
            end
        end)

        return {
            Container = Frame,
            SetVisible = function(a1, a2) -- Line: 113; upvalues: Frame (val), TextButton (val); types: a1: table, a2: boolean
                Frame.Visible = a2
                TextButton.Visible = not a2
            end,
        }
    end,
}