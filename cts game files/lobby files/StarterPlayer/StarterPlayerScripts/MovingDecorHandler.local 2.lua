-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts["MovingDecorHandler.local 2"]
-- Decompile time: 4.57 ms

repeat
    task.wait()
until shared.GlobalShadows

repeat
    task.wait()
until shared.TankDetailShadows

repeat
    task.wait()
until shared.MapLights

repeat
    task.wait()
until shared.GunfireLights

repeat
    task.wait()
until shared.ImpactLight

repeat
    task.wait()
until shared.DeathLight

repeat
    task.wait()
until shared.DeathShadow

repeat
    task.wait()
until shared.GunfireParticles

local function restoreLayout(a1) -- Line: 15
    local Attribute = a1:GetAttribute("OriginalOffset")

    if typeof(Attribute) ~= "CFrame" then
        return
    end

    local v1 = os.clock()

    while a1:GetAttribute("DecorRestStored") ~= true do
        if a1.Parent and not (2 < os.clock() - v1) then
            task.wait()
            continue
        end

        return
    end

    local Parent = a1.Parent and a1.Parent:FindFirstChild("Turret")
    local FollowHz = Parent and Parent:FindFirstChild("FollowHz")

    if FollowHz and FollowHz:IsA("BasePart") then
        local v2
        v1 = FollowHz.CFrame * Attribute
        local v3 = {}
        local v4 = {}

        for i, j in a1:GetDescendants() do
            v2 = j:GetAttribute("DecorRest")

            if typeof(v2) == "CFrame" then
                if j:IsA("BasePart") then
                    v3[#v3 + 1] = j
                    v4[#v4 + 1] = v1 * v2
                elseif j:IsA("Model") and not j.PrimaryPart then
                    j.WorldPivot = v1 * v2
                end
            end
        end

        if not a1.PrimaryPart then
            a1.WorldPivot = v1
        end

        workspace:BulkMoveTo(v3, v4, Enum.BulkMoveMode.FireCFrameChanged)
    end
end

;(game.ReplicatedStorage:WaitForChild("LocalDecor")).OnClientEvent:Connect(function(a1)
    -- Line: 51
    -- upvalues: restoreLayout (val)
    if typeof(a1) == "Instance" and a1:IsA("ModuleScript") then
        task.spawn(function() -- Line: 55; upvalues: a1 (val), restoreLayout (upval)
            local Parent = a1.Parent

            if Parent and Parent:IsA("Model") then
                restoreLayout(Parent)

                if not Parent:IsDescendantOf(workspace) then
                    return
                end
            end

            require(a1)
        end)
    end
end)