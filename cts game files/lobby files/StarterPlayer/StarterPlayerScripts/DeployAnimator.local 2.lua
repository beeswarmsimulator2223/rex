-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts["DeployAnimator.local 2"]
-- Decompile time: 10.27 ms

local RunService = game:GetService("RunService")
local _workspace = workspace

local function easedProgress(a1, a2, a3) -- Line: 6
    local v1
    local v2 = math.clamp(a2, 0, 1)
    local v3 = math.clamp(a3, 0, 1)

    if v2 <= 0 and v3 <= 0 then
        return a1
    end

    if 1 < v2 + v3 then
        v1 = 1 / (v2 + v3)
        v2 = v2 * v1
        v3 = v3 * v1
    end

    v1 = 1 / (1 - v2 / 2 - v3 / 2)

    if v2 > 0 and a1 <= v2 then
        return v1 * a1 * a1 / (2 * v2)
    end

    if v3 > 0 and 1 - v3 <= a1 then
        local v4 = a1 - (1 - v3)
        return v1 * (v2 / 2 + (1 - v3 - v2)) + v1 * (v4 - v4 * v4 / (2 * v3))
    end

    return v1 * (v2 / 2 + (a1 - v2))
end

local u7 = {}

local function gatherParts(a1) -- Line: 30
    local v1 = {}
    local v2 = nil

    for i, v in ipairs(a1:GetDescendants()) do
        if v:IsA("BasePart") and v.Name == "SpeedControlled" then
            table.insert(v1, v)

            v2 = v2 or v
        end
    end

    return v1, v2
end

local function register(a1) -- Line: 41; upvalues: u7 (val), gatherParts (val)
    if u7[a1] then
        return
    end

    local v1, v2 = gatherParts(a1)
    local u7_2 = {t = 0, parts = v1, ref = v2}
    u7_2.conns = {}
    u7[a1] = u7_2

    table.insert(
        u7_2.conns,
        (a1.DescendantAdded:Connect(function(a1) -- Line: 47; upvalues: u7_2 (val)
            if a1:IsA("BasePart") and a1.Name == "SpeedControlled" then
                table.insert(u7_2.parts, a1)

                u7_2.ref = u7_2.ref or a1
            end
        end))
    )
end

local function deregister(a1) -- Line: 55; upvalues: u7 (val)
    local v1 = u7[a1]

    if not v1 then
        return
    end

    for i, v in ipairs(v1.conns) do
        v:Disconnect()
    end

    u7[a1] = nil
end

for i, v in ipairs(_workspace:GetDescendants()) do
    if v:IsA("Folder") and v.Name == "Deploy" then
        register(v)
    end
end

_workspace.DescendantAdded:Connect(function(a1) -- Line: 65; upvalues: register (val)
    if a1:IsA("Folder") and a1.Name == "Deploy" then
        register(a1)
    end
end)

_workspace.DescendantRemoving:Connect(function(a1) -- Line: 68; upvalues: u7 (val)
    if u7[a1] then
        local v1 = u7[a1]

        if not v1 then
            return
        end

        for i, v in ipairs(v1.conns) do
            v:Disconnect()
        end

        u7[a1] = nil
    end
end)

RunService.Heartbeat:Connect(function(a1) -- Line: 72; upvalues: u7 (val), gatherParts (val), easedProgress (val)
    local Attribute, Attribute_2, Attribute_3, Magnitude, ref, t, v1, v2, v3, v4, v5, v6, v7, v8

    for k, v in pairs(u7) do
        if k.Parent then
            ref = v.ref

            if not ref or not ref.Parent then
                v6, v7 = gatherParts(k)
                v.parts = v6
                v.ref = v7
                ref = v.ref
            end

            if ref then
                v6 = k:GetAttribute("DeactivateAboveKPH") or 0
                Magnitude = ref.AssemblyLinearVelocity.Magnitude
                v8 = 0

                for i, i2 in ipairs(v.parts) do
                    Attribute_3 = i2:GetAttribute("EndTime")

                    if Attribute_3 and v8 < Attribute_3 then
                        v8 = Attribute_3
                    end
                end

                if k:GetAttribute("StowOnReload") ~= true or k:GetAttribute("Reloading") ~= true then
                    Attribute = k:GetAttribute("DeployThing")
                    Attribute_2 = k:GetAttribute("DeployRadar")
                    v1 = if Attribute ~= nil then
                        if not Attribute then -1 else 1
                    else
                        if Attribute_2 == nil then
                            if not (v6 < Magnitude) then 1 else -1
                        else
                            if not Attribute_2 then -1 else 1
                else
                    v1 = -1
                end

                v2 = v.t + v1 * a1
                v.t = math.clamp(v2, 0, v8)
                t = v.t
                v7 = v8 <= v.t

                if v7 ~= v.deployedFlag then
                    v.deployedFlag = v7
                    k:SetAttribute("FullyDeployed", v7)
                end

                v7 = v.t <= 0

                if v7 ~= v.stowedFlag then
                    v.stowedFlag = v7
                    k:SetAttribute("FullyStowed", v7)
                end

                for i3, j in ipairs(v.parts) do
                    v7 = j:FindFirstChild("DeployMotor")

                    if v7 and v7:IsA("Motor6D") then
                        v6 = j:GetAttribute("StartTime") or 0
                        v3 = j:GetAttribute("EndTime") or v8
                        v4 = j:GetAttribute("TargetAngle") or 0
                        v7.Transform = CFrame.Angles(math.rad(if v3 <= v6 then v3 <= t and v4 or 0 else if t <= v6 then 0 else if not (v3 <= t) then v4 * easedProgress((t - v6) / (v3 - v6), j:GetAttribute("SmoothStart") or 0, j:GetAttribute("SmoothEnd") or 0) else v4), 0, 0)
                    end
                end
            end
        else
            v5 = u7[k]

            if v5 then
                for i4, k2 in ipairs(v5.conns) do
                    k2:Disconnect()
                end

                u7[k] = nil
            end
        end
    end
end)