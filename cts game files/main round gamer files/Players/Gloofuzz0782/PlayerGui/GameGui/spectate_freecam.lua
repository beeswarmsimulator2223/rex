-- Script path: game:GetService("Players").Gloofuzz0782.PlayerGui.GameGui.spectate_freecam
-- Decompile time: 11.85 ms

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Workspace = game:GetService("Workspace")
local LocalPlayer = Players.LocalPlayer

if not LocalPlayer then
    Players:GetPropertyChangedSignal("LocalPlayer"):Wait()

    LocalPlayer = Players.LocalPlayer
end

local CurrentCamera = Workspace.CurrentCamera
local Value = Enum.RenderPriority.Last.Value
local u33 = false
local u34 = nil
local u35 = nil
local u36 = Vector3.new(0, 0, 0)
local u37 = 0
local u38 = -0.2617993877991494
local u39 = 40
local u40 = nil
local u42 = Vector2.new()
local u44 = Vector2.new()
local u45 = false
local u46 = {}

local function isDragButton(a1) -- Line: 43
    local v1 = true

    if a1 ~= Enum.UserInputType.MouseButton1 then
        v1 = a1 == Enum.UserInputType.MouseButton2
    end

    return v1
end

local function anyMouseButtonDown() -- Line: 47; upvalues: UserInputService (val)
    return UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1)
        or UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton2)
end

local function getPlatform() -- Line: 52
    local LAST_INPUT = _G.LAST_INPUT

    if LAST_INPUT == Enum.UserInputType.Touch then
        return "mobile"
    end

    if LAST_INPUT == Enum.UserInputType.Gamepad1 then
        return "console"
    end

    return "pc"
end

local function resolveTarget(a1) -- Line: 62
    if a1 and a1.Parent then
        local Hull, HullNode, HullStr, v1

        if not a1:GetAttribute("heli") and not a1:GetAttribute("plane") then
            local Turret = a1:FindFirstChild("Turret")

            if Turret then
                local TurretStr = a1:FindFirstChild("TurretStr")
                local Model = TurretStr and Turret:FindFirstChild(TurretStr.Value)
                    or Turret:FindFirstChildWhichIsA("Model")

                if Model and Model.PrimaryPart then
                    return Model.PrimaryPart, (Vector3.new(0, 2, 0))
                end
            end

            Hull = a1:FindFirstChild("Hull")
            HullStr = a1:FindFirstChild("HullStr")

            if Hull and HullStr then
                v1 = Hull:FindFirstChild(HullStr.Value)

                if v1 then
                    if v1.PrimaryPart then
                        return v1.PrimaryPart, (Vector3.new(0, 0, 0))
                    end

                    for i, v in ipairs(v1:GetDescendants()) do
                        if v:IsA("BasePart") then
                            return v, (Vector3.new(0, 0, 0))
                        end
                    end
                end
            end

            HullNode = a1:FindFirstChild("HullNode")

            if HullNode and HullNode:IsA("BasePart") then
                return HullNode, (Vector3.new(0, 0, 0))
            end

            return a1.PrimaryPart, (Vector3.new(0, 0, 0))
        end

        if a1.PrimaryPart then
            return a1.PrimaryPart, (Vector3.new(0, 0, 0))
        end

        Hull = a1:FindFirstChild("Hull")
        HullStr = a1:FindFirstChild("HullStr")

        if Hull and HullStr then
            v1 = Hull:FindFirstChild(HullStr.Value)

            if v1 then
                if v1.PrimaryPart then
                    return v1.PrimaryPart, (Vector3.new(0, 0, 0))
                end

                for i2, i3 in ipairs(v1:GetDescendants()) do
                    if i3:IsA("BasePart") then
                        return i3, (Vector3.new(0, 0, 0))
                    end
                end
            end
        end

        HullNode = a1:FindFirstChild("HullNode")

        if HullNode and HullNode:IsA("BasePart") then
            return HullNode, (Vector3.new(0, 0, 0))
        end

        return a1.PrimaryPart, (Vector3.new(0, 0, 0))
    end

    return nil, (Vector3.new(0, 0, 0))
end

