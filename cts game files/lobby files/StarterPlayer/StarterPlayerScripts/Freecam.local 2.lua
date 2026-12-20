-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts["Freecam.local 2"]
-- Decompile time: 48.93 ms

local RunService = game:GetService("RunService")
game:GetService("UserInputService")

local GamepadService = game:GetService("GamepadService")
local Camera = workspace.Camera
local GuiService = game:GetService("GuiService")
local u25 = Instance.new("Part", workspace)
local LocalPlayer = game.Players.LocalPlayer
local Mouse = LocalPlayer:GetMouse()

game:GetService("PhysicsService")

local UserInputService = game:GetService("UserInputService")
local PlayerGui = LocalPlayer.PlayerGui
local decorshow = PlayerGui:WaitForChild("Garage"):WaitForChild("decorshow")
local u60 = PlayerGui:WaitForChild("TopBar"):WaitForChild("inspectstatcard")

local function isCursorOverGUI() -- Line: 20; upvalues: UserInputService (val), LocalPlayer (val)
    local checkGuiObjects

    if _G.testing then
        return false
    end

    local function isObjectVisible(a1) -- Line: 23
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
        -- Line: 34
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
    if v.Name ~= "Freecam" then
        v.Parent = LocalPlayer.PlayerGui
    end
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

task.defer(function() -- Line: 86; upvalues: Camera (val), Position_2 (val), Position (val)
    wait(1)

    Camera.CFrame = CFrame.new(Position_2, Position)
end)

local u140 = Vector2.new()
Vector2.new()

UserInputService.InputChanged:Connect(function(a1, a2)
    -- Line: 93
    -- upvalues: u140 (ref), Camera (val), GamepadService (val), GuiService (val)
    if not _G.GARAGE_TUTORIAL_ACTIVE and not _G.testing and not shared.invOpened then
        if not a2 then
            if a1.UserInputType ~= Enum.UserInputType.MouseMovement then
                return
            end

            u140 = Vector2.new(a1.Delta.X * 0.2 * (Camera.FieldOfView / 70), a1.Delta.Y * 0.2 * (Camera.FieldOfView / 70))
            local _shared = shared
            _shared.xAngle = _shared.xAngle - u140.X
            local _shared_2 = shared
            _shared_2.yAngle = math.clamp(shared.yAngle - u140.Y, -80, 80)

            return
        end

        if GamepadService.GamepadCursorEnabled
            and a1.KeyCode == Enum.KeyCode.Thumbstick2
            and not GuiService.SelectedObject
            and not shared.DRFrameOpened
            and not shared.invOpened
            and not shared.cusOpened then
            if 0.15 < a1.Position.magnitude then
                local v1 = (a1.Position - Vector3.new(0.15000000596046448, 0.15000000596046448, 0))
                    / 0.85
                local v2 = v1 * v1 * v1
                u140 = Vector2.new(v2.X * (Camera.FieldOfView / 70) * 3, -v2.Y * (Camera.FieldOfView / 70) * 3)

                return
            end

            u140 = Vector2.new(0, 0)
        end
    end
end)

UserInputService.InputEnded:Connect(function(a1, a2) -- Line: 119; upvalues: u140 (ref)
    if not _G.GARAGE_TUTORIAL_ACTIVE and not _G.testing and not shared.invOpened then
        if a1.KeyCode == Enum.KeyCode.Thumbstick2 then
            u140 = Vector3.new(0, 0, 0)
        end
    end
end)

local function wheelOverEquipList() -- Line: 129
    local _ipairs = ipairs
    local equipListWheelZones = shared.equipListWheelZones or {}

    for i, v in _ipairs(equipListWheelZones) do
        if v() then
            return true
        end
    end

    return false
end

Mouse.WheelForward:Connect(function()
    -- Line: 138
    -- upvalues: UserInputService (val), wheelOverEquipList (val), FieldOfView (ref), Camera (val)
    if shared.decorselected and shared.decorselected.Value ~= "" then
        return
    end

    if UserInputService:IsKeyDown(Enum.KeyCode.LeftAlt) or wheelOverEquipList() then
        return
    end

    if not _G.GARAGE_TUTORIAL_ACTIVE and not _G.testing and not shared.invOpened then
        FieldOfView = math.clamp(FieldOfView - 2, 8, 120)
        ;(game:GetService("TweenService")):Create(
            Camera,
            TweenInfo.new(0.3, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 0, false, 0),
            {FieldOfView = FieldOfView}
        ):Play()
    end
end)

