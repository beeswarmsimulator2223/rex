-- Script path: game:GetService("ReplicatedStorage").GarageStats
-- Decompile time: 16.57 ms

local v1
local ModuleOrigin = require((game:GetService("ReplicatedStorage")):WaitForChild("ModuleOrigin"))
local u11 = {}

local function isPlaceholder(a1) -- Line: 9
    if not a1 or a1:GetAttribute("noturret") == true then
        return true
    end

    local v1 = true

    if a1.Name ~= "No turret" then
        v1 = a1.Name == "No gun"
    end

    return v1
end

function u11.vehicleNation(...) -- Line: 19; upvalues: ModuleOrigin (val)
    local v1, v2
    local v3 = {}
    local v4 = 0
    local v5 = nil

    for i = 1, (select("#", ...)) do
        v1 = select(i, ...)

        if not v1 then
            v2 = true
        elseif v1:GetAttribute("noturret") ~= true then
            v2 = true

            if v1.Name ~= "No turret" then
                v2 = v1.Name == "No gun"
            end
        else
            v2 = true
        end

        if not v2 then
            v2 = ModuleOrigin.canon("Nation", v1:GetAttribute("Nation"))

            if v2 ~= ModuleOrigin.UNSET and not v3[v2] then
                v3[v2] = true
                v4 = v4 + 1
                v5 = v2
            end
        end
    end

    if v4 == 0 then
        return ModuleOrigin.UNSET
    end

    if v4 == 1 then
        return v5
    end

    return "Mixed"
end

