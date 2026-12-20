-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts["Freecam_new.local 2"]
-- Decompile time: 38.00 ms

local RunService = game:GetService("RunService")
game:GetService("UserInputService")
game:GetService("GamepadService")

local Camera = workspace.Camera
local GuiService = game:GetService("GuiService")
local u25 = Instance.new("Part", workspace)
local LocalPlayer = game.Players.LocalPlayer
local Mouse = LocalPlayer:GetMouse()

game:GetService("PhysicsService")

local UserInputService = game:GetService("UserInputService")

local function isCursorOverGUI() -- Line: 13; upvalues: UserInputService (val), LocalPlayer (val)
    local checkGuiObjects

    local function isObjectVisible(a1) -- Line: 14
        local Parent

        while a1 do
            if a1:IsA("GuiObject") then
                if a1.Visible and a1.Transparency ~= 1 then
                    Parent = a1.Parent
                    continue
                end

                return false
            end

            Parent = a1.Parent
        end

        return true
    end

    local MouseLocation = UserInputService:GetMouseLocation()

    function checkGuiObjects(a1)
        -- Line: 25
        -- upvalues: isObjectVisible (val), MouseLocation (val), checkGuiObjects (val)
        local AbsolutePosition, v1

        for i, v in ipairs(a1:GetChildren()) do
            if v:IsA("ScreenGui") and not v.Enabled then
                return false
            end

            if v:IsA("GuiObject")
                and v.Visible
                and v.Transparency < 1
                and isObjectVisible(v) then
                AbsolutePosition = v.AbsolutePosition
                v1 = AbsolutePosition + v.AbsoluteSize

                if AbsolutePosition.X <= MouseLocation.X
                    and AbsolutePosition.Y <= MouseLocation.Y
                    and MouseLocation.X <= v1.X
                    and MouseLocation.Y <= v1.Y then
                    print(v)
                    return true
                end
            end

            if checkGuiObjects(v) then
                return true
            end
        end

        return false
    end

    return (checkGuiObjects(LocalPlayer.PlayerGui))
end

game.StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.All, false)

local _next = next
local Children, Children_2 = game.StarterGui:GetChildren()

for k, v in _next, Children, Children_2 do
    v.Parent = LocalPlayer.PlayerGui
end

local Position = workspace.SpawnNode.Position
local Position_2 = (workspace.SpawnNode.CFrame * CFrame.Angles(0.2617993877991494, -2.6179938779914944, 0) * CFrame.new(0, 0, 40)).Position
local v1, v2 = CFrame.new(Position_2, Position):ToOrientation()
u25.Anchored = true
u25.CollisionGroup = "1IGNORED"
u25.Transparency = 1
u25.CanCollide = false
Camera.CameraType = Enum.CameraType.Scriptable
Camera.CameraSubject = u25
Camera.FieldOfView = 48
shared.xPos = Position_2.X
shared.yPos = Position_2.Y + 1
shared.zPos = Position_2.Z
shared.xAngle = math.deg(v2)
shared.yAngle = math.deg(v1)
local FieldOfView = Camera.FieldOfView

task.defer(function() -- Line: 73; upvalues: Camera (val), Position_2 (val), Position (val)
    wait(1)

    Camera.CFrame = CFrame.new(Position_2, Position)
end)

local u121 = Vector2.new()
local u123 = Vector2.new()