Mouse.WheelBackward:Connect(function()
    -- Line: 155
    -- upvalues: UserInputService (val), wheelOverEquipList (val), FieldOfView (ref), Camera (val)
    if shared.decorselected and shared.decorselected.Value ~= "" then
        return
    end

    if UserInputService:IsKeyDown(Enum.KeyCode.LeftAlt) or wheelOverEquipList() then
        return
    end

    if not _G.GARAGE_TUTORIAL_ACTIVE and not _G.testing and not shared.invOpened then
        FieldOfView = math.clamp(FieldOfView + 2, 8, 120)
        ;(game:GetService("TweenService")):Create(
            Camera,
            TweenInfo.new(0.3, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 0, false, 0),
            {FieldOfView = FieldOfView}
        ):Play()
    end
end)

Mouse.Button2Down:Connect(function() -- Line: 172; upvalues: UserInputService (val)
    if not _G.GARAGE_TUTORIAL_ACTIVE and not _G.testing and not shared.invOpened then
        UserInputService.MouseBehavior = Enum.MouseBehavior.LockCurrentPosition
    end
end)

Mouse.Button2Up:Connect(function() -- Line: 180; upvalues: UserInputService (val)
    if not _G.GARAGE_TUTORIAL_ACTIVE and not _G.testing and not shared.invOpened then
        UserInputService.MouseBehavior = Enum.MouseBehavior.Default
    end
end)

local u178 = {}
local u179 = {
    [Enum.KeyCode.W] = true,
    [Enum.KeyCode.A] = true,
    [Enum.KeyCode.S] = true,
    [Enum.KeyCode.D] = true,
    [Enum.KeyCode.Q] = true,
    [Enum.KeyCode.E] = true,
    [Enum.KeyCode.LeftShift] = true,
    [Enum.KeyCode.DPadUp] = true,
    [Enum.KeyCode.DPadDown] = true,
    [Enum.KeyCode.DPadLeft] = true,
    [Enum.KeyCode.DPadRight] = true,
    [Enum.KeyCode.ButtonL1] = true,
    [Enum.KeyCode.ButtonR1] = true,
}
local v3 = workspace.yaarhoonk.Desk.Screen["Meshes/OldPc_Circle.002"]
local v4 = workspace.yaarhoonk.blueprrr.bp["Meshes/Desk_Plane.003"]
shared.inArea = Instance.new("StringValue")
shared.inArea.Value = "Garage"
local Position_3 = workspace.SpawnNode.Position
local Position_4 = workspace.SpawnNode2.Position
local Position_5 = workspace.supportnode.Position
local Position_6 = workspace.airnode.Position
local u237 = {}
local v5 = Vector3.new(Position_3.X - 40, Position_3.Y - 50, Position_3.Z - 50)
local v6 = Position_3.X + 40
local v7 = Position_3.Y + 50
local v8 = Position_3.Z + 50
u237[1] = v5
u237[2] = (Vector3.new(v6, v7, v8))
local u254 = {}
v5 = Vector3.new(Position_5.X - 55, Position_5.Y - 55, Position_5.Z - 55)
v6 = Position_5.X + 55
v7 = Position_5.Y + 55
v8 = Position_5.Z + 55
u254[1] = v5
u254[2] = (Vector3.new(v6, v7, v8))
local u271 = {}
v5 = Vector3.new(Position_6.X - 55, Position_6.Y - 55, Position_6.Z - 55)
v6 = Position_6.X + 55
v7 = Position_6.Y + 55
v8 = Position_6.Z + 55
u271[1] = v5
u271[2] = (Vector3.new(v6, v7, v8))
local u288 = {}
v5 = Vector3.new(v3.Position.X - 30, v3.Position.Y - 30, v3.Position.Z - 30)
v6 = v3.Position.X + 30
v7 = v3.Position.Y + 30
v8 = v3.Position.Z + 30
u288[1] = v5
u288[2] = (Vector3.new(v6, v7, v8))
local u311 = {}
v5 = Vector3.new(v4.Position.X - 30, v4.Position.Y - 30, v4.Position.Z - 30)
v6 = v4.Position.X + 30
v7 = v4.Position.Y + 30
v8 = v4.Position.Z + 30
u311[1] = v5
u311[2] = (Vector3.new(v6, v7, v8))
local u334 = {}
v5 = Vector3.new(Position_4.X - 50, Position_4.Y - 50, Position_4.Z - 50)
v6 = Position_4.X + 50
v7 = Position_4.Y + 50
v8 = Position_4.Z + 50
u334[1] = v5
u334[2] = (Vector3.new(v6, v7, v8))

