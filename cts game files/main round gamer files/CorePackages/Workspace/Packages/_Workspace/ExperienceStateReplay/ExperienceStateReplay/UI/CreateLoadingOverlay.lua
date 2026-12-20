-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExperienceStateReplay.ExperienceStateReplay.UI.CreateLoadingOverlay
-- Decompile time: 1.17 ms

return {
    createLoadingOverlay = function(a1) -- Line: 4
        a1.LoadingOverlay = Instance.new("Frame")
        a1.LoadingOverlay.Name = "LoadingOverlay"
        a1.LoadingOverlay.BackgroundColor3 = a1.defaultBackgroundColor3
        a1.LoadingOverlay.BackgroundTransparency = a1.defaultBackgroundTransparency
        a1.LoadingOverlay.AnchorPoint = Vector2.new(0.5, 0.5)
        a1.LoadingOverlay.Position = UDim2.new(0.5, 0, 0.5, 0)
        a1.LoadingOverlay.BorderSizePixel = 0
        a1.LoadingOverlay.Size = UDim2.new(0.5, 0, 0.5, 0)
        a1.LoadingOverlay.Visible = false
        a1.LoadingOverlay.Parent = a1.screenGui
        a1.LoadingLabel = Instance.new("TextLabel")
        a1.LoadingLabel.Name = "LoadingLabel"
        a1.LoadingLabel.Font = Enum.Font.SourceSans
        a1.LoadingLabel.TextXAlignment = Enum.TextXAlignment.Center
        a1.LoadingLabel.TextYAlignment = Enum.TextYAlignment.Center
        a1.LoadingLabel.AnchorPoint = Vector2.new(0.5, 0.5)
        a1.LoadingLabel.Position = UDim2.new(0.5, 0, 0.5, 0)
        a1.LoadingLabel.Size = UDim2.new(1, 0, 1, 0)
        a1.LoadingLabel.SizeConstraint = Enum.SizeConstraint.RelativeXY
        a1.LoadingLabel.BackgroundTransparency = 1
        a1.LoadingLabel.Text = "Loading"
        a1.LoadingLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
        a1.LoadingLabel.TextScaled = true
        a1.LoadingLabel.Parent = a1.LoadingOverlay
    end,
}