UserInputService.InputChanged:Connect(function(a1, a2)
    -- Line: 80
    -- upvalues: u121 (ref), Camera (val), GuiService (val), u123 (ref)
    if not _G.GARAGE_TUTORIAL_ACTIVE and not _G.testing then
        local v1

        if not a2 then
            if a1.UserInputType ~= Enum.UserInputType.MouseMovement then
                return
            end

            u121 = Vector2.new(a1.Delta.X * 0.2 * (Camera.FieldOfView / 70), a1.Delta.Y * 0.2 * (Camera.FieldOfView / 70))
            local _shared = shared
            _shared.xAngle = _shared.xAngle - u121.X
            local _shared_2 = shared
            _shared_2.yAngle = math.clamp(shared.yAngle - u121.Y, -80, 80)

            return
        end

        if a1.KeyCode == Enum.KeyCode.Thumbstick1
            and not GuiService.SelectedObject
            and not shared.DRFrameOpened
            and not shared.invOpened
            and not shared.cusOpened then
            if not (0.15 < a1.Position.magnitude) then
                u123 = Vector2.new(0, 0)
                return
            end

            v1 = (a1.Position - Vector3.new(0.15000000596046448, 0.15000000596046448, 0)) / 0.85
            u123 = Vector2.new(v1.X, v1.Y)

            return
        end

        if a1.KeyCode == Enum.KeyCode.Thumbstick2
            and not GuiService.SelectedObject
            and not shared.DRFrameOpened
            and not shared.invOpened
            and not shared.cusOpened then
            if 0.15 < a1.Position.magnitude then
                v1 = (a1.Position - Vector3.new(0.15000000596046448, 0.15000000596046448, 0)) / 0.85
                local v2 = v1 * v1 * v1
                u121 = Vector2.new(v2.X * (Camera.FieldOfView / 70) * 3, -v2.Y * (Camera.FieldOfView / 70) * 3)

                return
            end

            u121 = Vector2.new(0, 0)
        end
    end
end)

UserInputService.InputEnded:Connect(function(a1, a2) -- Line: 117; upvalues: u123 (ref), u121 (ref)
    if not _G.GARAGE_TUTORIAL_ACTIVE and not _G.testing then
        if a1.KeyCode == Enum.KeyCode.Thumbstick1 then
            u123 = Vector2.new(0, 0)
            return
        end

        if a1.KeyCode == Enum.KeyCode.Thumbstick2 then
            u121 = Vector2.new(0, 0)
        end
    end
end)

Mouse.WheelForward:Connect(function() -- Line: 129; upvalues: UserInputService (val), FieldOfView (ref), Camera (val)
    if UserInputService:IsKeyDown(Enum.KeyCode.LeftAlt) then
        return
    end

    if not _G.GARAGE_TUTORIAL_ACTIVE and not _G.testing then
        FieldOfView = math.clamp(FieldOfView - 2, 8, 120)
        ;(game:GetService("TweenService")):Create(
            Camera,
            TweenInfo.new(0.3, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 0, false, 0),
            {FieldOfView = FieldOfView}
        ):Play()
    end
end)

Mouse.WheelBackward:Connect(function() -- Line: 142; upvalues: UserInputService (val), FieldOfView (ref), Camera (val)
    if UserInputService:IsKeyDown(Enum.KeyCode.LeftAlt) then
        return
    end

    if not _G.GARAGE_TUTORIAL_ACTIVE and not _G.testing then
        FieldOfView = math.clamp(FieldOfView + 2, 8, 120)
        ;(game:GetService("TweenService")):Create(
            Camera,
            TweenInfo.new(0.3, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 0, false, 0),
            {FieldOfView = FieldOfView}
        ):Play()
    end
end)

Mouse.Button2Down:Connect(function() -- Line: 155; upvalues: UserInputService (val)
    if not _G.GARAGE_TUTORIAL_ACTIVE and not _G.testing then
        UserInputService.MouseBehavior = Enum.MouseBehavior.LockCurrentPosition
    end
end)

Mouse.Button2Up:Connect(function() -- Line: 163; upvalues: UserInputService (val)
    if not _G.GARAGE_TUTORIAL_ACTIVE and not _G.testing then
        UserInputService.MouseBehavior = Enum.MouseBehavior.Default
    end
end)