local function withinArea(a1) -- Line: 235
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

UserInputService.InputBegan:Connect(function(a1, a2) -- Line: 205; upvalues: u179 (val), u178 (val)
    if u179[a1.KeyCode] and not a2 then
        u178[a1.KeyCode] = true
    end
end)

UserInputService.InputEnded:Connect(function(a1, a2) -- Line: 211; upvalues: u178 (val)
    if u178[a1.KeyCode] and not a2 then
        u178[a1.KeyCode] = false
    end
end)

local u362 = 1
tick()
game.ReplicatedStorage:WaitForChild("fcupdate")

local u379 = LocalPlayer.PlayerGui:WaitForChild("Dealership")
local u380 = nil

RunService.RenderStepped:Connect(function(a1)
    -- Line: 250
    -- upvalues: u379 (val), u178 (val), u362 (ref), UserInputService (val), u140 (ref), u25 (val), Camera (val)
    -- upvalues: withinArea (val), u237 (val), u254 (val), u271 (val), u288 (val), u311 (val), u334 (val), u60 (val)
    -- upvalues: u380 (ref), decorshow (val), LocalPlayer (val)
    local UpVector, UpVector_2, _shared, _shared_11, _shared_13, _shared_15, _shared_16, _shared_17, _shared_18,
        _shared_19, _shared_2, _shared_20, _shared_21, _shared_22, _shared_23, _shared_24, _shared_3, _shared_30,
        _shared_31, _shared_32, _shared_5, _shared_7, _shared_9, v1, v2, v3, v4
    local dispatch = 0

    while true do
        if dispatch < 36 then
            if dispatch < 18 then
                if dispatch < 9 then
                    if dispatch < 4 then
                        if dispatch < 2 then
                            if not (dispatch < 1) then
                                return
                            end

                            dispatch = if not _G.testing then 2 else 1
                        elseif dispatch < 3 then
                            v1 = workspace.CurrentCamera:ScreenPointToRay(u379.AbsoluteSize.X / 2, u379.AbsoluteSize.Y / 2)
                            v2 = Ray.new(v1.Origin, v1.Direction * 500)
                            v3, v4 = workspace:FindPartOnRay(v2)
                            dispatch = if not v3 then 4 else 3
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

                            dispatch = 5
                        end
                    elseif dispatch < 6 then
                        if dispatch < 5 then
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

                            dispatch = 5
                        else
                            dispatch = if not u178[Enum.KeyCode.LeftShift] then 7 else 6
                        end
                    elseif dispatch < 7 then
                        u362 = 0.2
                        dispatch = 8
                    elseif dispatch < 8 then
                        u362 = 1
                        dispatch = 8
                    else
                        dispatch = if not UserInputService.GamepadEnabled then 10 else 9
                    end
                elseif dispatch < 13 then
                    if not (dispatch < 11) then
                        dispatch = if dispatch < 12 then
                            if not u178[Enum.KeyCode.ButtonL1] then 15 else 12
                        else
                            if not _G.GARAGE_TUTORIAL_ACTIVE then 14 else 13
                    elseif dispatch < 10 then
                        _shared = shared
                        _shared.xAngle = _shared.xAngle - u140.X
                        _shared_2 = shared
                        _shared_2.yAngle = math.clamp(shared.yAngle - u140.Y, -80, 80)
                        dispatch = 10
                    else
                        dispatch = if u178[Enum.KeyCode.Q] then 12 else 11
                    end
                elseif not (dispatch < 15) then
                    dispatch = if dispatch < 16 then
                        if u178[Enum.KeyCode.E] then 17 else 16
                    else
                        if dispatch < 17 then
                            if not u178[Enum.KeyCode.ButtonR1] then 20 else 17
                        else
                            if not _G.GARAGE_TUTORIAL_ACTIVE then 19 else 18
                elseif dispatch < 14 then
                    return
                else
                    UpVector_2 = u25.CFrame.UpVector
                    _shared_9 = shared
                    _shared_9.xPos = shared.xPos - UpVector_2.X * 20 * a1 * u362
                    _shared_11 = shared
                    _shared_11.yPos = shared.yPos - UpVector_2.Y * 20 * a1 * u362
                    _shared_13 = shared
                    _shared_13.zPos = shared.zPos - UpVector_2.Z * 20 * a1 * u362
                    dispatch = 20
                end
            elseif dispatch < 27 then
                if dispatch < 22 then
                    if not (dispatch < 20) then
                        dispatch = if dispatch < 21 then
                            if u178[Enum.KeyCode.W] then 22 else 21
                        else
                            if not u178[Enum.KeyCode.DPadUp] then 25 else 22
                    elseif dispatch < 19 then
                        return
                    else
                        UpVector = u25.CFrame.UpVector
                        _shared_3 = shared
                        _shared_3.xPos = shared.xPos + UpVector.X * 20 * a1 * u362
                        _shared_5 = shared
                        _shared_5.yPos = shared.yPos + UpVector.Y * 20 * a1 * u362
                        _shared_7 = shared
                        _shared_7.zPos = shared.zPos + UpVector.Z * 20 * a1 * u362
                        dispatch = 20
                    end
                elseif dispatch < 24 then
                    if not (dispatch < 23) then
                        return
                    end

                    dispatch = if not _G.GARAGE_TUTORIAL_ACTIVE then 24 else 23
                elseif dispatch < 25 then
                    _shared_15 = shared
                    _shared_15.xPos = _shared_15.xPos
                        + u25.CFrame.LookVector.X * a1 * 40 * u362
                    _shared_16 = shared
                    _shared_16.yPos = _shared_16.yPos
                        + u25.CFrame.LookVector.Y * a1 * 40 * u362
                    _shared_17 = shared
                    _shared_17.zPos = _shared_17.zPos
                        + u25.CFrame.LookVector.Z * a1 * 40 * u362
                    dispatch = 25
                else
                    dispatch = if dispatch < 26 then
                        if u178[Enum.KeyCode.S] then 27 else 26
                    else
                        if not u178[Enum.KeyCode.DPadDown] then 30 else 27
                end
            elseif dispatch < 31 then
                if dispatch < 29 then
                    if not (dispatch < 28) then
                        return
                    end

                    dispatch = if not _G.GARAGE_TUTORIAL_ACTIVE then 29 else 28
                elseif dispatch < 30 then
                    _shared_18 = shared
                    _shared_18.xPos = _shared_18.xPos
                        - u25.CFrame.LookVector.X * a1 * 40 * u362
                    _shared_19 = shared
                    _shared_19.yPos = _shared_19.yPos
                        - u25.CFrame.LookVector.Y * a1 * 40 * u362
                    _shared_20 = shared
                    _shared_20.zPos = _shared_20.zPos
                        - u25.CFrame.LookVector.Z * a1 * 40 * u362
                    dispatch = 30
                else
                    dispatch = if u178[Enum.KeyCode.A] then 32 else 31
                end
            elseif dispatch < 33 then
                dispatch = if dispatch < 32 then
                    if not u178[Enum.KeyCode.DPadLeft] then 35 else 32
                else
                    if not _G.GARAGE_TUTORIAL_ACTIVE then 34 else 33
            elseif dispatch < 34 then
                return
            elseif dispatch < 35 then
                _shared_21 = shared
                _shared_21.xPos = _shared_21.xPos
                    + u25.CFrame.LookVector.Z * a1 * 40 * u362
                _shared_22 = shared
                _shared_22.zPos = _shared_22.zPos
                    - u25.CFrame.LookVector.X * a1 * 40 * u362
                dispatch = 35
            else
                dispatch = if u178[Enum.KeyCode.D] then 37 else 36
            end
        elseif dispatch < 54 then
            if dispatch < 45 then
                if dispatch < 40 then
                    if dispatch < 38 then
                        dispatch = if dispatch < 37 then
                            if not u178[Enum.KeyCode.DPadRight] then 40 else 37
                        else
                            if not _G.GARAGE_TUTORIAL_ACTIVE then 39 else 38
                    elseif dispatch < 39 then
                        return
                    else
                        _shared_23 = shared
                        _shared_23.xPos = _shared_23.xPos
                            - u25.CFrame.LookVector.Z * a1 * 40 * u362
                        _shared_24 = shared
                        _shared_24.zPos = _shared_24.zPos
                            + u25.CFrame.LookVector.X * a1 * 40 * u362
                        dispatch = 40
                    end
                elseif dispatch < 42 then
                    if dispatch < 41 then
                        u25.Position = Vector3.new(shared.xPos, shared.yPos, shared.zPos)
                        u25.Orientation = Vector3.new(shared.yAngle, shared.xAngle, -(Camera.CFrame:ToObjectSpace(u25.CFrame)).LookVector.X * 10)
                        Camera.CFrame = Camera.CFrame:Lerp(u25.CFrame, 3 * a1)
                        dispatch = if not shared.isMobile then 44 else 41
                    else
                        dispatch = if not _G.GARAGE_TUTORIAL_ACTIVE then 43 else 42
                    end
                elseif dispatch < 43 then
                    return
                elseif dispatch < 44 then
                    _shared_30 = shared
                    _shared_30.xPos = _shared_30.xPos
                        + (u25.CFrame.LookVector.X * a1 * 40 * shared.yTh
                            - u25.CFrame.LookVector.Z * a1 * 40 * shared.xTh)
                    _shared_31 = shared
                    _shared_31.yPos = _shared_31.yPos
                        + u25.CFrame.LookVector.Y * a1 * 40 * shared.yTh
                    _shared_32 = shared
                    _shared_32.zPos = _shared_32.zPos
                        + (u25.CFrame.LookVector.Z * a1 * 40 * shared.yTh
                            + u25.CFrame.LookVector.X * a1 * 40 * shared.xTh)
                    dispatch = 44
                else
                    dispatch = if not shared.selected then 74 else 45
                end
            elseif dispatch < 49 then
                if dispatch < 47 then
                    dispatch = if dispatch < 46 then
                        if withinArea(u237) then 48 else 46
                    else
                        if withinArea(u254) then 48 else 47
                elseif dispatch < 48 then
                    dispatch = if not withinArea(u271) then 49 else 48
                else
                    shared.selected.Value = "Garage"
                    _G.in_garage_area = true
                    dispatch = 55
                end
            elseif dispatch < 51 then
                dispatch = if dispatch < 50 then
                    if withinArea(u288) then 51 else 50
                else
                    if not withinArea(u311) then 52 else 51
            elseif dispatch < 52 then
                shared.selected.Value = "Dealership"
                _G.in_garage_area = false
                dispatch = 55
            elseif dispatch < 53 then
                dispatch = if not withinArea(u334) then 54 else 53
            else
                shared.selected.Value = "Inspect"
                _G.in_garage_area = false
                dispatch = 55
            end
        elseif dispatch < 63 then
            if dispatch < 58 then
                if dispatch < 56 then
                    if dispatch < 55 then
                        shared.selected.Value = "None"
                        _G.in_garage_area = false
                        dispatch = 55
                    else
                        dispatch = if shared.selected.Value == "Inspect" then 58 else 56
                    end
                elseif dispatch < 57 then
                    dispatch = if not u60.Visible then 58 else 57
                else
                    u60.Visible = false
                    dispatch = 58
                end
            elseif dispatch < 60 then
                dispatch = if dispatch < 59 then
                    if u380 == shared.selected.Value then 73 else 59
                else
                    if shared.selected.Value ~= "Garage" then 61 else 60
            elseif dispatch < 61 then
                _G.upd_statcard(true, false)

                dispatch = 62
            elseif dispatch < 62 then
                _G.upd_statcard(false, true)

                dispatch = 62
            else
                decorshow.Visible = false
                dispatch = if not _G.current_decor_hl then 64 else 63
            end
        elseif dispatch < 67 then
            if not (dispatch < 65) then
                dispatch = if dispatch < 66 then
                    if not shared.selectedmoduletype then 73 else 66
                else
                    if shared.selectedmoduletype.Value ~= "Decor" then 73 else 67
            elseif dispatch < 64 then
                _G.current_decor_hl:Destroy()

                _G.current_decor_hl = nil
                dispatch = 64
            else
                dispatch = if shared.selected.Value ~= "Garage" then 73 else 65
            end
        elseif dispatch < 69 then
            if dispatch < 68 then
                v3 = workspace.VehiclesGarage:FindFirstChild((("Chassis%*"):format(LocalPlayer.Name)))
                decorshow.Visible = false
                dispatch = if not v3 then 73 else 68
            else
                dispatch = if not shared.cusOpened then 73 else 69
            end
        elseif dispatch < 73 then
            local dispatchExit = nil

            for k7, m in pairs(game.CollectionService:GetTagged("decor")) do
                local dispatch2 = 70

                while true do
                    if not (dispatch2 < 71) then
                        decorshow.Visible = true
                        dispatchExit = 73
                        break
                    end

                    if not m:IsDescendantOf(v3) then
                        break
                    else
                        dispatch2 = 71
                    end
                end

                if dispatchExit then
                    break
                end
            end

            dispatch = 73
        else
            if not (dispatch < 74) then
                return
            end

            u380 = shared.selected.Value
            dispatch = 74
        end
    end
end)

shared.inArea.Changed:Connect(function(a1) -- Line: 405
    print(a1)
end)