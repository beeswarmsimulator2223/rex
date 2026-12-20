-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExperienceStateReplay.ExperienceStateReplay.UI.CreateSpectatorCamera
-- Decompile time: 27.46 ms

local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")

game:DefineFastString("ExperienceStateReplayCameraMode", "RECORDED_POV_VIEWMODEL")

local Parent = script.Parent
local CreateTemporaryOverlay = require(Parent.CreateTemporaryOverlay)
local FFlagDmctVideoCapturePlaybackClientEnabled = require(Parent.Parent.Flags.FFlagDmctVideoCapturePlaybackClientEnabled)
local FFlagExperienceStateReplayRecordedViewportEvent = require(Parent.Parent.Flags.FFlagExperienceStateReplayRecordedViewportEvent)
local u36 = nil
local u37 = nil
local u38 = 0
local u39 = {}
local u40 = 1
local u41 = nil
local u42 = 50
local u43 = Vector3.new(0, 0, 0)
local u44 = nil
local v1 = {}
local u46 = {}
local u47 = {}

function v1.createSpectatorCamera(a1)
    -- Line: 51
    -- upvalues: u46 (val), RunService (val), u47 (val), u42 (ref), u39 (ref), u40 (ref), UserInputService (val)
    -- upvalues: u37 (ref), u43 (ref), u44 (ref), Workspace (val), FFlagDmctVideoCapturePlaybackClientEnabled (val)
    -- upvalues: Parent (val), u36 (ref), CreateTemporaryOverlay (val), u41 (ref), u38 (ref)
    -- upvalues: FFlagExperienceStateReplayRecordedViewportEvent (val)
    local setCameraMode
    local u1 = {}

    local function unbindRenderStep(a1) -- Line: 53; upvalues: u46 (upval), RunService (upval), u47 (upval), u1 (val)
        local v1 = u46[a1]
        RunService:UnbindFromRenderStep(a1)

        u46[a1] = nil
        local v2 = u47[v1]

        if v1 ~= nil and v1 ~= u1 and v2 ~= nil then
            v2()
        end
    end

    local function bindRenderStep(a1, a2, a3) -- Line: 62; upvalues: RunService (upval), u46 (upval), u1 (val)
        RunService:BindToRenderStep(a1, a2, a3)

        u46[a1] = u1
    end

    local function unbindOwnedRenderStep(a1)
        -- Line: 66
        -- upvalues: u46 (upval), u1 (val), RunService (upval), u47 (upval)
        local v1 = u46[a1]

        if v1 == u1 then
            v1 = u46[a1]
            RunService:UnbindFromRenderStep(a1)

            u46[a1] = nil
            local v2 = u47[v1]

            if v1 ~= nil and v1 ~= u1 and v2 ~= nil then
                v2()
            end
        end
    end

    local Frame = Instance.new("Frame")
    Frame.Name = "InputFrame"
    Frame.Size = UDim2.new(0.4, 0, 0.15, 0)
    Frame.AnchorPoint = Vector2.new(0.5, 0.5)
    Frame.Position = UDim2.new(0.5, 0, 0.5, 0)
    Frame.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
    Frame.BackgroundTransparency = 0.4
    Frame.BorderSizePixel = 0
    Frame.Visible = false
    Frame.Parent = a1.screenGui
    local UIListLayout = Instance.new("UIListLayout")
    UIListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
    UIListLayout.VerticalAlignment = Enum.VerticalAlignment.Center
    UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
    UIListLayout.Padding = UDim.new(0, 5)
    UIListLayout.Parent = Frame
    local TextLabel = Instance.new("TextLabel")
    TextLabel.Name = "SpeedLabel"
    TextLabel.Size = UDim2.new(0.9, 0, 0.3, 0)
    TextLabel.BackgroundTransparency = 1
    TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    TextLabel.Font = Enum.Font.SourceSans
    TextLabel.TextScaled = true
    TextLabel.Text = "Free Cam Speed (Current: " .. (math.floor(u42)) .. ") Between 10 And 20000"
    TextLabel.Parent = Frame
    local TextBox = Instance.new("TextBox")
    TextBox.Name = "SpeedTextBox"
    TextBox.Size = UDim2.new(0.9, 0, 0.25, 0)
    TextBox.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
    TextBox.BackgroundTransparency = 0
    TextBox.Text = tostring((math.floor(u42)))
    TextBox.TextColor3 = Color3.fromRGB(255, 255, 255)
    TextBox.TextScaled = true
    TextBox.Font = Enum.Font.SourceSans
    TextBox.ClearTextOnFocus = true
    TextBox.TextXAlignment = Enum.TextXAlignment.Center
    TextBox.Parent = Frame
    local TextButton = Instance.new("TextButton")
    TextButton.Name = "ApplyButton"
    TextButton.Size = UDim2.new(0.9, 0, 0.25, 0)
    TextButton.BackgroundColor3 = Color3.fromRGB(70, 130, 180)
    TextButton.TextColor3 = Color3.fromRGB(255, 255, 255)
    TextButton.Text = "Apply Speed"
    TextButton.Font = Enum.Font.SourceSansBold
    TextButton.TextScaled = true
    TextButton.Parent = Frame

    TextButton.MouseButton1Click:Connect(function()
        -- Line: 135
        -- upvalues: TextBox (val), u42 (upval), TextLabel (val)
        local success, err = pcall(tonumber, TextBox.Text)

        if success and type(err) == "number" and err >= 10 and err <= 20000 then
            TextLabel.Text = "Free Cam Speed (Current: " .. (math.floor(err)) .. ") Between 10 And 20000"
            return
        end

        warn("Invalid speed input: " .. TextBox.Text .. ". Please enter a number between 10 and 20000.")

        TextBox.Text = tostring((math.floor(u42)))
    end)

    local u126 = false

    local function updateHumanoidList() -- Line: 155; upvalues: u39 (upval)
        u39 = {}

        for i, v in ipairs(workspace:GetDescendants()) do
            if v:IsA("Humanoid") then
                table.insert(u39, v)
            end
        end
    end

    local function getCurrentHumanoid() -- Line: 167; upvalues: updateHumanoidList (val), u39 (upval), u40 (upval)
        updateHumanoidList()

        if #u39 == 0 then
            return nil
        end

        return u39[u40]
    end

    local function getNextHumanoid() -- Line: 176; upvalues: updateHumanoidList (val), u39 (upval), u40 (upval)
        updateHumanoidList()

        if #u39 == 0 then
            return nil
        end

        u40 = u40 % #u39 + 1

        return u39[u40]
    end

    local function getHumanoidWithName(a1) -- Line: 188; upvalues: updateHumanoidList (val), u39 (upval)
        updateHumanoidList()

        if #u39 == 0 then
            return nil
        end

        for i, v in ipairs(u39) do
            if v.DisplayName == a1 then
                return v
            end
        end

        return nil
    end

    local function StepFreecam(a1)
        -- Line: 206
        -- upvalues: u42 (upval), UserInputService (upval), u37 (upval), u43 (upval), u44 (upval), Workspace (upval)
        local v1 = u42

        if UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) then
            v1 = u42 * 3
        end

        local Unit = Vector3.new(0, 0, 0)

        if UserInputService:IsKeyDown(Enum.KeyCode.W) then
            Unit = Unit + u37.LookVector
        end

        if UserInputService:IsKeyDown(Enum.KeyCode.S) then
            Unit = Unit - u37.LookVector
        end

        if UserInputService:IsKeyDown(Enum.KeyCode.D) then
            Unit = Unit + u37.RightVector
        end

        if UserInputService:IsKeyDown(Enum.KeyCode.A) then
            Unit = Unit - u37.RightVector
        end

        if UserInputService:IsKeyDown(Enum.KeyCode.E) then
            Unit = Unit + Vector3.new(0, 1, 0)
        end

        if UserInputService:IsKeyDown(Enum.KeyCode.Q) then
            Unit = Unit - Vector3.new(0, 1, 0)
        end

        if 0 < Unit.Magnitude then
            Unit = Unit.Unit
        end

        local v2 = Unit * v1
        local v3 = 1 - math.exp(-10 * a1)
        u43 = u43:Lerp(v2, v3)

        if v2.Magnitude == 0 and u43.Magnitude < 0.1 then
            u43 = Vector3.new(0, 0, 0)
        end

        u37 = u37 + u43 * a1

        if not UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton2) then
            UserInputService.MouseBehavior = Enum.MouseBehavior.Default
        else
            UserInputService.MouseBehavior = Enum.MouseBehavior.LockCenter
            local MouseDelta = UserInputService:GetMouseDelta()
            local v4 = false

            if u44 == nil then
                v4 = true

                if not (700 < MouseDelta.X) then
                    v4 = 300 < MouseDelta.Y
                end
            end

            local v5 = false

            if u44 ~= nil then
                v5 = true

                if not (300 < (math.abs(MouseDelta.X - u44.X))) then
                    v5 = 150 < (math.abs(MouseDelta.Y - u44.Y))
                end
            end

            u44 = MouseDelta

            if not v4 and not v5 then
                local v6 = CFrame.Angles(0, math.rad(-MouseDelta.X * 0.4), 0)
                local v7 = CFrame.Angles(math.rad(-MouseDelta.Y * 0.4), 0, 0)
                local Position = u37.Position
                local v8 = v6 * u37.Rotation * v7
                u37 = CFrame.new(Position) * v8
            end
        end

        Workspace.CurrentCamera.CFrame = u37
    end

    local u140 = nil

    if FFlagDmctVideoCapturePlaybackClientEnabled then
        u140 = require(Parent.RecordedPlaybackCamera).create()
        u47[u1] = u140.clear
    end

    function setCameraMode(a1_2)
        -- Line: 306
        -- upvalues: FFlagDmctVideoCapturePlaybackClientEnabled (upval), u46 (upval), RunService (upval), u47 (upval)
        -- upvalues: u1 (val), u140 (ref), UserInputService (upval), Frame (val), u36 (upval), Workspace (upval)
        -- upvalues: updateHumanoidList (val), u39 (upval), setCameraMode (val), CreateTemporaryOverlay (upval)
        -- upvalues: a1 (val), u37 (upval), StepFreecam (val), u126 (ref), TextBox (val), u42 (upval), TextLabel (val)
        -- upvalues: u41 (upval), u40 (upval), u38 (upval)
        local v1, v2, v3

        if not FFlagDmctVideoCapturePlaybackClientEnabled then
            RunService:UnbindFromRenderStep("Freecam")
        else
            local Freecam = u46.Freecam
            RunService:UnbindFromRenderStep("Freecam")

            u46.Freecam = nil
            v2 = u47[Freecam]

            if Freecam ~= nil and Freecam ~= u1 and v2 ~= nil then
                v2()
            end

            local ReplayCam = u46.ReplayCam
            RunService:UnbindFromRenderStep("ReplayCam")

            u46.ReplayCam = nil
            v2 = u47[ReplayCam]

            if ReplayCam ~= nil and ReplayCam ~= u1 and v2 ~= nil then
                v2()
            end

            u140.clear()
        end

        UserInputService.MouseBehavior = Enum.MouseBehavior.Default
        Frame.Visible = false

        if u36 == nil then
            if Workspace.CurrentCamera.CameraSubject == nil then
                a1_2 = math.max(1, a1_2)
            else
                u36 = Workspace.CurrentCamera.CameraSubject.DisplayName
            end
        end

        if a1_2 ~= 0 then
            if a1_2 == 1 then
                Workspace.CurrentCamera.CameraType = Enum.CameraType.Scriptable
                Workspace.CurrentCamera.CameraSubject = nil
                u37 = Workspace.CurrentCamera.CFrame

                if not FFlagDmctVideoCapturePlaybackClientEnabled then
                    RunService:BindToRenderStep("Freecam", Enum.RenderPriority.Camera.Value, StepFreecam)
                else
                    local Value = Enum.RenderPriority.Camera.Value
                    RunService:BindToRenderStep("Freecam", Value, StepFreecam)

                    u46.Freecam = u1
                end

                Frame.Visible = u126
                TextBox.Text = tostring((math.floor(u42)))
                TextLabel.Text = "Free Cam Speed (Current: "
                    .. (math.floor(u42)) .. ") Between 10 And 20000"

                CreateTemporaryOverlay.showOverlay("Free Camera", 2, a1.screenGui)

                return
            end

            if a1_2 == 2 then
                updateHumanoidList()

                u41 = if #u39 ~= 0 then u39[u40] else nil

                if u41 then
                    Workspace.CurrentCamera.CameraType = Enum.CameraType.Follow
                    Workspace.CurrentCamera.CameraSubject = u41

                    CreateTemporaryOverlay.showOverlay("Follow " .. u41.DisplayName, 2, a1.screenGui)

                    return
                end

                u38 = 0
                setCameraMode(0)
            end

            return
        end

        Workspace.CurrentCamera.CameraType = Enum.CameraType.Custom
        v2 = u36

        updateHumanoidList()

        if #u39 ~= 0 then
            for i, v in ipairs(u39) do
                if v.DisplayName == v2 then
                    v1 = v

                    if v1 ~= nil then
                        Workspace.CurrentCamera.CameraSubject = v1
                        CreateTemporaryOverlay.showOverlay("Default Camera", 2, a1.screenGui)

                        return
                    end

                    v3 = u36
                    warn("Default humanoid not found: " .. tostring(v3))
                    setCameraMode(1)

                    return
                end
            end
        end

        v1 = nil

        if v1 ~= nil then
            Workspace.CurrentCamera.CameraSubject = v1
            CreateTemporaryOverlay.showOverlay("Default Camera", 2, a1.screenGui)

            return
        end

        v3 = u36
        warn("Default humanoid not found: " .. tostring(v3))
        setCameraMode(1)
    end

    local function cycleCameraMode() -- Line: 388; upvalues: u38 (upval), setCameraMode (val)
        u38 = (u38 + 1) % 3
        setCameraMode(u38)
    end

    local function onInputBegan(a1, a2)
        -- Line: 394
        -- upvalues: u38 (upval), setCameraMode (val), updateHumanoidList (val), u39 (upval), u40 (upval), u126 (ref)
        -- upvalues: Frame (val), TextBox (val)
        if a2 then
            return
        end

        if a1.KeyCode == Enum.KeyCode.C then
            u38 = (u38 + 1) % 3
            setCameraMode(u38)
        end

        if a1.KeyCode == Enum.KeyCode.N and u38 == 2 then
            updateHumanoidList()

            if #u39 ~= 0 then
                u40 = u40 % #u39 + 1
                local v1 = u39[u40]
            end

            setCameraMode(2)
        end

        if a1.KeyCode == Enum.KeyCode.V and u38 == 1 then
            u126 = not u126
            Frame.Visible = u126

            if u126 then
                TextBox:CaptureFocus()
                return
            end

            TextBox:ReleaseFocus()
        end
    end

    updateHumanoidList()

    if not FFlagDmctVideoCapturePlaybackClientEnabled then
        UserInputService.InputBegan:Connect(onInputBegan)
    else
        local u163 = UserInputService.InputBegan:Connect(onInputBegan)

        function a1.activateFollowRecordedCamera(a1)
            -- Line: 432
            -- upvalues: u46 (upval), RunService (upval), u47 (upval), u1 (val), UserInputService (upval), Frame (val)
            -- upvalues: u140 (ref), bindRenderStep (val)
            -- types: a1: boolean?
            local Freecam = u46.Freecam
            RunService:UnbindFromRenderStep("Freecam")

            u46.Freecam = nil
            local v1 = u47[Freecam]

            if Freecam ~= nil and Freecam ~= u1 and v1 ~= nil then
                v1()
            end

            local ReplayCam = u46.ReplayCam
            RunService:UnbindFromRenderStep("ReplayCam")

            u46.ReplayCam = nil
            v1 = u47[ReplayCam]

            if ReplayCam ~= nil and ReplayCam ~= u1 and v1 ~= nil then
                v1()
            end

            UserInputService.MouseBehavior = Enum.MouseBehavior.Default
            Frame.Visible = false

            u140.activate(game:GetFastString("ExperienceStateReplayCameraMode"), bindRenderStep, a1)
        end

        a1.hasSyncedRecordedCamera = u140.hasSyncedRecordedCamera
        a1.noteSourceClockFrameApplied = u140.noteAppliedProjection

        if FFlagExperienceStateReplayRecordedViewportEvent then
            a1.resetRecordedScreenContext = u140.resetRecordedScreenContext
        end

        a1.screenGui.Destroying:Connect(function()
            -- Line: 449
            -- upvalues: u163 (val), FFlagExperienceStateReplayRecordedViewportEvent (upval), u140 (ref), a1 (val)
            -- upvalues: u46 (upval), u1 (val), u47 (upval), RunService (upval)
            local v1
            u163:Disconnect()

            if FFlagExperienceStateReplayRecordedViewportEvent then
                u140.destroy()
            end

            a1.activateFollowRecordedCamera = nil
            a1.hasSyncedRecordedCamera = nil
            a1.noteSourceClockFrameApplied = nil

            if FFlagExperienceStateReplayRecordedViewportEvent then
                a1.resetRecordedScreenContext = nil
            end

            local v2 = true

            if u46.Freecam ~= u1 then
                v2 = u46.ReplayCam == u1
            end

            local v3 = u47[u1]

            if u46.Freecam == u1 then
                local Freecam_2 = u46.Freecam
                RunService:UnbindFromRenderStep("Freecam")

                u46.Freecam = nil
                v1 = u47[Freecam_2]

                if Freecam_2 ~= nil and Freecam_2 ~= u1 and v1 ~= nil then
                    v1()
                end
            end

            if u46.ReplayCam == u1 then
                local ReplayCam_2 = u46.ReplayCam
                RunService:UnbindFromRenderStep("ReplayCam")

                u46.ReplayCam = nil
                v1 = u47[ReplayCam_2]

                if ReplayCam_2 ~= nil and ReplayCam_2 ~= u1 and v1 ~= nil then
                    v1()
                end
            end

            if v2 and v3 ~= nil then
                v3()
            end

            u47[u1] = nil
        end)
    end
end

return v1