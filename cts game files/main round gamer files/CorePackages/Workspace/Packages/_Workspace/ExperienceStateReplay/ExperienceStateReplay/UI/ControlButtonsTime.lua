-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExperienceStateReplay.ExperienceStateReplay.UI.ControlButtonsTime
-- Decompile time: 4.70 ms

local ExperienceStateRecordingService = game:GetService("ExperienceStateRecordingService")
local UserInputService = game:GetService("UserInputService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Parent = script.Parent
local ButtonAssets = require(Parent.ButtonAssets)
local CreateButtonsTime = require(Parent.CreateButtonsTime)

return {
    setupControl = function(a1)
        -- Line: 12
        -- upvalues: ButtonAssets (val), ExperienceStateRecordingService (val), CreateButtonsTime (val)
        -- upvalues: ReplicatedStorage (val), UserInputService (val)
        a1.connections = {}

        function a1.SetPlaying()
            -- Line: 15
            -- upvalues: a1 (val), ButtonAssets (upval), ExperienceStateRecordingService (upval)
            a1.state.Playing = true
            a1.PlayButton.Image = ButtonAssets.PauseButton

            ExperienceStateRecordingService:SetPlaybackMode(Enum.ExperienceStateRecordingPlaybackMode.Playing)
        end

        function a1.SetPaused()
            -- Line: 22
            -- upvalues: a1 (val), ButtonAssets (upval), ExperienceStateRecordingService (upval)
            a1.state.Playing = false
            a1.PlayButton.Image = ButtonAssets.PlayButton

            ExperienceStateRecordingService:SetPlaybackMode(Enum.ExperienceStateRecordingPlaybackMode.Stopped)
        end

        function a1.ControlButtons(a1_2)
            -- Line: 29
            -- upvalues: a1 (val), CreateButtonsTime (upval), ReplicatedStorage (upval)
            -- upvalues: ExperienceStateRecordingService (upval)
            -- types: a1_2: userdata
            a1.StopButton.ImageColor3 = CreateButtonsTime.regularColor
            a1.StopButton:SetAttribute("useHoverColor", true)

            a1.ReverseButton.ImageColor3 = CreateButtonsTime.regularColor
            a1.ReverseButton:SetAttribute("useHoverColor", true)

            a1.state.Reversing = false

            if a1_2 ~= a1.PlayButton then
                a1.PlayButton.ImageColor3 = CreateButtonsTime.regularColor
            end

            if a1_2 == a1.PlayButton then
                if a1.state.Playing then
                    a1.SetPaused()
                    return
                end

                a1.SetPlaying()

                return
            end

            if a1_2 == a1.StopButton then
                a1.StopButton:SetAttribute("useHoverColor", false)

                a1.StopButton.ImageColor3 = CreateButtonsTime.clickColor
                a1.LoadingOverlay.Visible = true
                a1.LoadingLabel.Text = "Returning To Replay Browser"
                a1.state.Loading = true

                ReplicatedStorage:WaitForChild("TeleportRequest"):FireServer()

                return
            end

            if a1_2 == a1.ReverseButton then
                a1.state.Reversing = true
                a1.SetPaused()
                a1.ReverseButton:SetAttribute("useHoverColor", false)

                a1.ReverseButton.ImageColor3 = CreateButtonsTime.clickColor
                ExperienceStateRecordingService:SetPlaybackMode(Enum.ExperienceStateRecordingPlaybackMode.Rewinding)
            end
        end

        a1.connections.PlayListener = a1.PlayButton.MouseButton1Click:Connect(function()
            -- Line: 64
            -- upvalues: a1 (val)
            a1.ControlButtons(a1.PlayButton)
        end)
        a1.connections.StopListener = a1.StopButton.MouseButton1Click:Connect(function()
            -- Line: 69
            -- upvalues: a1 (val)
            a1.ControlButtons(a1.StopButton)
        end)
        a1.connections.ReverseListener = a1.ReverseButton.MouseButton1Click:Connect(function()
            -- Line: 74
            -- upvalues: a1 (val)
            a1.ControlButtons(a1.ReverseButton)
        end)

        UserInputService.InputBegan:Connect(function(a1_2, a2) -- Line: 79; upvalues: a1 (val)
            if a1_2.KeyCode == Enum.KeyCode.Space then
                a1.ControlButtons(a1.PlayButton)
                return
            end

            if a1_2.KeyCode == Enum.KeyCode.R then
                a1.ControlButtons(a1.ReverseButton)
                return
            end

            if a1_2.KeyCode == Enum.KeyCode.X then
                a1.ControlButtons(a1.StopButton)
            end
        end)
    end,
}