local function distanceFor(a1) -- Line: 108
    local success, err = pcall(function() -- Line: 109; upvalues: a1 (val)
        local HullStr = a1:FindFirstChild("HullStr")
        local Hull = HullStr and a1:FindFirstChild("Hull")
        local v1 = Hull and Hull:FindFirstChild(HullStr.Value)

        if v1 and v1:IsA("Model") then
            return v1:GetExtentsSize()
        end

        return a1:GetExtentsSize()
    end)

    if success and err then
        return (math.clamp(err.Magnitude * 1.15, 16, 220))
    end

    return 40
end

local function offsetFromAngles(a1, a2, a3) -- Line: 124
    return (CFrame.fromEulerAnglesYXZ(a2, a1, 0)) * Vector3.new(0, 0, a3)
end

local function step(a1)
    -- Line: 129
    -- upvalues: u33 (ref), u35 (ref), u44 (ref), u37 (ref), u38 (ref), u42 (ref), u36 (ref), u39 (ref)
    -- upvalues: CurrentCamera (ref)
    if not u33 then
        return
    end

    if u35 and u35.Parent then
        local LAST_INPUT = _G.LAST_INPUT

        if (if LAST_INPUT ~= Enum.UserInputType.Touch then
                if LAST_INPUT ~= Enum.UserInputType.Gamepad1 then "pc" else "console"
            else
                "mobile")
                == "console"
            and 0.16 < u44.Magnitude then
            u37 = u37 - u44.X * 2.4 * a1
            u38 = u38 + u44.Y * 2.4 * a1
        end

        if 0 < u42.Magnitude then
            u37 = u37 - u42.X * 0.006
            u38 = u38 - u42.Y * 0.006
            u42 = Vector2.new()
        end

        u38 = math.clamp(u38, -1.3962634015954636, 1.3962634015954636)
        local v1 = u35.Position + u36
        local v2 = u39
        local v3 = CFrame.lookAt(v1 + (CFrame.fromEulerAnglesYXZ(u38, u37, 0)) * Vector3.new(0, 0, v2), v1)
        CurrentCamera.CFrame = v3
        CurrentCamera.Focus = CFrame.new(v1)
    end
end

local u55 = nil
local u56 = nil

local function overLeaderboard(a1) -- Line: 163; upvalues: u55 (ref), LocalPlayer (ref), u56 (ref)
    if not u55 or not u55.Parent then
        local PlayerGui = LocalPlayer:FindFirstChild("PlayerGui")
        local v1 = PlayerGui and PlayerGui:FindFirstChild("GameGui")
        u55 = v1 and v1:FindFirstChild("leaderboard")
        u56 = u55 and u55:FindFirstChild("main")
    end

    if u55 and u55.Visible and u56 then
        local AbsolutePosition = u56.AbsolutePosition
        local AbsoluteSize = u56.AbsoluteSize
        local v2 = false

        if AbsolutePosition.X <= a1.X then
            v2 = false

            if a1.X <= AbsolutePosition.X + AbsoluteSize.X then
                v2 = false

                if AbsolutePosition.Y <= a1.Y then
                    v2 = a1.Y <= AbsolutePosition.Y + AbsoluteSize.Y
                end
            end
        end

        return v2
    end

    return false
end

local function setupInput()
    -- Line: 177
    -- upvalues: u42 (ref), u44 (ref), u45 (ref), u46 (val), UserInputService (val), overLeaderboard (val), u39 (ref)
    u42 = Vector2.new()
    u44 = Vector2.new()
    u45 = false
    u46[#u46 + 1] = (UserInputService.InputBegan:Connect(function(a1, a2)
        -- Line: 182
        -- upvalues: u45 (upval), UserInputService (upval)
        local UserInputType = a1.UserInputType
        local v1 = true

        if UserInputType ~= Enum.UserInputType.MouseButton1 then
            v1 = UserInputType == Enum.UserInputType.MouseButton2
        end

        if v1 and not a2 then
            u45 = true
            UserInputService.MouseBehavior = Enum.MouseBehavior.LockCurrentPosition
        end
    end))
    u46[#u46 + 1] = (UserInputService.InputEnded:Connect(function(a1)
        -- Line: 190
        -- upvalues: UserInputService (upval), u45 (upval)
        local UserInputType = a1.UserInputType
        local v1 = true

        if UserInputType ~= Enum.UserInputType.MouseButton1 then
            v1 = UserInputType == Enum.UserInputType.MouseButton2
        end

        if v1 then
            v1 = UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1)
                or UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton2)

            if not v1 then
                u45 = false
                UserInputService.MouseBehavior = Enum.MouseBehavior.Default
            end
        end
    end))
    u46[#u46 + 1] = (UserInputService.InputChanged:Connect(function(a1, a2)
        -- Line: 197
        -- upvalues: u45 (upval), u42 (upval), overLeaderboard (upval), u39 (upval), u44 (upval)
        local UserInputType = a1.UserInputType

        if UserInputType == Enum.UserInputType.MouseMovement then
            if not u45 then
                return
            end

            u42 = u42 + Vector2.new(a1.Delta.X, a1.Delta.Y)

            return
        end

        if UserInputType == Enum.UserInputType.Touch then
            if a2 then
                return
            end

            u42 = u42 + Vector2.new(a1.Delta.X, a1.Delta.Y)

            return
        end

        if UserInputType ~= Enum.UserInputType.MouseWheel then
            if a1.KeyCode == Enum.KeyCode.Thumbstick2 then
                u44 = Vector2.new(a1.Position.X, a1.Position.Y)
            end

            return
        end

        if not a2 and not shared.overMap and not overLeaderboard(a1.Position) then
            u39 = math.clamp(u39 * (1 - a1.Position.Z * 0.1), 16, 220)
        end
    end))
