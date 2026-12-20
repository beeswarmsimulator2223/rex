-- Script path: game:GetService("Workspace").VehiclesGarage.ChassisGloofuzz0782.Gun["155mm XM297E2"].Config.GunControls.UI
-- Decompile time: 9.77 ms

return {
    init = function(a1) -- Line: 3
        a1.ui = Instance.new("ScreenGui", game.Players.LocalPlayer.PlayerGui)
        a1.ui.Name = "ReloadCircle"
        a1.ui.IgnoreGuiInset = true
        a1.frame = Instance.new("Frame")
        a1.frame.Name = "ReloadCircleFrame"
        a1.frame.Size = UDim2.new(0.05, 0, 0.05, 0)
        a1.frame.SizeConstraint = Enum.SizeConstraint.RelativeYY
        a1.frame.AnchorPoint = Vector2.new(0.5, 0.5)
        a1.frame.BackgroundTransparency = 1
        a1.frame.Position = UDim2.new(0, workspace.CurrentCamera.ViewportSize.X / 2, 0, workspace.CurrentCamera.ViewportSize.Y / 2)

        if a1.turretModel and a1.turretModel:GetAttribute("noturret") then
            a1.frame.Visible = false
        end

        a1.firstTimeSwitch = true
        a1.frame.SizeConstraint = Enum.SizeConstraint.RelativeYY
        a1.bgCircle = Instance.new("ImageLabel", a1.frame)
        a1.bgCircle.ZIndex = -1
        a1.bgCircle.Size = UDim2.new(1, 0, 1, 0)
        a1.bgCircle.BackgroundTransparency = 1
        a1.bgCircle.ImageTransparency = 0
        a1.bgCircle.Image = "rbxassetid://13896348981"
        a1.frameLeftHalf = Instance.new("Frame", a1.frame)
        a1.frameLeftHalf.Name = "Left"
        a1.frameLeftHalf.Size = UDim2.new(0.5, 0, 1, 0)
        a1.frameLeftHalf.BackgroundTransparency = 1
        a1.frameLeftHalf.ClipsDescendants = true
        a1.leftImg = Instance.new("ImageLabel", a1.frameLeftHalf)
        a1.leftImg.ImageTransparency = 0
        a1.leftImg.BackgroundTransparency = 1
        a1.leftImg.Size = UDim2.new(2, 0, 1, 0)
        a1.leftImg.Image = "rbxassetid://13896348981"
        a1.leftGrad = Instance.new("UIGradient", a1.leftImg)
        a1.leftGrad.Rotation = 180
        a1.leftGrad.Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0),
            NumberSequenceKeypoint.new(0.4999, 0),
            NumberSequenceKeypoint.new(0.5001, 1),
            (NumberSequenceKeypoint.new(1, 1)),
        })
        a1.frameRightHalf = Instance.new("Frame", a1.frame)
        a1.frameRightHalf.Name = "Right"
        a1.frameRightHalf.Size = UDim2.new(0.5, 0, 1, 0)
        a1.frameRightHalf.BackgroundTransparency = 1
        a1.frameRightHalf.Position = UDim2.new(0.5, 0, 0, 0)
        a1.frameRightHalf.ClipsDescendants = true
        a1.rightImg = Instance.new("ImageLabel", a1.frameRightHalf)
        a1.rightImg.ImageTransparency = 0
        a1.rightImg.AnchorPoint = Vector2.new(0.5, 0)
        a1.rightImg.BackgroundTransparency = 1
        a1.rightImg.Size = UDim2.new(2, 0, 1, 0)
        a1.rightImg.Image = "rbxassetid://13896348981"
        a1.rightGrad = Instance.new("UIGradient", a1.rightImg)
        a1.rightGrad.Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0),
            NumberSequenceKeypoint.new(0.4999, 0),
            NumberSequenceKeypoint.new(0.5001, 1),
            (NumberSequenceKeypoint.new(1, 1)),
        })
        a1.frame.Parent = a1.ui
        a1.frameHeat = a1.frame:Clone()
        a1.frameHeat.Position = UDim2.new(0.5, 0, 0.5, 0)
        a1.frameHeat.Size = UDim2.new(0.93, 0, 0.93, 0)
        a1.frameHeat.Name = "FrameHeat"

        a1.frameHeat.ImageLabel:Destroy()

        a1.frameHeat.Left.ImageLabel.ImageColor3 = Color3.fromRGB(255, 0, 0)
        a1.frameHeat.Right.ImageLabel.ImageColor3 = Color3.fromRGB(255, 0, 0)
        a1.frameHeat.Parent = a1.frame
        a1.frameSecondaryATGM = a1.frame:Clone()
        a1.frameSecondaryATGM.Position = UDim2.new(0.5, 0, 0.5, 0)
        a1.frameSecondaryATGM.Size = UDim2.new(1.07, 0, 1.07, 0)
        a1.frameSecondaryATGM.Name = "FrameSecondaryATGM"

        a1.frameSecondaryATGM.ImageLabel:Destroy()

        a1.frameSecondaryATGM.Left.ImageLabel.ImageColor3 = Color3.fromRGB(0, 128, 255)
        a1.frameSecondaryATGM.Right.ImageLabel.ImageColor3 = Color3.fromRGB(0, 128, 255)
        a1.frameSecondaryATGM.Parent = a1.frame
        a1.SATGMLeft = a1.frameSecondaryATGM.Left.ImageLabel.UIGradient
        a1.SATGMRight = a1.frameSecondaryATGM.Right.ImageLabel.UIGradient
        a1.uic = Instance.new("UICorner", a1.frame)
        a1.uic.CornerRadius = UDim.new(1, 0)
        a1.uis = Instance.new("UIStroke", a1.frame)
        a1.uis.Transparency = 0.8
        a1.uis.Color = Color3.fromRGB(0, 0, 0)
        a1.uis.Thickness = 1

        if a1.clip then
            a1.clipTextLabel = Instance.new("TextLabel")
            a1.clipTextLabel.Size = UDim2.new(1, 0, 0.2, 10)
            a1.clipTextLabel.AnchorPoint = Vector2.new(0.5, 0)
            a1.clipTextLabel.Position = UDim2.new(0.5, 0, 1, 0)
            a1.clipTextLabel.TextScaled = true
            a1.clipTextLabel.Font = Enum.Font.Gotham
            a1.clipTextLabel.BackgroundTransparency = 1
            a1.clipTextLabel.TextColor3 = Color3.new(200, 200, 200)
            a1.clipTextLabel.TextTransparency = 0.3
            a1.clipTextLabel.TextStrokeTransparency = 0.8
            a1.clipTextLabel.Parent = a1.frame
            a1.clipTextLabel.Text = (math.min(shared.ammobrought, a1.currentClip))
                .. "/" .. a1.clip
            _G.clip = a1.clip
        end

        a1.frameBox = game.Players.LocalPlayer.PlayerGui.SSG.FrameBox
        a1.Gui = Instance.new("ScreenGui", game.Players.LocalPlayer.PlayerGui)
        a1.Gui.IgnoreGuiInset = true
        a1.Gui.Name = "hi"
        a1.frameCont = Instance.new("Frame", a1.Gui)
        a1.frameCont.Name = "FrameCont"
        a1.frameCont.BorderSizePixel = 0
        a1.frameCont.AnchorPoint = Vector2.new(0.5, 0.5)
        a1.frameCont.Position = UDim2.new(0, 0, 0, 0)
        a1.frameCont.Size = UDim2.new(1, 0, 1, 0)
        a1.frameCont.BackgroundTransparency = 1
        a1.ammotextlbl = Instance.new("TextLabel", shared.ui3)
        a1.ammotextlbl.Name = "ammoTextLbl"
        a1.ammotextlbl.AnchorPoint = Vector2.new(0.5, 0.5)
        a1.ammotextlbl.Size = UDim2.new(1, 0, 0.05, 0)
        a1.ammotextlbl.AutomaticSize = Enum.AutomaticSize.X
        a1.ammotextlbl.SizeConstraint = Enum.SizeConstraint.RelativeYY
        a1.ammotextlbl.Position = UDim2.new(0.5, 0, 0.78, 0)
        a1.ammotextlbl.BackgroundTransparency = 1
        a1.ammotextlbl.Font = Enum.Font.Gotham
        a1.ammotextlbl.TextStrokeTransparency = 0.8
        a1.ammotextlbl.BorderSizePixel = 0
        a1.ammotextlbl.TextColor3 = Color3.fromRGB(200, 200, 200)
        a1.ammotextlbl.Text = "Ammo: " .. shared.currentammo .. "/" .. shared.ammobrought
        a1.ammotextlbl.TextScaled = true
        a1.ammotextlbl.TextXAlignment = Enum.TextXAlignment.Center
        a1.frame2 = Instance.new("Frame", a1.ammotextlbl)
        a1.frame2.BorderSizePixel = 0
        a1.frame2.BackgroundColor3 = game.ReplicatedStorage:WaitForChild("THEME").Value
        a1.frame2.BackgroundTransparency = 0.5
        a1.frame2.Size = UDim2.new(0, 0, 1, 0)
    end,
}