-- Script path: game:GetService("ReplicatedStorage").new_placeables.turret.TurretVisual
-- Decompile time: 7.23 ms

local RunService = game:GetService("RunService")
local Parent = script.Parent
local cat = Parent:WaitForChild("cat", 10)
local turretextra = Parent:WaitForChild("turretextra", 10)

if not turretextra then
    turretextra = Parent.PrimaryPart
end

local Target = Parent:WaitForChild("Target", 10)

if cat and turretextra and Target then
    local sound = cat:FindFirstChild("sound")
    local u34 = turretextra.CFrame:ToObjectSpace(cat.CFrame)
    local u35 = 0
    local u36 = 0
    local u37 = nil
    local u41 = setmetatable(
        {},
        {__mode = "k"}
    )

    local function aimPartOf(a1) -- Line: 26; upvalues: u41 (val)
        local v1 = u41[a1]

        if v1 and v1.Parent then
            return v1
        end

        local Hull = a1:FindFirstChild("Hull")
        local PrimaryPart = Hull and Hull:FindFirstChild("Bounding Box", true)

        if not PrimaryPart or not PrimaryPart:IsA("BasePart") then
            PrimaryPart = a1.PrimaryPart
        end

        u41[a1] = PrimaryPart

        return PrimaryPart
    end

    local u43 = nil
    u43 = (RunService.Heartbeat:Connect(function(a1)
        -- Line: 47
        -- upvalues: cat (val), turretextra (val), Parent (val), u43 (ref), sound (val), u34 (val), Target (val)
        -- upvalues: u41 (val), u37 (ref), u36 (ref), u35 (ref)
        if cat.Parent and turretextra.Parent and Parent.Parent then
            local v1, v2
            local v3 = turretextra.CFrame * u34
            local Value = Target.Value

            if not Value or not Value.Parent then
                v1 = nil
            else
                v2 = u41[Value]

                if not v2 or not v2.Parent then
                    local Hull = Value:FindFirstChild("Hull")
                    local PrimaryPart = Hull and Hull:FindFirstChild("Bounding Box", true)

                    if not PrimaryPart or not PrimaryPart:IsA("BasePart") then
                        PrimaryPart = Value.PrimaryPart
                    end

                    u41[Value] = PrimaryPart
                    v1 = PrimaryPart
                else
                    v1 = v2
                end

                if not v1 then
                    v1 = nil
                end
            end

            if not v1 then
                if sound and not sound.Playing then
                    sound:Play()
                end

                u36 = u36 + a1
                u35 = (u35 + 24 * a1) % 6.283185307179586
                cat.CFrame = (CFrame.new(v3.Position + Vector3.new(0, math.sin(u36 * 4.5 * 2 * 3.141592653589793) * 0.1, 0)))
                    * v3.Rotation
                    * CFrame.Angles(0, u35, 0)
                u37 = nil

                return
            end

            if sound and sound.Playing then
                sound:Stop()
            end

            local v4 = CFrame.lookAt(v3.Position, v1.Position)
            v2 = u37 and u37:Lerp(v4, 1 - (math.exp(-a1 * 12))) or v4
            cat.CFrame = v2

            return
        end

        u43:Disconnect()

        if sound then
            sound:Stop()
        end
    end))
end