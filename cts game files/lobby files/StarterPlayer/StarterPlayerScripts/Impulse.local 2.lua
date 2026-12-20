-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts["Impulse.local 2"]
-- Decompile time: 2.43 ms

game:GetService("PhysicsService")

local function makePart(a1) -- Line: 3
    local v1 = Instance.new("Part", workspace.Projectiles)
    v1.Anchored = true
    v1.CollisionGroup = "1IGNORED"
    v1.Size = Vector3.new(1, 1, 1)
    v1.Color = Color3.new(1, 0, 0)
    v1.Position = a1

    return v1
end

local function makeAlignP(a1, a2) -- Line: 13
    local HullNode = a1 and a1:FindFirstChild("HullNode")
    local VectorForceRecoil = HullNode and HullNode:FindFirstChild("VectorForceRecoil")

    if not VectorForceRecoil then
        return nil, nil
    end

    local v1 = Instance.new("AlignPosition", HullNode)
    v1.Attachment0 = VectorForceRecoil
    local v2 = Instance.new("Attachment", workspace.Terrain)
    v2.Position = HullNode.Position
    v1.Attachment1 = v2
    v1.MaxForce = a2.Magnitude * 10

    return v1, v2
end

game.ReplicatedStorage.Impulse.OnClientEvent:Connect(function(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10)
    -- Line: 29
    -- upvalues: makeAlignP (val)
    local v1

    if a1 ~= "destruc" then
        if a1 == "obj" and a2 and not a2:GetAttribute("heli") and not a2:GetAttribute("plane") then
            task.spawn(function() -- Line: 46; upvalues: makeAlignP (upval), a2 (val), a3 (val)
                local v1, v2 = makeAlignP(a2, a3)

                if not v1 then
                    return nil
                end

                shared.DestroTorque = 0.03
                wait(0.1)

                shared.DestroTorque = 1
                v1:Destroy()
                v2:Destroy()

                return nil
            end)
        end

        return
    end

    if a3 ~= "HE" and a3 ~= "HESH" then
        v1 = 1

        if a3 == "APFSDS" or a3 == "APDS" or a3 == "ATGM" then
            v1 = 0.1
        elseif a3 == "HEAT" then
            v1 = 0.4
        end

        local v2 = a9 * a8 * 500 * v1

        return
    end

    v1 = a7 * a8 * 100
        * (1 - (math.clamp((a5 - a6).Magnitude, 0, a8) / a8) ^ 0.3333333333333333)
        * a10
end)