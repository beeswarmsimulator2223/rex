-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExperienceStateReplay.ExperienceStateReplay.UI.CreateScrubber
-- Decompile time: 5.69 ms

local SecondsToTimeStr = require(script.Parent.SecondsToTimeStr)
return {
    createScrubber = function(a1) -- Line: 7; upvalues: SecondsToTimeStr (val)
        a1.ScrubberLoadProgress = Instance.new("Frame")
        a1.ScrubberLoadProgress.Name = "ScrubberLoadProgress"
        a1.ScrubberLoadProgress.BackgroundColor3 = Color3.fromRGB(150, 150, 150)
        a1.ScrubberLoadProgress.BackgroundTransparency = 0.5
        a1.ScrubberLoadProgress.BorderSizePixel = 0
        a1.ScrubberLoadProgress.AnchorPoint = Vector2.new(0, 0)
        a1.ScrubberLoadProgress.Position = UDim2.new(0, 0, 0, 0)
        a1.ScrubberLoadProgress.SizeConstraint = Enum.SizeConstraint.RelativeXY
        a1.ScrubberLoadProgress.Size = UDim2.new(0, 0, 1, 0)
        a1.ScrubberLoadProgress.Parent = a1.ScrubberControlBar
        a1.ScrubberPlayProgress = Instance.new("Frame")
        a1.ScrubberPlayProgress.Name = "ScrubberPlayProgress"
        a1.ScrubberPlayProgress.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        a1.ScrubberPlayProgress.BorderSizePixel = 0
        a1.ScrubberPlayProgress.AnchorPoint = Vector2.new(0, 0)
        a1.ScrubberPlayProgress.Position = UDim2.new(0, 0, 0, 0)
        a1.ScrubberPlayProgress.SizeConstraint = Enum.SizeConstraint.RelativeXY
        a1.ScrubberPlayProgress.Size = UDim2.new(0, 0, 1, 0)
        a1.ScrubberPlayProgress.Parent = a1.ScrubberLoadProgress
        a1.ScrubberButton = Instance.new("TextButton")
        a1.ScrubberButton.Name = "ScrubberButton"
        a1.ScrubberButton.Text = ""
        a1.ScrubberButton.BackgroundTransparency = 1
        a1.ScrubberButton.BorderSizePixel = 0
        a1.ScrubberButton.AnchorPoint = Vector2.new(0, 0)
        a1.ScrubberButton.Position = UDim2.new(0, 0, 0, 0)
        a1.ScrubberButton.SizeConstraint = Enum.SizeConstraint.RelativeXY
        a1.ScrubberButton.Size = UDim2.new(1, 0, 1, 0)
        a1.ScrubberButton.Parent = a1.ScrubberControlBar
        a1.ScrubberTimeLabel = Instance.new("TextLabel")
        a1.ScrubberTimeLabel.Name = "ScrubberTimeLabel"
        a1.ScrubberTimeLabel.Font = Enum.Font.SourceSans
        a1.ScrubberTimeLabel.TextXAlignment = Enum.TextXAlignment.Center
        a1.ScrubberTimeLabel.TextYAlignment = Enum.TextYAlignment.Center
        a1.ScrubberTimeLabel.Size = UDim2.new(0.15, 0, 1.3, 0)
        a1.ScrubberTimeLabel.SizeConstraint = Enum.SizeConstraint.RelativeXY
        a1.ScrubberTimeLabel.AnchorPoint = Vector2.new(0.5, 1)
        a1.ScrubberTimeLabel.Position = UDim2.new(0, 0, 0, 0)
        a1.ScrubberTimeLabel.BorderSizePixel = 0
        a1.ScrubberTimeLabel.BackgroundColor3 = a1.defaultBackgroundColor3
        a1.ScrubberTimeLabel.BackgroundTransparency = a1.defaultBackgroundTransparency
        a1.ScrubberTimeLabel.Text = SecondsToTimeStr.convertSecondsToTimeStr(0)
        a1.ScrubberTimeLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
        a1.ScrubberTimeLabel.TextScaled = true
        a1.ScrubberTimeLabel.Parent = a1.ScrubberControlBar
        a1.ScrubberTimeLabel.Visible = false
        local UIPadding = Instance.new("UIPadding")
        UIPadding.PaddingBottom = UDim.new(0.05, 0)
        UIPadding.Parent = a1.ScrubberTimeLabel
        local ScrubberControlBar = a1.ScrubberControlBar

        if not ScrubberControlBar then
            warn("No ScrubberControlBar found")
            return
        end

        local function u176(a1_2)
            -- Line: 69
            -- upvalues: a1 (val), ScrubberControlBar (val), SecondsToTimeStr (upval)
            -- types: a1_2: number
            local ScrubberTimeLabel = a1.ScrubberTimeLabel

            if not ScrubberTimeLabel then
                warn("No ScrubberTimeLabel found")
                return
            end

            ScrubberTimeLabel.Position = UDim2.new(0, a1_2 - ScrubberControlBar.AbsolutePosition.X, 0, 0)
            local X = ScrubberControlBar.AbsolutePosition.X
            local v1 = X + ScrubberControlBar.AbsoluteSize.X
            local v2 = (a1_2 - X) / (v1 - X)
            local v3 = v2 * a1.overallLengthSeconds
            a1.ScrubberTimeLabel.Text = SecondsToTimeStr.convertSecondsToTimeStr(v3)

            if v2 > 0.75 then
                a1.ScrubberTimeLabel.AnchorPoint = Vector2.new(1, 1)
                return
            end

            a1.ScrubberTimeLabel.AnchorPoint = Vector2.new(0.5, 1)
        end

        ScrubberControlBar.MouseEnter:Connect(function(a1_2)
            -- Line: 90
            -- upvalues: a1 (val), u176 (val)
            -- types: a1_2: number
            a1.ScrubberTimeLabel.Visible = true
            u176(a1_2)
        end)

        ScrubberControlBar.MouseMoved:Connect(function(a1) -- Line: 94; upvalues: u176 (val); types: a1: number
            u176(a1)
        end)

        ScrubberControlBar.MouseLeave:Connect(function() -- Line: 97; upvalues: a1 (val)
            a1.ScrubberTimeLabel.Visible = false
        end)
    end,
}