local u157 = {}
local u158 = {
    [Enum.KeyCode.W] = true,
    [Enum.KeyCode.A] = true,
    [Enum.KeyCode.S] = true,
    [Enum.KeyCode.D] = true,
    [Enum.KeyCode.Q] = true,
    [Enum.KeyCode.E] = true,
    [Enum.KeyCode.LeftShift] = true,
    [Enum.KeyCode.ButtonL1] = true,
    [Enum.KeyCode.ButtonR1] = true,
}
local v3 = workspace.yaarhoonk.Desk.Screen["Meshes/OldPc_Circle.002"]
local v4 = workspace.yaarhoonk.blueprrr.bp["Meshes/Desk_Plane.003"]
shared.inArea = Instance.new("StringValue")
shared.inArea.Value = "Garage"
local Position_3 = workspace.SpawnNode.Position
local Position_4 = workspace.SpawnNode2.Position
local u202 = {}
local v5 = Vector3.new(Position_3.X - 40, Position_3.Y - 50, Position_3.Z - 50)
local v6 = Position_3.X + 40
local v7 = Position_3.Y + 50
local v8 = Position_3.Z + 50
u202[1] = v5
u202[2] = (Vector3.new(v6, v7, v8))
local u219 = {}
v5 = Vector3.new(v3.Position.X - 30, v3.Position.Y - 30, v3.Position.Z - 30)
v6 = v3.Position.X + 30
v7 = v3.Position.Y + 30
v8 = v3.Position.Z + 30
u219[1] = v5
u219[2] = (Vector3.new(v6, v7, v8))
local u242 = {}
v5 = Vector3.new(v4.Position.X - 30, v4.Position.Y - 30, v4.Position.Z - 30)
v6 = v4.Position.X + 30
v7 = v4.Position.Y + 30
v8 = v4.Position.Z + 30
u242[1] = v5
u242[2] = (Vector3.new(v6, v7, v8))
local u265 = {}
v5 = Vector3.new(Position_4.X - 50, Position_4.Y - 50, Position_4.Z - 50)
v6 = Position_4.X + 50
v7 = Position_4.Y + 50
v8 = Position_4.Z + 50
u265[1] = v5
u265[2] = (Vector3.new(v6, v7, v8))

local function withinArea(a1) -- Line: 209
    local v1 = false
    local xPos = shared.xPos

    if a1[1].X < xPos then
        v1 = false

        if shared.xPos < a1[2].X then
            v1 = false
            local yPos = shared.yPos

            if a1[1].Y < yPos then
                v1 = false

                if shared.yPos < a1[2].Y then
                    v1 = false
                    local zPos = shared.zPos

                    if a1[1].Z < zPos then
                        v1 = shared.zPos < a1[2].Z
                    end
                end
            end
        end
    end

    return v1
end

UserInputService.InputBegan:Connect(function(a1, a2) -- Line: 185; upvalues: u158 (val), u157 (val)
    if u158[a1.KeyCode] and not a2 then
        u157[a1.KeyCode] = true
    end
end)

UserInputService.InputEnded:Connect(function(a1, a2) -- Line: 191; upvalues: u157 (val)
    if u157[a1.KeyCode] and not a2 then
        u157[a1.KeyCode] = false
    end
end)

local u293 = 1
tick()
game.ReplicatedStorage:WaitForChild("fcupdate")