end

local function teardownInput()
    -- Line: 219
    -- upvalues: u46 (val), u42 (ref), u44 (ref), u45 (ref), UserInputService (val)
    for i, v in ipairs(u46) do
        v:Disconnect()
    end

    table.clear(u46)

    u42 = Vector2.new()
    u44 = Vector2.new()
    u45 = false
    UserInputService.MouseBehavior = Enum.MouseBehavior.Default
end

local u61 = {}

function u61.SetTarget(a1) -- Line: 233; upvalues: u34 (ref), u35 (ref), u36 (ref), resolveTarget (val), u39 (ref)
    u34 = a1
    local v1, v2 = resolveTarget(a1)
    u35 = v1
    u36 = v2

    if a1 then
        local success, err = pcall(function() -- Line: 109; upvalues: a1 (val)
            local HullStr = a1:FindFirstChild("HullStr")
            local Hull = HullStr and a1:FindFirstChild("Hull")
            local v1 = Hull and Hull:FindFirstChild(HullStr.Value)

            if v1 and v1:IsA("Model") then
                return v1:GetExtentsSize()
            end

            return a1:GetExtentsSize()
        end)
        u39 = if not success or not err then
            40
        else
            math.clamp(err.Magnitude * 1.15, 16, 220)
    end
end

function u61.Start(a1)
    -- Line: 241
    -- upvalues: CurrentCamera (ref), Workspace (val), u33 (ref), u61 (val), u40 (ref), u38 (ref), u35 (ref), u37 (ref)
    -- upvalues: setupInput (val), RunService (val), Value (val), step (val)
    CurrentCamera = Workspace.CurrentCamera

    if u33 then
        u61.SetTarget(a1)
        return
    end

    u33 = true
    u40 = CurrentCamera.CameraType
    CurrentCamera.CameraType = Enum.CameraType.Scriptable

    u61.SetTarget(a1)

    u38 = -0.2617993877991494

    if u35 then
        u37 = math.rad(u35.Orientation.Y)
    end

    setupInput()
    RunService:BindToRenderStep("SpectateCam", Value, step)
end

function u61.Stop()
    -- Line: 263
    -- upvalues: u33 (ref), RunService (val), teardownInput (val), u34 (ref), u35 (ref), u36 (ref), CurrentCamera (ref)
    -- upvalues: u40 (ref)
    if not u33 then
        return
    end

    u33 = false
    RunService:UnbindFromRenderStep("SpectateCam")
    teardownInput()

    u34 = nil
    u35 = nil
    u36 = Vector3.new(0, 0, 0)

    if CurrentCamera and u40 ~= nil then
        CurrentCamera.CameraType = u40
    end

    u40 = nil
end

function u61.IsActive() -- Line: 282; upvalues: u33 (ref)
    return u33
end

_G.Spectate = u61

;(Workspace:GetPropertyChangedSignal("CurrentCamera")):Connect(function()
    -- Line: 288
    -- upvalues: CurrentCamera (ref), Workspace (val), u33 (ref)
    CurrentCamera = Workspace.CurrentCamera or CurrentCamera

    if u33 and CurrentCamera then
        CurrentCamera.CameraType = Enum.CameraType.Scriptable
    end
end)