-- Script path: game:GetService("Players").Gloofuzz0782.PlayerGui.GameGui.newsettings.settingshandler.WindLines
-- Decompile time: 4.99 ms

local RunService = game:GetService("RunService")
local Terrain = workspace:FindFirstChildOfClass("Terrain")
local u10 = {}
local u11 = {}
u11.UpdateQueue = table.create(10)

function u11.Init(a1, a2) -- Line: 11; upvalues: u11 (val), RunService (val)
    u11.Lifetime = a2.Lifetime or 3
    u11.Direction = a2.Direction or Vector3.new(1, 0, 0)
    u11.Speed = a2.Speed or 6

    if u11.UpdateConnection then
        u11.UpdateConnection:Disconnect()

        u11.UpdateConnection = nil
    end

    for i, v in ipairs(u11.UpdateQueue) do
        v.Attachment0:Destroy()
        v.Attachment1:Destroy()
        v.Trail:Destroy()
    end

    table.clear(u11.UpdateQueue)

    u11.LastSpawned = os.clock()
    local u43 = 1 / (a2.SpawnRate or 25)
    u11.UpdateConnection = RunService.Heartbeat:Connect(function() -- Line: 32; upvalues: u11 (upval), u43 (val)
        local Position, v1, v2
        local v3 = os.clock()

        if u43 < v3 - u11.LastSpawned then
            u11:Create()

            u11.LastSpawned = v3
        end

        debug.profilebegin("Wind Lines")

        for i, v in ipairs(u11.UpdateQueue) do
            v1 = v3 - v.StartClock

            if not (v.Lifetime <= v1) then
                v.Trail.MaxLength = 20 - 20 * (v1 / v.Lifetime)
                v2 = (v3 + v.Seed) * (v.Speed * 0.2)
                Position = v.Position
                v.Attachment0.WorldPosition = ((CFrame.new(Position, Position + v.Direction)) * (CFrame.new(0, 0, v.Speed * -v1))).Position
                    + Vector3.new(math.sin(v2) * 0.5, math.sin(v2) * 0.8, (math.sin(v2)) * 0.5)
                v.Attachment1.WorldPosition = v.Attachment0.WorldPosition
                    + Vector3.new(0, 0.10000000149011612, 0)
            else
                v.Attachment0:Destroy()
                v.Attachment1:Destroy()
                v.Trail:Destroy()

                v2 = #u11.UpdateQueue
                u11.UpdateQueue[i] = u11.UpdateQueue[v2]
                u11.UpdateQueue[v2] = nil
            end
        end

        debug.profileend()
    end)
end

function u11.Cleanup(a1) -- Line: 73; upvalues: u11 (val)
    if u11.UpdateConnection then
        u11.UpdateConnection:Disconnect()

        u11.UpdateConnection = nil
    end

    for i, v in ipairs(u11.UpdateQueue) do
        v.Attachment0:Destroy()
        v.Attachment1:Destroy()
        v.Trail:Destroy()
    end

    table.clear(u11.UpdateQueue)
end

function u11.Create(a1, a2) -- Line: 89; upvalues: u10 (val), u11 (val), Terrain (val)
    debug.profilebegin("Add Wind Line")

    local v1 = a2 or u10
    local Lifetime = v1.Lifetime or u11.Lifetime
    local Position = v1.Position
        or workspace.CurrentCamera.CFrame
            * CFrame.Angles(math.rad((math.random(-30, 70))), math.rad((math.random(-80, 80))), 0)
            * CFrame.new(0, 0, math.random(200, 600) * -0.1).Position
    local Direction = v1.Direction or u11.Direction
    local Speed = v1.Speed or u11.Speed

    if Speed <= 0 then
        return
    end

    local Attachment = Instance.new("Attachment")
    local Attachment_2 = Instance.new("Attachment")
    local Trail = Instance.new("Trail")
    Trail.Attachment0 = Attachment
    Trail.Attachment1 = Attachment_2
    Trail.WidthScale = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0),
        NumberSequenceKeypoint.new(0.2, 0.3),
        NumberSequenceKeypoint.new(0.8, 0.3),
        (NumberSequenceKeypoint.new(1, 0)),
    })
    Trail.Transparency = NumberSequence.new(0.7)
    Trail.FaceCamera = true
    Trail.Parent = Attachment
    Attachment.WorldPosition = Position
    Attachment_2.WorldPosition = Position + Vector3.new(0, 0.10000000149011612, 0)
    local v2 = {
        Attachment0 = Attachment,
        Attachment1 = Attachment_2,
        Trail = Trail,
        Lifetime = Lifetime + math.random(-10, 10) * 0.1,
        Position = Position,
        Direction = Direction,
        Speed = Speed + math.random(-10, 10) * 0.1,
        StartClock = os.clock(),
        Seed = math.random(1, 1000) * 0.1,
    }
    u11.UpdateQueue[#u11.UpdateQueue + 1] = v2
    Attachment.Parent = Terrain
    Attachment_2.Parent = Terrain

    debug.profileend()
end

return u11