local u310 = LocalPlayer.PlayerGui:WaitForChild("Dealership")
RunService.RenderStepped:Connect(function(a1)
    -- Line: 222
    -- upvalues: u310 (val), u157 (val), u293 (ref), UserInputService (val), u121 (ref), u123 (ref), u25 (val)
    -- upvalues: Camera (val), withinArea (val), u202 (val), u219 (val), u242 (val), u265 (val)
    local _shared_20, _shared_21, _shared_22, _shared_23, _shared_24, _shared_25, _shared_26, _shared_27, _shared_28,
        _shared_29, _shared_35, _shared_36, _shared_37

    if _G.testing then
        return
    end

    local v1 = workspace.CurrentCamera:ScreenPointToRay(u310.AbsoluteSize.X / 2, u310.AbsoluteSize.Y / 2)
    local v2 = Ray.new(v1.Origin, v1.Direction * 500)
    local v3, v4 = workspace:FindPartOnRay(v2)

    if not v3 then
        (game:GetService("TweenService")):Create(
            game.Lighting.DepthOfField,
            TweenInfo.new(10 * a1, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, 0, false, 0),
            {NearIntensity = 1}
        ):Play()

        ;(game:GetService("TweenService")):Create(
            game.Lighting.DepthOfField,
            TweenInfo.new(10 * a1, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, 0, false, 0),
            {FarIntensity = 1}
        ):Play()

        ;(game:GetService("TweenService")):Create(
            game.Lighting.DepthOfField,
            TweenInfo.new(10 * a1, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, 0, false, 0),
            {FocusDistance = 1000}
        ):Play()
    else
        (game:GetService("TweenService")):Create(
            game.Lighting.DepthOfField,
            TweenInfo.new(10 * a1, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, 0, false, 0),
            {
                NearIntensity = math.clamp(8 / workspace.CurrentCamera.FieldOfView, 0, 1),
            }
        ):Play()

        ;(game:GetService("TweenService")):Create(
            game.Lighting.DepthOfField,
            TweenInfo.new(10 * a1, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, 0, false, 0),
            {
                FarIntensity = math.clamp(8 / workspace.CurrentCamera.FieldOfView, 0, 1),
            }
        ):Play()

        ;(game:GetService("TweenService")):Create(
            game.Lighting.DepthOfField,
            TweenInfo.new(10 * a1, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, 0, false, 0),
            {
                FocusDistance = (workspace.CurrentCamera.CFrame.Position - v4).Magnitude,
            }
        ):Play()
    end

    u293 = if not u157[Enum.KeyCode.LeftShift] then 1 else 0.2

    if UserInputService.GamepadEnabled then
        local _shared = shared
        _shared.xAngle = _shared.xAngle - u121.X
        local _shared_2 = shared
        _shared_2.yAngle = math.clamp(shared.yAngle - u121.Y, -80, 80)
    end

    if UserInputService.GamepadEnabled then
        local _shared_3, _shared_4, _shared_5, _shared_6, _shared_7

        if u123.X ~= 0 then
            if not _G.GARAGE_TUTORIAL_ACTIVE then
                _shared_3 = shared
                _shared_3.xPos = _shared_3.xPos
                    + u25.CFrame.LookVector.X * a1 * 40 * u123.Y * u293
                _shared_4 = shared
                _shared_4.yPos = _shared_4.yPos
                    + u25.CFrame.LookVector.Y * a1 * 40 * u123.Y * u293
                _shared_5 = shared
                _shared_5.zPos = _shared_5.zPos
                    + u25.CFrame.LookVector.Z * a1 * 40 * u123.Y * u293
                _shared_6 = shared
                _shared_6.xPos = _shared_6.xPos
                    - u25.CFrame.LookVector.Z * a1 * 40 * u123.X * u293
                _shared_7 = shared
                _shared_7.zPos = _shared_7.zPos
                    + u25.CFrame.LookVector.X * a1 * 40 * u123.X * u293
            end
        elseif u123.Y ~= 0 and not _G.GARAGE_TUTORIAL_ACTIVE then
            _shared_3 = shared
            _shared_3.xPos = _shared_3.xPos
                + u25.CFrame.LookVector.X * a1 * 40 * u123.Y * u293
            _shared_4 = shared
            _shared_4.yPos = _shared_4.yPos
                + u25.CFrame.LookVector.Y * a1 * 40 * u123.Y * u293
            _shared_5 = shared
            _shared_5.zPos = _shared_5.zPos
                + u25.CFrame.LookVector.Z * a1 * 40 * u123.Y * u293
            _shared_6 = shared
            _shared_6.xPos = _shared_6.xPos
                - u25.CFrame.LookVector.Z * a1 * 40 * u123.X * u293
            _shared_7 = shared
            _shared_7.zPos = _shared_7.zPos
                + u25.CFrame.LookVector.X * a1 * 40 * u123.X * u293
        end
    end

    if not u157[Enum.KeyCode.Q] and not u157[Enum.KeyCode.ButtonL1] then
        if not u157[Enum.KeyCode.E] and not u157[Enum.KeyCode.ButtonR1] then
            if u157[Enum.KeyCode.W] then
                if _G.GARAGE_TUTORIAL_ACTIVE then
                    return
                end

                _shared_20 = shared
                _shared_20.xPos = _shared_20.xPos
                    + u25.CFrame.LookVector.X * a1 * 40 * u293
                _shared_21 = shared
                _shared_21.yPos = _shared_21.yPos
                    + u25.CFrame.LookVector.Y * a1 * 40 * u293
                _shared_22 = shared
                _shared_22.zPos = _shared_22.zPos
                    + u25.CFrame.LookVector.Z * a1 * 40 * u293
            end

            if u157[Enum.KeyCode.S] then
                if _G.GARAGE_TUTORIAL_ACTIVE then
                    return
                end

                _shared_23 = shared
                _shared_23.xPos = _shared_23.xPos
                    - u25.CFrame.LookVector.X * a1 * 40 * u293
                _shared_24 = shared
                _shared_24.yPos = _shared_24.yPos
                    - u25.CFrame.LookVector.Y * a1 * 40 * u293
                _shared_25 = shared
                _shared_25.zPos = _shared_25.zPos
                    - u25.CFrame.LookVector.Z * a1 * 40 * u293
            end

            if u157[Enum.KeyCode.A] then
                if _G.GARAGE_TUTORIAL_ACTIVE then
                    return
                end

                _shared_26 = shared
                _shared_26.xPos = _shared_26.xPos
                    + u25.CFrame.LookVector.Z * a1 * 40 * u293
                _shared_27 = shared
                _shared_27.zPos = _shared_27.zPos
                    - u25.CFrame.LookVector.X * a1 * 40 * u293
            end

            if u157[Enum.KeyCode.D] then
                if _G.GARAGE_TUTORIAL_ACTIVE then
                    return
                end

                _shared_28 = shared
                _shared_28.xPos = _shared_28.xPos
                    - u25.CFrame.LookVector.Z * a1 * 40 * u293
                _shared_29 = shared
                _shared_29.zPos = _shared_29.zPos
                    + u25.CFrame.LookVector.X * a1 * 40 * u293
            end

            u25.Position = Vector3.new(shared.xPos, shared.yPos, shared.zPos)
            u25.Orientation = Vector3.new(shared.yAngle, shared.xAngle, -(Camera.CFrame:ToObjectSpace(u25.CFrame)).LookVector.X * 10)
            Camera.CFrame = Camera.CFrame:Lerp(u25.CFrame, 3 * a1)

            if shared.isMobile then
                if _G.GARAGE_TUTORIAL_ACTIVE then
                    return
                end

                _shared_35 = shared
                _shared_35.xPos = _shared_35.xPos
                    + (u25.CFrame.LookVector.X * a1 * 40 * shared.yTh
                        - u25.CFrame.LookVector.Z * a1 * 40 * shared.xTh)
                _shared_36 = shared
                _shared_36.yPos = _shared_36.yPos
                    + u25.CFrame.LookVector.Y * a1 * 40 * shared.yTh
                _shared_37 = shared
                _shared_37.zPos = _shared_37.zPos
                    + (u25.CFrame.LookVector.Z * a1 * 40 * shared.yTh
                        + u25.CFrame.LookVector.X * a1 * 40 * shared.xTh)
            end

            if not shared.selected then
                return
            end

            if withinArea(u202) then
                shared.selected.Value = "Garage"
                return
            end

            if not withinArea(u219) and not withinArea(u242) then
                if withinArea(u265) then
                    shared.selected.Value = "Inspect"
                    return
                end

                shared.selected.Value = "None"

                return
            end

            shared.selected.Value = "Dealership"

            return
        end

        if _G.GARAGE_TUTORIAL_ACTIVE then
            return
        end

        local UpVector = u25.CFrame.UpVector
        local _shared_8 = shared
        _shared_8.xPos = shared.xPos + UpVector.X * 20 * a1 * u293
        local _shared_10 = shared
        _shared_10.yPos = shared.yPos + UpVector.Y * 20 * a1 * u293
        local _shared_12 = shared
        _shared_12.zPos = shared.zPos + UpVector.Z * 20 * a1 * u293

        if u157[Enum.KeyCode.W] then
            if _G.GARAGE_TUTORIAL_ACTIVE then
                return
            end

            _shared_20 = shared
            _shared_20.xPos = _shared_20.xPos
                + u25.CFrame.LookVector.X * a1 * 40 * u293
            _shared_21 = shared
            _shared_21.yPos = _shared_21.yPos
                + u25.CFrame.LookVector.Y * a1 * 40 * u293
            _shared_22 = shared
            _shared_22.zPos = _shared_22.zPos
                + u25.CFrame.LookVector.Z * a1 * 40 * u293
        end

        if u157[Enum.KeyCode.S] then
            if _G.GARAGE_TUTORIAL_ACTIVE then
                return
            end

            _shared_23 = shared
            _shared_23.xPos = _shared_23.xPos
                - u25.CFrame.LookVector.X * a1 * 40 * u293
            _shared_24 = shared
            _shared_24.yPos = _shared_24.yPos
                - u25.CFrame.LookVector.Y * a1 * 40 * u293
            _shared_25 = shared
            _shared_25.zPos = _shared_25.zPos
                - u25.CFrame.LookVector.Z * a1 * 40 * u293
        end

        if u157[Enum.KeyCode.A] then
            if _G.GARAGE_TUTORIAL_ACTIVE then
                return
            end

            _shared_26 = shared
            _shared_26.xPos = _shared_26.xPos
                + u25.CFrame.LookVector.Z * a1 * 40 * u293
            _shared_27 = shared
            _shared_27.zPos = _shared_27.zPos
                - u25.CFrame.LookVector.X * a1 * 40 * u293
        end

        if u157[Enum.KeyCode.D] then
            if _G.GARAGE_TUTORIAL_ACTIVE then
                return
            end

            _shared_28 = shared
            _shared_28.xPos = _shared_28.xPos
                - u25.CFrame.LookVector.Z * a1 * 40 * u293
            _shared_29 = shared
            _shared_29.zPos = _shared_29.zPos
                + u25.CFrame.LookVector.X * a1 * 40 * u293
        end

        u25.Position = Vector3.new(shared.xPos, shared.yPos, shared.zPos)
        u25.Orientation = Vector3.new(shared.yAngle, shared.xAngle, -(Camera.CFrame:ToObjectSpace(u25.CFrame)).LookVector.X * 10)
        Camera.CFrame = Camera.CFrame:Lerp(u25.CFrame, 3 * a1)

        if shared.isMobile then
            if _G.GARAGE_TUTORIAL_ACTIVE then
                return
            end

            _shared_35 = shared
            _shared_35.xPos = _shared_35.xPos
                + (u25.CFrame.LookVector.X * a1 * 40 * shared.yTh
                    - u25.CFrame.LookVector.Z * a1 * 40 * shared.xTh)
            _shared_36 = shared
            _shared_36.yPos = _shared_36.yPos
                + u25.CFrame.LookVector.Y * a1 * 40 * shared.yTh
            _shared_37 = shared
            _shared_37.zPos = _shared_37.zPos
                + (u25.CFrame.LookVector.Z * a1 * 40 * shared.yTh
                    + u25.CFrame.LookVector.X * a1 * 40 * shared.xTh)
        end

        if not shared.selected then
            return
        end

        if withinArea(u202) then
            shared.selected.Value = "Garage"
            return
        end

        if not withinArea(u219) and not withinArea(u242) then
            if withinArea(u265) then
                shared.selected.Value = "Inspect"
                return
            end

            shared.selected.Value = "None"

            return
        end

        shared.selected.Value = "Dealership"

        return
    end

    if _G.GARAGE_TUTORIAL_ACTIVE then
        return
    end

    local UpVector_2 = u25.CFrame.UpVector
    local _shared_14 = shared
    _shared_14.xPos = shared.xPos - UpVector_2.X * 20 * a1 * u293
    local _shared_16 = shared
    _shared_16.yPos = shared.yPos - UpVector_2.Y * 20 * a1 * u293
    local _shared_18 = shared
    _shared_18.zPos = shared.zPos - UpVector_2.Z * 20 * a1 * u293

    if u157[Enum.KeyCode.W] then
        if _G.GARAGE_TUTORIAL_ACTIVE then
            return
        end

        _shared_20 = shared
        _shared_20.xPos = _shared_20.xPos + u25.CFrame.LookVector.X * a1 * 40 * u293
        _shared_21 = shared
        _shared_21.yPos = _shared_21.yPos + u25.CFrame.LookVector.Y * a1 * 40 * u293
        _shared_22 = shared
        _shared_22.zPos = _shared_22.zPos + u25.CFrame.LookVector.Z * a1 * 40 * u293
    end

    if u157[Enum.KeyCode.S] then
        if _G.GARAGE_TUTORIAL_ACTIVE then
            return
        end

        _shared_23 = shared
        _shared_23.xPos = _shared_23.xPos - u25.CFrame.LookVector.X * a1 * 40 * u293
        _shared_24 = shared
        _shared_24.yPos = _shared_24.yPos - u25.CFrame.LookVector.Y * a1 * 40 * u293
        _shared_25 = shared
        _shared_25.zPos = _shared_25.zPos - u25.CFrame.LookVector.Z * a1 * 40 * u293
    end

    if u157[Enum.KeyCode.A] then
        if _G.GARAGE_TUTORIAL_ACTIVE then
            return
        end

        _shared_26 = shared
        _shared_26.xPos = _shared_26.xPos + u25.CFrame.LookVector.Z * a1 * 40 * u293
        _shared_27 = shared
        _shared_27.zPos = _shared_27.zPos - u25.CFrame.LookVector.X * a1 * 40 * u293
    end

    if u157[Enum.KeyCode.D] then
        if _G.GARAGE_TUTORIAL_ACTIVE then
            return
        end

        _shared_28 = shared
        _shared_28.xPos = _shared_28.xPos - u25.CFrame.LookVector.Z * a1 * 40 * u293
        _shared_29 = shared
        _shared_29.zPos = _shared_29.zPos + u25.CFrame.LookVector.X * a1 * 40 * u293
    end

    u25.Position = Vector3.new(shared.xPos, shared.yPos, shared.zPos)
    u25.Orientation = Vector3.new(shared.yAngle, shared.xAngle, -(Camera.CFrame:ToObjectSpace(u25.CFrame)).LookVector.X * 10)
    Camera.CFrame = Camera.CFrame:Lerp(u25.CFrame, 3 * a1)

    if shared.isMobile then
        if _G.GARAGE_TUTORIAL_ACTIVE then
            return
        end

        _shared_35 = shared
        _shared_35.xPos = _shared_35.xPos
            + (u25.CFrame.LookVector.X * a1 * 40 * shared.yTh
                - u25.CFrame.LookVector.Z * a1 * 40 * shared.xTh)
        _shared_36 = shared
        _shared_36.yPos = _shared_36.yPos
            + u25.CFrame.LookVector.Y * a1 * 40 * shared.yTh
        _shared_37 = shared
        _shared_37.zPos = _shared_37.zPos
            + (u25.CFrame.LookVector.Z * a1 * 40 * shared.yTh
                + u25.CFrame.LookVector.X * a1 * 40 * shared.xTh)
    end

    if not shared.selected then
        return
    end

    if withinArea(u202) then
        shared.selected.Value = "Garage"
        return
    end

    if not withinArea(u219) and not withinArea(u242) then
        if withinArea(u265) then
            shared.selected.Value = "Inspect"
            return
        end

        shared.selected.Value = "None"

        return
    end

    shared.selected.Value = "Dealership"
end)

shared.inArea.Changed:Connect(function(a1) -- Line: 349
    print(a1)
end)