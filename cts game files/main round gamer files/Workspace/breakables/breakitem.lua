-- Script path: game:GetService("Workspace").breakables.breakitem
-- Decompile time: 12.61 ms

local Parent = script.Parent
game:GetService("TweenService")
TweenInfo.new(0.5, Enum.EasingStyle.Circular, Enum.EasingDirection.Out)

local breakrep = game.ReplicatedStorage:WaitForChild("breakrep")
local u18 = {}

local function protected(a1) -- Line: 11
    return a1:GetAttribute("QPlatGod")
        or workspace:GetAttribute("custom_unbreakable") and a1:FindFirstChild("creator")
end

function breakthing(a1) -- Line: 15; upvalues: u18 (val), breakrep (val)
    if not a1:IsA("Model") then
        return
    end

    local PrimaryPart = a1.PrimaryPart
    PrimaryPart.Touched:Connect(function(a1_2)
        -- Line: 21
        -- upvalues: a1 (val), u18 (upval), breakrep (upval), PrimaryPart (val)
        if not a1:GetAttribute("ignore")
            and not a1:GetAttribute("QPlatGod")
            and (not workspace:GetAttribute("custom_unbreakable") or not a1:FindFirstChild("creator")) then
            local hb

            if not a1:GetAttribute("broken")
                and a1_2:IsDescendantOf(workspace.Vehicles)
                and (math.abs(a1_2.AssemblyLinearVelocity.Magnitude)) < 35.699999999999996 then
                if u18[a1] and not (1 < tick() - u18[a1]) then
                    if not a1:GetAttribute("broken")
                        and a1_2:IsDescendantOf(workspace.Vehicles)
                        and 35.699999999999996 <= (math.abs(a1_2.AssemblyLinearVelocity.Magnitude)) then
                        if u18[a1] then
                            u18[a1] = nil
                        end

                        a1:SetAttribute("broken", true)

                        PrimaryPart.CanCollide = false
                        PrimaryPart.CanQuery = false
                        PrimaryPart.Transparency = 1

                        if a1:FindFirstChild("hb", true) then
                            hb = a1:FindFirstChild("hb", true)
                            hb.Visible = false
                        end

                        for k in pairs(a1:GetChildren()) do
                            for k2, v in pairs(PrimaryPart:GetChildren()) do
                                if v:IsA("BasePart") then
                                    v.Transparency = 0
                                    v.Anchored = false
                                    v.CanCollide = true
                                end
                            end
                        end

                        breakrep:FireServer(a1)
                    end

                    return
                end

                u18[a1] = (tick())
                breakrep:FireServer(a1, nil, (math.abs(a1_2.AssemblyLinearVelocity.Magnitude)))

                return
            end

            if not a1:GetAttribute("broken")
                and a1_2:IsDescendantOf(workspace.Vehicles)
                and 35.699999999999996 <= (math.abs(a1_2.AssemblyLinearVelocity.Magnitude)) then
                if u18[a1] then
                    u18[a1] = nil
                end

                a1:SetAttribute("broken", true)

                PrimaryPart.CanCollide = false
                PrimaryPart.CanQuery = false
                PrimaryPart.Transparency = 1

                if a1:FindFirstChild("hb", true) then
                    hb = a1:FindFirstChild("hb", true)
                    hb.Visible = false
                end

                for k3 in pairs(a1:GetChildren()) do
                    for k4, i in pairs(PrimaryPart:GetChildren()) do
                        if i:IsA("BasePart") then
                            i.Transparency = 0
                            i.Anchored = false
                            i.CanCollide = true
                        end
                    end
                end

                breakrep:FireServer(a1)
            end
        end
    end)
end

for k, v in pairs(Parent:GetChildren()) do
    breakthing(v)
end

Parent.ChildAdded:Connect(function(a1) -- Line: 62
    task.wait(1)

    if a1.PrimaryPart then
        breakthing(a1)
    end
end)