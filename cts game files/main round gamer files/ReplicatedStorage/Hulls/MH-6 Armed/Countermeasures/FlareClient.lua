-- Script path: game:GetService("ReplicatedStorage").Hulls["MH-6 Armed"].HullNode.Countermeasures.FlareClient
-- Decompile time: 12.44 ms

local RunService = game:GetService("RunService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Value = script:WaitForChild("ref").Value
local u20 = ReplicatedStorage:FindFirstChild("FlarePart")

ReplicatedStorage:WaitForChild("flare")

local u26 = RaycastParams.new()
u26.FilterType = Enum.RaycastFilterType.Exclude
u26.FilterDescendantsInstances = {workspace.Vehicles, workspace.Projectiles}

Value.DescendantAdded:Wait()
task.wait()

local function waitForParticlesAndDestroy(a1) -- Line: 26
    local Base = a1:FindFirstChild("Base")
    local Smoke = Base and Base:FindFirstChild("Smoke")

    if Smoke and Smoke:IsA("ParticleEmitter") then
        Smoke.Enabled = false
        task.delay(
            Smoke.Lifetime.Max,
            function() -- Line: 31; upvalues: a1 (val)
                a1:Destroy()
            end
        )

        return
    end

    a1:Destroy()
end

local function shellExplode(a1, a2, a3, a4, a5)
    -- Line: 39
    -- upvalues: u20 (val), RunService (val), waitForParticlesAndDestroy (val), u26 (val)
    local Brightness, ImageTransparency, Range, Size
    local u8 = u20:Clone()

    u8:SetAttribute("Temp", a5 and u8:GetAttribute("Temp") * a5 or u8:GetAttribute("Temp"))

    u8.Anchored = true
    u8.CanCollide = false
    u8.CanTouch = false
    u8.CanQuery = true
    u8.CollisionGroup = "10SMOKE"

    u8:AddTag("FlareObj")

    u8.Transparency = 1
    u8.Size = Vector3.new(1, 1, 1) * a3
    u8.CFrame = CFrame.lookAt(a1, a1 + a2.Unit)
    u8.Parent = workspace.Projectiles
    local BillboardGui = u8:FindFirstChildWhichIsA("BillboardGui", true)
    local ImageLabel = BillboardGui

    if ImageLabel then
        ImageLabel = BillboardGui:FindFirstChildWhichIsA("ImageLabel", true)
    end

    if not ImageLabel then
        ImageTransparency = 0
    else
        ImageTransparency = ImageLabel.ImageTransparency

        if not ImageTransparency then
            ImageTransparency = 0
        end
    end

    if not BillboardGui then
        Size = UDim2.new(0, 12, 0, 12)
    else
        Size = BillboardGui.Size

        if not Size then
            Size = UDim2.new(0, 12, 0, 12)
        end
    end

    local Magnitude = a2.Magnitude
    local PointLight = u8:FindFirstChild("PointLight")

    if not PointLight then
        Brightness = 0
    else
        Brightness = PointLight.Brightness

        if not Brightness then
            Brightness = 0
        end
    end

    if not PointLight then
        Range = 0
    else
        Range = PointLight.Range

        if not Range then
            Range = 0
        end
    end

    local u101 = a2
    local u103 = tick()
    local u104 = 0
    local u105 = 0.05
    local u106 = 1
    local u107 = 0
    local u108 = false
    local u109 = nil
    u109 = (RunService.Heartbeat:Connect(function(a1)
        -- Line: 73
        -- upvalues: u103 (val), a4 (val), u109 (ref), waitForParticlesAndDestroy (upval), u8 (val), u104 (ref)
        -- upvalues: u105 (ref), u106 (ref), ImageLabel (val), ImageTransparency (val), BillboardGui (val), Size (val)
        -- upvalues: PointLight (val), Brightness (val), Range (val), u108 (ref), u107 (ref), u101 (ref), u26 (upval)
        -- upvalues: Magnitude (val)
        local v1
        local v2 = tick() - u103

        if a4 <= v2 then
            u109:Disconnect()
            waitForParticlesAndDestroy(u8)

            return
        end

        v2 = math.clamp((math.exp(4 * (v2 / a4)) - 1) / 53.598150033144236, 0, 1)
        local v3 = 1 - v2
        u104 = u104 + a1

        if u105 <= u104 then
            u104 = 0
            u105 = math.random(3, 12) / 100
            u106 = 1 + (math.random() - 0.5) * 2 * v3
        end

        if ImageLabel then
            ImageLabel.ImageTransparency = math.clamp(ImageTransparency + (1 - ImageTransparency) * v2, 0, 1)
        end

        if BillboardGui then
            BillboardGui.Size = UDim2.new(Size.X.Scale * u106, Size.X.Offset * u106, Size.Y.Scale * u106, Size.Y.Offset * u106)
        end

        if PointLight then
            PointLight.Brightness = Brightness * u106 * v3
            PointLight.Range = Range * (u106 * 0.15 + 0.85) * v3
        end

        if u108 then
            return
        end

        u107 = u107 + a1
        u101 = u101 + (Vector3.new(0, -35, 0) - u101 * 0.3) * a1
        v2 = u101 * a1
        local v4 = workspace:Raycast(u8.Position, v2, u26)

        if not v4 then
            v1 = u8.Position + v2
        else
            u101 = (u101 - 2 * u101:Dot(v4.Normal) * v4.Normal) * 0.1
            v1 = v4.Position + v4.Normal * 0.1
            u108 = true
        end

        local Magnitude_2 = u101.Magnitude

        if not (Magnitude_2 > 0.01) then
            u8.Position = v1
            return
        end

        local v5 = math.clamp(Magnitude_2 / Magnitude, 0, 1) * 0.03 * v3
        u8.CFrame = (CFrame.lookAt(v1, v1 + u101 / Magnitude_2))
            * CFrame.Angles(math.sin(u107 * 2.3) * v5, math.sin(u107 * 12.1 + 1.4) * v5, 0)
    end))
end

local function launchFromPart(a1, a2) -- Line: 141; upvalues: Value (val), shellExplode (val)
    local Flare = a1:FindFirstChild("Flare") or a1:FindFirstChild("Chaff")

    if Flare and Flare:IsA("Attachment") then
        local Attribute = a1:GetAttribute("LaunchVelocity")
        local Attribute_2 = a1:GetAttribute("Size")
        local Attribute_3 = a1:GetAttribute("Duration")

        if Attribute and Attribute_2 and Attribute_3 then
            local AssemblyLinearVelocity = Value.PrimaryPart
                and Value.PrimaryPart.AssemblyLinearVelocity
                or Vector3.new(0, 0, 0)
            shellExplode(Flare.WorldPosition, (Flare.WorldCFrame * CFrame.Angles(0, -1.5707963267948966, 0)).LookVector * Attribute * 3.57 + AssemblyLinearVelocity * 1, Attribute_2, Attribute_3, a2)
        end
    end
end

local u42 = {}

for k, v in pairs(script.Parent:GetChildren()) do
    if v:IsA("BasePart") and v:GetAttribute("Amount") then
        local Attribute = v:GetAttribute("Amount")
        table.insert(
            u42,
            ((v:GetAttributeChangedSignal("Amount")):Connect(function()
                -- Line: 167
                -- upvalues: Attribute (ref), v (val), launchFromPart (val)
                local v1 = Attribute

                if v:GetAttribute("Amount") < v1 then
                    launchFromPart(v, v:GetAttribute("tempmult"))
                end

                Attribute = v:GetAttribute("Amount")
            end))
        )
    end
end

;(Value:GetAttributeChangedSignal("Dead")):Connect(function() -- Line: 181; upvalues: Value (val), u42 (val)
    if Value:GetAttribute("Dead") then
        for k, v in pairs(u42) do
            v:Disconnect()
        end
    end
end)