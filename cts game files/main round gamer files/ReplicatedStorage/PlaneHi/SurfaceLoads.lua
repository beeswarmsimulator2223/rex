-- Script path: game:GetService("ReplicatedStorage").PlaneHi.SurfaceLoads
-- Decompile time: 22.55 ms

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local u5 = {}
u5.__index = u5
local u6 = {
    Aileron = {"surface", "aileron"},
    Ailerons = {"surface", "aileron"},
    Elevator = {"surface", "elevator"},
    Rudder = {"surface", "rudder"},
    Spoiler = {"surface", "spoiler"},
    ["Horizontal Stabiliser"] = {"stab", "horizontal stabiliser"},
    ["Horizontal Stabilizer"] = {"stab", "horizontal stabiliser"},
    ["Vertical Stabiliser"] = {"stab", "fin"},
    ["Vertical Stabilizer"] = {"stab", "fin"},
}
local u51 = nil
local toasts = ReplicatedStorage:FindFirstChild("toasts")

if toasts and toasts:IsA("ModuleScript") then
    local success, err = pcall(require, toasts)
    u51 = success and err or nil
end

local function alive(a1) -- Line: 59
    if not a1.Parent or a1:GetAttribute("Shed") then
        return false
    end

    local Attribute = a1:GetAttribute("Health")
    local v1 = false

    if type(Attribute) == "number" then
        v1 = Attribute > 0
    end

    return v1
end

function u5.new(a1, a2) -- Line: 66; upvalues: u5 (val), ReplicatedStorage (val), u6 (val)
    local v1 = setmetatable(
        {},
        u5
    )
    v1.config = a2 or {}
    v1.pending = {}
    v1.remote = ReplicatedStorage:FindFirstChild("damageown")
    v1.limits = {
        surface = v1.config.SURFACE_FAIL_VNE or 1.1,
        stab = v1.config.STAB_FAIL_VNE or 1.2,
    }
    local v2 = {}
    local Parent = a1.Parent

    if Parent then
        local Parent_2, X, v3, v4

        for i, v in ipairs(Parent:GetDescendants()) do
            v3 = u6[v.Name]
            Parent_2 = v.Parent

            if v3 and v:IsA("BasePart") and type((v:GetAttribute("Health"))) == "number" then
                if not Parent_2 or not Parent_2:IsA("BasePart") or Parent_2.Name ~= v.Name then
                    X = a1.CFrame:PointToObjectSpace(v.Position).X
                    v4 = if not ((math.abs(X)) < 0.5) then
                        if not (X < 0) then "right " else "left "
                    else
                        ""

                    table.insert(
                        v2,
                        {
                            stress = 0,
                            part = v,
                            kind = v3[1],
                            label = v4 .. v3[2],
                            strength = 0.85 + math.random() * 0.3,
                        }
                    )
                end
            end
        end
    end

    v1.parts = v2
    v1.has = #v2 > 0

    return v1
end

function u5:_fail(a2) -- Line: 103; upvalues: u51 (ref)
    local vehicles = workspace:FindFirstChild("vehicles")
    local part = a2.part

    while part do
        if not vehicles or part.Parent == vehicles then
            break
        end

        part = part.Parent
    end

    if part and part:GetAttribute("nodamage") then
        return
    end

    a2.failed = true
    local part_2 = a2.part

    part_2:SetAttribute("Health", 0)

    self.pending[part_2] = {at = (-1 / 0), tries = 0}
    print(("[SurfaceLoads] %s separated (overspeed)"):format(a2.label))

    if u51 and u51.show then
        pcall(
            u51.show,
            {
                title = "OVERSPEED",
                theme = "danger",
                text = (a2.label:gsub("^%l", string.upper)) .. " lost",
            }
        )
    end
end

function u5:_resend() -- Line: 125
    local v1 = os.clock()
    local v2 = self

    for k, v in pairs(self.pending) do
        if not k.Parent or k:GetAttribute("Shed") or 25 <= v.tries then
            v2.pending[k] = nil
        elseif 0.3 <= v1 - v.at and v2.remote then
            v.at = v1
            v.tries = v.tries + 1

            pcall(v2.remote.FireServer, v2.remote, k, 0)
        end
    end
end

function u5.Update(a1, a2, a3) -- Line: 139
    if a1.has and a2 and not (a2 <= 0) then
        local Attribute, Attribute_2, part, part_2, stress, v1, v2, v3
        local v4 = a3 or 0
        local v5 = 0
        local v6, v7 = a1, a2

        for i, v in ipairs(a1.parts) do
            if v.failed and not v6.pending[v.part] then
                part = v.part

                if not part.Parent then
                    v1 = false
                elseif not part:GetAttribute("Shed") then
                    Attribute = part:GetAttribute("Health")
                    v1 = false

                    if type(Attribute) == "number" then
                        v1 = Attribute > 0
                    end
                else
                    v1 = false
                end

                if v1 then
                    v.failed = false
                    v.stress = 0
                end
            end

            if not v.failed then
                part_2 = v.part

                if not part_2.Parent then
                    v1 = false
                elseif not part_2:GetAttribute("Shed") then
                    Attribute_2 = part_2:GetAttribute("Health")
                    v1 = false

                    if type(Attribute_2) == "number" then
                        v1 = Attribute_2 > 0
                    end
                else
                    v1 = false
                end

                if v1 then
                    v1 = v6.limits[v.kind]

                    if v1 < v4 then
                        stress = v.stress
                        v3 = ((v4 / v1) ^ 2 - 1) * 3 * v7
                        v.stress = stress + v3 / v.strength

                        if 1 <= v.stress then
                            v6:_fail(v)
                        end
                    elseif 0 < v.stress then
                        v2 = v.stress - 0.15 * v7
                        v.stress = math.max(v2, 0)
                    end

                    if not v.failed then
                        v5 = math.max(v5, v.stress)
                    end
                else
                    v.failed = true
                end
            end
        end

        v6:_resend()

        return v5
    end

    return 0
end

function u5.Destroy(a1) -- Line: 167
    table.clear(a1.pending)
end

return u5