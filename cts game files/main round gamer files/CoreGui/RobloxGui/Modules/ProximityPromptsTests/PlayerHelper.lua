-- Script path: game:GetService("CoreGui").RobloxGui.Modules.ProximityPromptsTests.PlayerHelper
-- Decompile time: 7.13 ms

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local GuiService = game:GetService("GuiService")
local u15 = {
    initStarted = false,
    TestModel = nil,
    hrp = nil,
    humanoid = nil,
    player = nil,
}

function u15.Init() -- Line: 15; upvalues: u15 (val), Players (val), RunService (val)
    if u15.initStarted then
        return
    end

    u15.initStarted = true
    local u9 = u15.WaitForExpression(
        function() -- Line: 23; upvalues: Players (upval)
            return Players.LocalPlayer
        end,
        10,
        "Players.LocalPlayer not found"
    )
    u15.player = u9

    if u9.Character == nil and RunService:IsServer() then
        u9:LoadCharacterAsync()
    end

    u15.WaitForExpression(
        function() -- Line: 33; upvalues: u9 (val)
            return u9.Character
        end,
        10,
        "LocalPlayer.Character not found"
    )

    u15.hrp = u9.Character:WaitForChild("HumanoidRootPart")
    u15.humanoid = u9.Character:WaitForChild("Humanoid")

    if u15.TestModel == nil then
        u15.TestModel = Instance.new("Model")
        u15.TestModel.Name = "_TestContainer"
        u15.TestModel.Parent = workspace
    end

    u15.PlayerGui = Players.LocalPlayer:WaitForChild("PlayerGui")
end

function u15.AddInstance(a1) -- Line: 50; upvalues: u15 (val)
    local v1 = Instance.new(a1)
    v1.Parent = u15.TestModel

    return v1
end

function u15.CleanUpAfterTest() -- Line: 57; upvalues: u15 (val)
    u15.TestModel:ClearAllChildren()
end

function u15.SetCameraFOV(a1) -- Line: 61
    workspace.CurrentCamera.FieldOfView = a1
end

function u15.IsPartOnscreen(a1) -- Line: 65
    local v1
    _, v1 = workspace.CurrentCamera:WorldToViewportPoint(a1.Position)

    return v1
end

function u15.GetPartViewportPixelPosition(a1) -- Line: 71
    local v1 = workspace.CurrentCamera:WorldToViewportPoint(a1.Position)
    return Vector2.new(v1.x, v1.y)
end

function u15.MovePlayerToPosition(a1) -- Line: 78; upvalues: u15 (val)
    if u15.hrp ~= nil then
        local v1 = CFrame.new() + a1
            + Vector3.new(0, 1 + u15.humanoid.HipHeight, 0)
        u15.hrp.CFrame = v1
    end
end

function u15.SetPlayerCamera(a1, a2) -- Line: 87; upvalues: u15 (val)
    local Head = u15.player.Character:WaitForChild("Head", 10)
    local v1 = (CFrame.new(Vector3.new(), a1)) + Head.Position - a2 * a1.Unit
    local CurrentCamera = workspace.CurrentCamera
    CurrentCamera.CameraType = Enum.CameraType.Scriptable
    CurrentCamera.CFrame = v1
end

function u15.WaitNFrames(a1) -- Line: 98; upvalues: RunService (val)
    for i = 1, a1 do
        RunService.RenderStepped:Wait()
    end
end

function u15.WaitWallTime(a1) -- Line: 107; upvalues: u15 (val)
    local v1
    local v2 = tick()

    if not (a1 > 2) then
        v1 = a1
    else
        warn("Requested wait time too long, waiting 2s")

        v1 = 2
    end

    while not (v1 < tick() - v2) do
        u15.WaitNFrames(1)
    end
end

function u15.WaitGameTime(a1) -- Line: 125; upvalues: RunService (val)
    local v1, v2
    local v3 = RunService.Stepped:Wait()
    local v4 = v3

    while v4 - v3 < a1 do
        v1, v2 = RunService.Stepped:Wait()
        v4 = v1
    end
end

function u15.WaitForExpression(a1, a2, a3) -- Line: 134; upvalues: u15 (val)
    local v1 = tick()
    local v2 = a1()

    while not v2 do
        if not (tick() - v1 < a2) then
            break
        end

        u15.WaitNFrames(1)

        v2 = a1()
    end

    if not v2 then
        error(a3)
    end

    return v2
end

function u15.GetCornersOfBillboardGui(a1) -- Line: 152; upvalues: u15 (val), GuiService (val)
    local v1 = u15.GetPartViewportPixelPosition(a1.Adornee)
    local v2 = Vector2.new(a1.SizeOffset.x * a1.AbsoluteSize.x, a1.SizeOffset.y * a1.AbsoluteSize.y)
    local v3 = v1 - GuiService:GetGuiInset() + v2
    local AbsoluteSize = a1.AbsoluteSize

    return {
        center = v3,
        topLeft = v3 - AbsoluteSize / 2 + Vector2.new(1, 1),
        topRight = v3 + Vector2.new(AbsoluteSize.x / 2 - 1, -AbsoluteSize.y / 2 + 1),
        bottomRight = v3 + Vector2.new(AbsoluteSize.x / 2 - 1, AbsoluteSize.y / 2 - 1),
        bottomLeft = v3 + Vector2.new(-AbsoluteSize.x / 2 + 1, AbsoluteSize.y / 2 - 1),
    }
end

return u15