function u11.vehicleEra(...) -- Line: 40; upvalues: ModuleOrigin (val)
    local v1, v2
    local v3 = {}

    for i = 1, (select("#", ...)) do
        v1 = select(i, ...)

        if not v1 then
            v2 = true
        elseif v1:GetAttribute("noturret") ~= true then
            v2 = true

            if v1.Name ~= "No turret" then
                v2 = v1.Name == "No gun"
            end
        else
            v2 = true
        end

        if not v2 then
            v3[#v3 + 1] = (v1:GetAttribute("Era"))
        end
    end

    return ModuleOrigin.latestEra(v3)
end

local function ensureRow(a1, a2, a3, a4) -- Line: 51
    local v1 = a1:FindFirstChild(a2)

    if v1 then
        return v1
    end

    local Tier = a1:FindFirstChild("Tier")

    if not Tier then
        return nil
    end

    local v2 = Tier:Clone()
    v2.Name = a2
    v2.LayoutOrder = a4
    v1 = v2:FindFirstChild("TextLabel")

    if v1 then
        v1.Text = a3
    end

    v1 = v2:FindFirstChild("Tier")

    if v1 then
        v1.Name = a2
        v1.Text = "-"
    end

    v2.Parent = a1

    return v2
end

function u11.applyOriginRows(a1, ...) -- Line: 76; upvalues: ensureRow (val), u11 (val)
    local v1 = ensureRow(a1, "Nation", "Nation:", 6)
    local v2 = ensureRow(a1, "Era", "Era:", 7)
    local Nation = v1 and v1:FindFirstChild("Nation")

    if Nation then
        Nation.Text = u11.vehicleNation(...)
    end

    local Era = v2 and v2:FindFirstChild("Era")

    if Era then
        Era.Text = u11.vehicleEra(...)
    end
end

function u11.round1(a1) -- Line: 90
    return math.floor(a1 * 10 + 0.5) / 10
end

function u11.ammoVolume(a1) -- Line: 94
    return math.floor((a1 * 1.15 * 0.00357) ^ 2.3 * 580 + 0.5) / 100
end

function u11.weightLabel(a1) -- Line: 98
    if a1 >= 1 then
        return (string.format("%.2f", a1)) .. "t"
    end

    return (math.floor(a1 * 1000 + 0.5)) .. "kg"
end

function u11.maxGear(a1) -- Line: 105
    if a1 and tostring(a1) then
        local v1
        local v2 = 0

        for k, v in pairs(string.split(a1, ",")) do
            v1 = tonumber(v)

            if v1 and v2 < v1 then
                v2 = v1
            end
        end

        return v2
    end

    return 0
end

function u11.ammoStorageUnits(a1) -- Line: 120
    return math.floor(a1 * 1000 + 0.5) / 10
end

function u11.readyRackRows(...) -- Line: 124; upvalues: u11 (val)
    local v1, v2, v3
    local v4 = 0
    local v5 = 0
    local v6 = nil
    local v7 = nil
    local v8 = true
    local v9 = {...}
    local v10 = nil
    local v11 = nil

    for i, j in v9, v10, v11 do
        if type(j) == "table" then
            v1 = nil
            v2 = nil

            for k, n in j, v1, v2 do
                v4 = v4 + 1
                v5 = v5 + (tonumber(n.mass) or 0)
                v3 = tonumber(n.reloadMult)

                if v3 then
                    v6 = math.min(v6 or v3, v3)
                    v7 = math.max(v7 or v3, v3)
                end

                v8 = v8 and n.blowout == true
            end
        end
    end

    if v4 == 0 then
        return nil
    end

    v4 = {{"Ammo Storage", (u11.ammoStorageUnits(v5)) .. " units"}}

    if v6 then
        v9 = #v4 + 1
        v4[v9] = {
            "Reload Multiplier",
            not (v6 ~= v7) and tostring(v6) or v6 .. " to " .. v7,
        }
    end

    v9 = #v4 + 1
    v4[v9] = {"Blowout Protection", if not v8 then "No" else "Yes"}

    return v4
end

function u11.effectiveCaliber(a1) -- Line: 151
    if a1 > 130 then
        return 130 + (a1 - 130) * 0.3
    end

    return a1
end

function u11.roundsForMass(a1, a2) -- Line: 158; upvalues: u11 (val)
    return (math.floor(a1 * 100 / (((u11.effectiveCaliber(a2)) * 1.15 * 0.00357) ^ 2.3 * 5.8)))
end

function u11.penAtAngle(a1, a2, a3) -- Line: 163
    if a1 ~= "AP" and a1 ~= "APHE" and a1 ~= "APDS" then
        if a1 ~= "HEAT" and a1 ~= "ATGM" then
            if a1 ~= "HE" and a1 ~= "HESH" then
                if a1 ~= "APFSDS" then
                    return nil
                end

                if a3 == 60 then
                    return a2.Penetration60
                end

                return (math.floor(a2.Penetration * (math.cos((math.asin(a2.Penetration / a2.Penetration60 / 2 * (math.sin((math.rad(a3)))))))) + 0.5))
            end

            return a2.Penetration
        end

        return (math.floor(a2.Penetration * (math.cos((math.rad(a3)))) + 0.5))
    end

    return (math.floor(a2.Penetration * (math.cos((math.asin(math.sin((math.rad(a2.RicochetAngle))) ^ -1 * (math.sin((math.rad(a3)))))))) + 0.5))
end

function u11.explosiveMass(a1, a2, a3) -- Line: 187
    local v1 = (a2.GunCaliber / 40) ^ 3 * a3.ExplosiveMult
    local v2 = if a1 ~= "APHE" then 12 else 150
    local v3 = if a1 ~= "APHE" then 0.012 else 0.15

    if 1 <= v1 / v2 then
        return (string.format("%.2f", (tostring(v1 / v2)))) .. "kg"
    end

    return (math.floor(v1 / v3 + 0.5)) .. "g"
end

function u11.getNiceNumbers(a1, a2) -- Line: 197
    local v1, v2
    local v3 = {0.1, 0.2, 0.25, 0.5, 1, 2, 2.5, 5, 10, 20, 25, 50, 100, 200}
    local v4 = 10 ^ math.floor((math.log10(a1)))
    local v5 = a1 / a2
    local v6 = a2
    local v7 = a1

    for i, v in ipairs(v3) do
        v1 = v * v4

        while v1 * v8 < v7 do
            v1 = v1 * 10
        end

        while v7 < v1 * 3 do
            v1 = v1 / 10
        end

        v2 = math.floor(v7 / v1)

        if v2 >= 3 and v2 <= v8 then
            v5 = v1
            v6 = v2
            break
        end
    end

    v4 = {}

    for i2 = 0, v6 do
        v3 = i2 * v5

        if v3 <= v7 then
            table.insert(v4, (math.floor(v3 * 100 + 0.5)) / 100)
        end
    end

    return v4
end

function u11.getPenAtDist(a1, a2, a3, a4) -- Line: 231
    local v1 = a1
    local v2 = 0

    while v2 < a2 * 3.57 do
        v2 = v2 + a4 * 3.57 * 0.016666666666666666
        v1 = v1 - v1 * v2 / (12000 * a3)
    end

    return v1
end

function u11.updatePenetrationLabels(a1, a2) -- Line: 242; upvalues: u11 (val)
    local v1

    for i, v in ipairs(a2:GetChildren()) do
        if v:IsA("TextLabel") and v.Name == "PenetrationLabel" then
            v:Destroy()
        end
    end

    local v2, v3 = a2, a1

    for i2, i3 in ipairs(u11.getNiceNumbers(a1, 5)) do
        if i3 ~= 0 then
            v1 = Instance.new("TextLabel", v2)
            v1.AnchorPoint = Vector2.new(0, 0.5)
            v1.Name = "PenetrationLabel"
            v1.Size = UDim2.new(0.2, 0, 0.15, 0)
            v1.Position = UDim2.new(0, 0, 1 - i3 / v3, 0)
            v1.BackgroundTransparency = 1
            v1.TextStrokeTransparency = 0.8
            v1.TextColor3 = Color3.fromRGB(200, 200, 200)
            v1.TextXAlignment = Enum.TextXAlignment.Right
            v1.Text = i3 .. "mm"
            v1.TextScaled = true
        end

        v1 = Instance.new("Frame", v2)
        v1.Name = "PenetrationLabel"
        v1.Size = UDim2.new(0.8, 0, 0, 1)
        v1.Position = UDim2.new(0.2, 0, 1 - i3 / v3, 0)
        v1.BorderSizePixel = 0
        v1.BackgroundColor3 = Color3.fromRGB(100, 100, 100)
        v1.BackgroundTransparency = 0.5
    end
end

return u11