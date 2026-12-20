-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExperienceStateReplay.ExperienceStateReplay.UI.CreateControlBar
-- Decompile time: 8.32 ms

return {
    createControlBar = function(a1) -- Line: 4
        a1.ControlBarContainer = Instance.new("Frame")
        a1.ControlBarContainer.Name = "ControlBarContainer"
        a1.ControlBarContainer.BackgroundTransparency = 1
        a1.ControlBarContainer.BorderSizePixel = 0
        a1.ControlBarContainer.AnchorPoint = Vector2.new(0, 1)
        a1.ControlBarContainerVisiblePosition = UDim2.new(0, 0, 1, 0)
        a1.ControlBarContainerNonVisiblePosition = UDim2.new(0, 0, 1.2, 0)
        a1.ControlBarContainer.Position = a1.ControlBarContainerVisiblePosition
        a1.maxControlBarHeight = 45
        a1.ControlBarContainer.Size = UDim2.new(1, 0, 0, a1.maxControlBarHeight)
        a1.ControlBarContainer.Parent = a1.screenGui
        local UIAspectRatioConstraint = Instance.new("UIAspectRatioConstraint")
        UIAspectRatioConstraint.AspectRatio = 30
        UIAspectRatioConstraint.AspectType = Enum.AspectType.ScaleWithParentSize
        UIAspectRatioConstraint.DominantAxis = Enum.DominantAxis.Width
        UIAspectRatioConstraint.Parent = a1.ControlBarContainer
        a1.defaultBackgroundColor3 = Color3.fromRGB(20, 20, 20)
        a1.defaultBackgroundTransparency = 0.15
        a1.defaultButtonsTimeControlBarXSize = 0.275
        a1.defaultHelpBarXSize = 0.025
        a1.defaultScrubberControlBarXSize = 1 - a1.defaultButtonsTimeControlBarXSize
            - a1.defaultHelpBarXSize
        a1.ButtonsTimeControlBar = Instance.new("Frame")
        a1.ButtonsTimeControlBar.Name = "ButtonsTimeControlBar"
        a1.ButtonsTimeControlBar.BackgroundColor3 = a1.defaultBackgroundColor3
        a1.ButtonsTimeControlBar.BackgroundTransparency = a1.defaultBackgroundTransparency
        a1.ButtonsTimeControlBar.BorderSizePixel = 0
        a1.ButtonsTimeControlBar.SizeConstraint = Enum.SizeConstraint.RelativeXY
        a1.ButtonsTimeControlBar.Size = UDim2.new(a1.defaultButtonsTimeControlBarXSize, 0, 1, 0)
        a1.ButtonsTimeControlBar.Parent = a1.ControlBarContainer
        local UIPadding = Instance.new("UIPadding")
        UIPadding.PaddingLeft = UDim.new(0.02, 0)
        UIPadding.Parent = a1.ButtonsTimeControlBar
        a1.ScrubberControlBar = Instance.new("Frame")
        a1.ScrubberControlBar.Name = "ScrubberControlBar"
        a1.ScrubberControlBar.BackgroundColor3 = Color3.fromRGB(53, 53, 53)
        a1.ScrubberControlBar.BackgroundTransparency = 0.5
        a1.ScrubberControlBar.BorderSizePixel = 0
        a1.ScrubberControlBar.SizeConstraint = Enum.SizeConstraint.RelativeXY
        a1.ScrubberControlBar.Size = UDim2.new(a1.defaultScrubberControlBarXSize, 0, 1, 0)
        a1.ScrubberControlBar.Parent = a1.ControlBarContainer
        local UIFlexItem = Instance.new("UIFlexItem")
        UIFlexItem.FlexMode = Enum.UIFlexMode.Fill
        UIFlexItem.Parent = a1.ScrubberControlBar
        a1.HelpBar = Instance.new("Frame")
        a1.HelpBar.Name = "HelpBar"
        a1.HelpBar.BackgroundColor3 = a1.defaultBackgroundColor3
        a1.HelpBar.BackgroundTransparency = a1.defaultBackgroundTransparency
        a1.HelpBar.BorderSizePixel = 0
        a1.HelpBar.SizeConstraint = Enum.SizeConstraint.RelativeXY
        a1.HelpBar.Size = UDim2.new(a1.defaultHelpBarXSize, 0, 1, 0)
        a1.HelpBar.Parent = a1.ControlBarContainer
        a1.maxViewportScalingWidth = a1.maxControlBarHeight * UIAspectRatioConstraint.AspectRatio

        local function setupControlBarScaling()
            -- Line: 73
            -- upvalues: a1 (val), UIAspectRatioConstraint (val), UIPadding (val)
            a1.firstThresholdCheck = true
            a1.lastCheckAboveThreshold = false
            local CurrentCamera = workspace.CurrentCamera

            if not CurrentCamera then
                warn("No current camera found in workspace")
                return
            end

            ;(CurrentCamera:GetPropertyChangedSignal("ViewportSize")):Connect(function()
                -- Line: 81
                -- upvalues: CurrentCamera (val), a1 (upval), UIAspectRatioConstraint (upval), UIPadding (upval)
                local X = CurrentCamera.ViewportSize.X

                if not (a1.maxViewportScalingWidth < X) then
                    if not a1.firstBoundaryCheck and not a1.lastCheckAboveThreshold then
                        return
                    end

                    a1.lastCheckAboveThreshold = false
                    UIAspectRatioConstraint.Parent = a1.ControlBarContainer
                    UIPadding.PaddingLeft = UDim.new(0.02, 0)
                    a1.ButtonsTimeControlBar.Size = UDim2.new(a1.defaultButtonsTimeControlBarXSize, 0, 1, 0)
                    a1.HelpBar.Size = UDim2.new(a1.defaultHelpBarXSize, 0, 1, 0)
                    a1.firstBoundaryCheck = false

                    return
                end

                if not a1.firstBoundaryCheck and a1.lastCheckAboveThreshold then
                    return
                end

                a1.lastCheckAboveThreshold = true
                UIAspectRatioConstraint.Parent = nil
                local v1 = a1.ButtonsTimeControlBar.AbsoluteSize.X
                    * UIPadding.PaddingLeft.Scale
                    + UIPadding.PaddingLeft.Offset
                UIPadding.PaddingLeft = UDim.new(0, v1)
                a1.ButtonsTimeControlBar.Size = UDim2.new(0, a1.ButtonsTimeControlBar.AbsoluteSize.X, 1, 0)
                a1.HelpBar.Size = UDim2.new(0, a1.HelpBar.AbsoluteSize.X, 1, 0)
                a1.firstBoundaryCheck = false
            end)
        end

        setupControlBarScaling()
        ;(workspace:GetPropertyChangedSignal("CurrentCamera")):Connect(setupControlBarScaling)

        function a1.createUIListLayout(a1, a2) -- Line: 124; types: a1: userdata, a2: number
            local UIListLayout = Instance.new("UIListLayout")
            UIListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Left
            UIListLayout.VerticalAlignment = Enum.VerticalAlignment.Center
            UIListLayout.FillDirection = Enum.FillDirection.Horizontal
            UIListLayout.Padding = UDim.new(0, a2)
            UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
            UIListLayout.Parent = a1

            return UIListLayout
        end

        a1.createUIListLayout(a1.ControlBarContainer, 0)
        a1.createUIListLayout(a1.ButtonsTimeControlBar, 7.5)
    end,
}