-- Script path: game:GetService("ReplicatedStorage").DamageSim.HitCam
-- Decompile time: 4.47 ms

local LocalPlayer = game:GetService("Players").LocalPlayer
game:GetService("RunService")

local v1 = {}
local Debris = game:GetService("Debris")

function v1.HitCam(a1) -- Line: 7; upvalues: Debris (val)
    local Attribute_2, handleFire
    shared.increment = 0
    local u121 = {}
    local v1 = {}
    local v2 = {}
    shared.countDown = 7
    local inspectmodel = _G.inspectmodel
    local _next = next
    local Descendants, Descendants_2 = inspectmodel:GetDescendants()

    for k, v in _next, Descendants, Descendants_2 do
        if v:IsA("BasePart") then
            if v:GetAttribute("Health") and not v:GetAttribute("TotalHealth") then
                Attribute_2 = v:GetAttribute("Health")
                v:SetAttribute("TotalHealth", Attribute_2)
            end

            if v:GetAttribute("TotalHealth") then
                table.insert(v1, v)
            end
        end

        local function createPart(a1, a2) -- Line: 26; upvalues: Debris (upval)
            local v1 = Instance.new("Part", a1)
            v1.Shape = Enum.PartType.Ball
            v1.Position = a2.Position
            v1.Anchored = true
            v1.Material = Enum.Material.Neon
            v1.Color = Color3.new(1, 0.5, 0)
            v1.Size = Vector3.new(1, 1, 1)
            local TweenService = game:GetService("TweenService")

            TweenService:Create(
                v1,
                TweenInfo.new(0.8, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0),
                {Size = Vector3.new(7, 7, 7)}
            ):Play()

            TweenService:Create(
                v1,
                TweenInfo.new(0.8, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0),
                {Transparency = 1}
            ):Play()

            Debris:AddItem(v1, 0.8)
        end

        function handleFire(a1, a2) -- Line: 40; upvalues: u121 (val), createPart (val)
            task.defer(function() -- Line: 41; upvalues: a1 (val), u121 (upval), createPart (upval), a2 (val)
                while a1:GetAttribute("Fire") == 1 do
                    table.find(u121, a1.Name)

                    task.defer(function() -- Line: 44; upvalues: createPart (upval), a2 (upval), a1 (upval)
                        createPart(a2, a1)
                    end)

                    task.Zwait(0.3)
                end
            end)
        end
    end

    local _next_2 = next
    local Descendants_3, Descendants_4 = workspace.VehiclesSim["Chassis" .. tostring((a1:GetAttribute("Owner")))]:GetDescendants()

    for k2, i in _next_2, Descendants_3, Descendants_4 do
        if i:IsA("BasePart") then
            if i:GetAttribute("TotalHealth") then
                table.insert(v2, i)
            end

            i.Anchored = true
        end
    end

    table.sort(
        v1,
        function(a1, a2) -- Line: 63
            return (a1:GetAttribute("PartRef")) < a2:GetAttribute("PartRef")
        end
    )

    table.sort(
        v2,
        function(a1, a2) -- Line: 66
            return (a1:GetAttribute("PartRef")) < a2:GetAttribute("PartRef")
        end
    )

    table.sort(
        u121,
        function(a1, a2) -- Line: 69
            return (a1:GetAttribute("PartRef")) < a2:GetAttribute("PartRef")
        end
    )

    return u121, nil, v1, v2
end

return v1