-- Script path: game:GetService("ReplicatedStorage").Storage2.Decors.Enphoso.glaggle
-- Decompile time: 2.26 ms

local SpringModule = require(game.ReplicatedStorage.SpringModule)
local Parent = script.Parent
local u11 = Parent:WaitForChild("silly ball")
local Part = Parent:WaitForChild("Part")
local u29 = CFrame.new(0, 1, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1)
local u30 = 0
local RunService = game:GetService("RunService")
local u36 = nil
local u40 = SpringModule.new(Vector3.new(0, 0, 0), (Vector3.new(0, 0, 0)))
u40.zeta = 0.5
u40.omega = 10
u40.pos = Part.Position
u36 = (RunService.Heartbeat:Connect(function(a1)
    -- Line: 21
    -- upvalues: Parent (val), u36 (ref), u30 (ref), u40 (val), Part (val), u11 (val), u29 (val)
    if not Parent:IsDescendantOf(game.Workspace) then
        u36:Disconnect()
        return
    end

    u30 = u30 - a1

    if u30 > 6.283185307179586 then
        u30 = u30 - 6.283185307179586
    end

    u40.target = Part.Position
    u40:update(a1)

    u11.CFrame = Part.CFrame * u29 * CFrame.new(u40.pos - Part.Position)
        * CFrame.new(0, math.sin(u30) / 3, 0)
end))

return {}