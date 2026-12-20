-- Script path: game:GetService("ReplicatedStorage").VehicleModuleScripts.FCS.Yoyota.Compass.CompassHandler
-- Decompile time: 5.83 ms

local RunService = game:GetService("RunService")
task.wait(0.3)

local LocalPlayer = game.Players.LocalPlayer
local CurrentCamera = workspace.CurrentCamera
local Parent = script.Parent
local u15 = 0
local u16 = {
    [Parent.N] = -3.141592653589793,
    [Parent.NE] = -2.356194490192345,
    [Parent.E] = -1.5707963267948966,
    [Parent.SE] = -0.7853981633974483,
    [Parent.S] = 0,
    [Parent.SW] = 0.7853981633974483,
    [Parent.W] = 1.5707963267948966,
    [Parent.NW] = 2.356194490192345,
}

local function restrictAngle(a1) -- Line: 24
    if a1 < -3.141592653589793 then
        return a1 + 6.283185307179586
    end

    if a1 > 3.141592653589793 then
        return a1 - 6.283185307179586
    end

    return a1
end

local function updateUnits(a1, a2) -- Line: 34; upvalues: u15 (ref), u16 (val)
    local new, v1, v2, v3, v4
    local v5 = a1 - u15
    local v6 = if not (v5 < -3.141592653589793) then
        if not (v5 > 3.141592653589793) then v5 else v5 - 6.283185307179586
    else
        v5 + 6.283185307179586
    v5 = u15 + v6 * a2 * 10
    u15 = if not (v5 < -3.141592653589793) then
        if not (v5 > 3.141592653589793) then v5 else v5 - 6.283185307179586
    else
        v5 + 6.283185307179586

    for k, v in pairs(u16) do
        v3 = v1 - v
        v3 = math.sin(if not (v3 < -3.141592653589793) then if not (v3 > 3.141592653589793) then v3 else v3 - 6.283185307179586 else v3 + 6.283185307179586)

        if not (v3 > 0) then
            k.Visible = false
        else
            v6 = math.cos(v2)
            k.Visible = true
            new = UDim2.new
            v4 = v6 * 0.6 + 0.5
            k.Position = new(v4, k.Position.X.Offset, 0, 3)
        end
    end
end

RunService.Heartbeat:Connect(function(a1) -- Line: 51; upvalues: CurrentCamera (val), updateUnits (val)
    local LookVector = CurrentCamera.CFrame.LookVector
    local Unit = Vector3.new(LookVector.X, 0, LookVector.Z).Unit

    updateUnits(math.atan2(Unit.Z, Unit.X), a1)
end)