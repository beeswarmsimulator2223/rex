-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExperienceStateReplay.ExperienceStateReplay.UI.CreateHelpText
-- Decompile time: 3.07 ms

local v1 = {}
local CreateButtonsTime = require(script.Parent.CreateButtonsTime)

function v1.createHelpText(a1) -- Line: 7; upvalues: CreateButtonsTime (val)
    a1.HelpRevealer = Instance.new("TextLabel")
    a1.HelpRevealer.Name = "HelpRevealer"
    a1.HelpRevealer.Font = Enum.Font.SourceSans
    a1.HelpRevealer.TextXAlignment = Enum.TextXAlignment.Center
    a1.HelpRevealer.TextYAlignment = Enum.TextYAlignment.Center
    a1.HelpRevealer.Size = UDim2.new(0.5, 0, 1.3, 0)
    a1.HelpRevealer.SizeConstraint = Enum.SizeConstraint.RelativeXY
    a1.HelpRevealer.AnchorPoint = Vector2.new(0.5, 0.5)
    a1.HelpRevealer.Position = UDim2.new(0.5, 0, 0.5, 0)
    a1.HelpRevealer.BackgroundTransparency = 1
    a1.HelpRevealer.Text = "?"
    a1.HelpRevealer.TextColor3 = CreateButtonsTime.regularColor
    a1.HelpRevealer.TextScaled = true
    a1.HelpRevealer.Parent = a1.HelpBar
    local UIPadding = Instance.new("UIPadding")
    UIPadding.PaddingBottom = UDim.new(0.05, 0)
    UIPadding.Parent = a1.HelpRevealer
    a1.HelpDescription = Instance.new("TextLabel")
    a1.HelpDescription.Name = "HelpDescription"
    a1.HelpDescription.Font = Enum.Font.SourceSans
    a1.HelpDescription.TextXAlignment = Enum.TextXAlignment.Left
    a1.HelpDescription.TextYAlignment = Enum.TextYAlignment.Top
    a1.HelpDescription.AnchorPoint = Vector2.new(1, 1)
    a1.HelpDescription.Position = UDim2.new(1, 0, 0, 0)
    a1.HelpDescription.Size = UDim2.new(5.3, 0, 2.5, 0)
    a1.HelpDescription.SizeConstraint = Enum.SizeConstraint.RelativeXY
    a1.HelpDescription.BorderSizePixel = 0
    a1.HelpDescription.BackgroundColor3 = a1.defaultBackgroundColor3
    a1.HelpDescription.BackgroundTransparency = a1.defaultBackgroundTransparency
    a1.HelpDescription.RichText = true
    a1.HelpDescription.Text = "<b>Shortcuts</b>\n<u>space</u> - play/pause\n<u>r</u> - rewind\n<u>s</u> - stop"
    a1.HelpDescription.TextColor3 = Color3.fromRGB(255, 255, 255)
    a1.HelpDescription.TextScaled = Enum.AutomaticSize.XY
    a1.HelpDescription.Parent = a1.HelpBar
    a1.HelpDescription.Visible = false
    local UIPadding_2 = Instance.new("UIPadding")
    UIPadding_2.PaddingLeft = UDim.new(0.02, 0)
    UIPadding_2.PaddingBottom = UDim.new(0.02, 0)
    UIPadding_2.Parent = a1.HelpDescription

    a1.HelpRevealer.MouseEnter:Connect(function() -- Line: 55; upvalues: a1 (val), CreateButtonsTime (upval)
        a1.HelpRevealer.TextColor3 = CreateButtonsTime.hoverColor
        a1.HelpDescription.Visible = true
    end)

    a1.HelpRevealer.MouseLeave:Connect(function() -- Line: 60; upvalues: a1 (val), CreateButtonsTime (upval)
        a1.HelpRevealer.TextColor3 = CreateButtonsTime.regularColor
        a1.HelpDescription.Visible = false
    end)
end

return v1