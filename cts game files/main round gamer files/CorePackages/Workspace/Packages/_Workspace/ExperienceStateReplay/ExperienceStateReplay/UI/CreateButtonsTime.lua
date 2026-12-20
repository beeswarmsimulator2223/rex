-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExperienceStateReplay.ExperienceStateReplay.UI.CreateButtonsTime
-- Decompile time: 5.12 ms

local Parent = script.Parent
local ButtonAssets = require(Parent.ButtonAssets)
local SecondsToTimeStr = require(Parent.SecondsToTimeStr)
local u8 = {}
u8.regularColor = Color3.fromRGB(255, 255, 255)
u8.hoverColor = Color3.fromRGB(200, 200, 200)
u8.clickColor = Color3.fromRGB(150, 150, 150)

function u8.createButtonsTime(a1) -- Line: 12; upvalues: u8 (val), ButtonAssets (val), SecondsToTimeStr (val)
    function a1.createControlBarButton(a1_2, a2)
        -- Line: 14
        -- upvalues: a1 (val), u8 (upval)
        -- types: a1_2: string, a2: boolean
        local ImageButton = Instance.new("ImageButton")
        ImageButton.Name = "ControlBarButton"
        ImageButton.Parent = a1.ButtonsTimeControlBar
        ImageButton.BackgroundTransparency = 1
        ImageButton.Image = a1_2
        ImageButton.ImageColor3 = u8.regularColor
        ImageButton.AnchorPoint = Vector2.new(0, 0.5)
        ImageButton.Size = UDim2.new(0.1, 0, 0.9, 0)
        ImageButton.SizeConstraint = Enum.SizeConstraint.RelativeXY

        ImageButton:SetAttribute("useHoverColor", true)

        ImageButton.MouseEnter:Connect(function() -- Line: 26; upvalues: ImageButton (val), u8 (upval)
            if ImageButton:GetAttribute("useHoverColor") then
                ImageButton.ImageColor3 = u8.hoverColor
            end
        end)

        ImageButton.MouseLeave:Connect(function() -- Line: 31; upvalues: ImageButton (val), u8 (upval)
            if ImageButton:GetAttribute("useHoverColor") then
                ImageButton.ImageColor3 = u8.regularColor
            end
        end)

        ImageButton.MouseButton1Down:Connect(function() -- Line: 36; upvalues: ImageButton (val), u8 (upval)
            ImageButton.ImageColor3 = u8.clickColor
        end)

        if a2 then
            ImageButton.MouseButton1Up:Connect(function() -- Line: 40; upvalues: ImageButton (val), u8 (upval)
                ImageButton.ImageColor3 = u8.hoverColor
            end)
        end

        local UISizeConstraint = Instance.new("UISizeConstraint")
        UISizeConstraint.MaxSize = Vector2.new(a1.maxControlBarHeight * 0.9, a1.maxControlBarHeight * 0.9)
        UISizeConstraint.Parent = ImageButton

        return ImageButton
    end

    a1.PlayButton = a1.createControlBarButton(ButtonAssets.PlayButton, true)
    a1.PlayButton.LayoutOrder = 2
    a1.StopButton = a1.createControlBarButton(ButtonAssets.StopButton, false)
    a1.StopButton.LayoutOrder = 3
    a1.ReverseButton = a1.createControlBarButton(ButtonAssets.ReverseButton, false)
    a1.ReverseButton.LayoutOrder = 4
    a1.CurrentTimeLabel = Instance.new("TextLabel")
    a1.CurrentTimeLabel.Name = "CurrentTimeLabel"
    a1.CurrentTimeLabel.Font = Enum.Font.SourceSans
    a1.CurrentTimeLabel.TextXAlignment = Enum.TextXAlignment.Left
    a1.CurrentTimeLabel.TextYAlignment = Enum.TextYAlignment.Center
    a1.CurrentTimeLabel.AnchorPoint = Vector2.new(0, 0.5)
    a1.CurrentTimeLabel.Size = UDim2.new(0.4, 0, 1.3, 0)
    a1.CurrentTimeLabel.SizeConstraint = Enum.SizeConstraint.RelativeXY
    a1.CurrentTimeLabel.BackgroundTransparency = 1
    a1.CurrentTimeLabel.Text = SecondsToTimeStr.convertSecondsToTimeStr(0)
    a1.CurrentTimeLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    a1.CurrentTimeLabel.TextScaled = true
    a1.CurrentTimeLabel.LayoutOrder = 5
    a1.CurrentTimeLabel.Parent = a1.ButtonsTimeControlBar
    local UIPadding = Instance.new("UIPadding")
    UIPadding.PaddingBottom = UDim.new(0.05, 0)
    UIPadding.Parent = a1.CurrentTimeLabel
end

return u8