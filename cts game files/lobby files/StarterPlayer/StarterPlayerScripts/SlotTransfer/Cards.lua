-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts.SlotTransfer.Cards
-- Decompile time: 20.70 ms

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local SpecialCamo = require(ReplicatedStorage:WaitForChild("SpecialCamo"))
local v1 = {}
local u12 = {0.47058823529411764, 0.5647058823529412, 0.5098039215686274}
local u16 = {
    test = true,
    Randomize = true,
    change = true,
    loadouts = true,
    SkinOutline = true,
    SlotTransferButton = true,
}
v1.buttonName = "SlotTransferButton"

function v1.topZ(a1) -- Line: 21
    local ZIndex = a1:IsA("GuiObject") and a1.ZIndex or 1

    for i, j in a1:GetDescendants() do
        if j:IsA("GuiObject") and ZIndex < j.ZIndex then
            ZIndex = j.ZIndex
        end
    end

    return ZIndex
end

function v1.shell(a1) -- Line: 33; upvalues: u16 (val)
    local v1 = a1:Clone()

    for i, j in v1:GetDescendants() do
        if j:IsA("BaseScript") or j:IsA("ModuleScript") then
            j:Destroy()
        end
    end

    for k, n in v1:GetChildren() do
        if u16[n.Name] or n:IsA("UISizeConstraint") or n:IsA("UIAspectRatioConstraint") then
            n:Destroy()
        end
    end

    v1.AnchorPoint = Vector2.zero
    v1.Position = UDim2.new()
    v1.Size = UDim2.fromScale(1, 1)
    v1.Visible = true
    v1.ZIndex = 1
    v1.ImageColor3 = Color3.new(0, 0, 0)

    if v1:IsA("GuiButton") then
        v1.AutoButtonColor = false
        v1.Selectable = false
    end

    local ViewportFrame = v1:FindFirstChildOfClass("ViewportFrame")

    if ViewportFrame then
        local Camera = ViewportFrame:FindFirstChildOfClass("Camera")

        if Camera and ViewportFrame.CurrentCamera ~= Camera then
            ViewportFrame.CurrentCamera = Camera
        end
    end

    return v1
end

function v1.clear(a1) -- Line: 65
    local ViewportFrame = a1:FindFirstChildOfClass("ViewportFrame")

    if not ViewportFrame then
        return nil
    end

    for i, j in ViewportFrame:GetChildren() do
        if not j:IsA("Camera") then
            j:Destroy()
        end
    end

    return ViewportFrame
end

local function source(a1, a2) -- Line: 78; upvalues: ReplicatedStorage (val)
    local Storage = ReplicatedStorage:FindFirstChild("Storage")
    local v1 = Storage and Storage:FindFirstChild(a1)

    if v1 and typeof(a2) == "string" then
        return v1:WaitForChild(a2, 10)
    end

    return nil
end

local function settle(a1, a2, a3) -- Line: 87
    local v1 = os.clock() + 10

    while not a2(a1) do
        if not (v1 < os.clock()) and a3() then
            task.wait(0.1)
            continue
        end

        return false
    end

    return true
end

local function paintable(a1) -- Line: 98
    local Attribute = a1:GetAttribute("Color")

    if typeof(Attribute) == "boolean" then
        return Attribute
    end

    local v1 = a1:IsA("MeshPart")

    if v1 then
        v1 = true

        if a1.BrickColor.Name ~= "Sand green" then
            v1 = a1:GetAttribute("VPPaintable") == true
        end
    end

    return v1
end

local function paint(a1, a2, a3) -- Line: 106; upvalues: SpecialCamo (val)
    local v1
    local v2 = Color3.new(a2[1], a2[2], a2[3])
    local v3 = SpecialCamo.solid(a3)

    if v3 then
        v2 = v3
    end

    local v4, v5 = a1, a3

    for i, j in a1:GetDescendants() do
        if j:IsA("BasePart") then
            v3 = j:GetAttribute("Color")

            if typeof(v3) ~= "boolean" then
                v1 = j:IsA("MeshPart")

                if v1 then
                    v1 = true

                    if j.BrickColor.Name ~= "Sand green" then
                        v1 = j:GetAttribute("VPPaintable") == true
                    end
                end
            else
                v1 = v3
            end

            if v1 then
                j:SetAttribute("VPPaintable", true)

                j.Color = v2

                if not j.Parent:IsA("Folder")
                    or j.Parent.Name ~= "Left" and j.Parent.Name ~= "Right" then
                    j.MaterialVariant = v5
                end
            end
        end
    end

    SpecialCamo.mark(v4, v5)
end

local function placementsOf(a1) -- Line: 124
    if typeof(a1[1]) == "string" then
        return {a1}
    end

    return a1
end

local function decorate(a1, a2, a3, a4) -- Line: 131; upvalues: ReplicatedStorage (val)
    local v1, v2, v3
    local Storage = ReplicatedStorage:FindFirstChild("Storage")
    local Decors = Storage and Storage:FindFirstChild("Decors")

    if not Decors then
        return
    end

    local v4 = {
        {key = "hulldecor", node = "HullNode", name = a1.hullstr, folder = a2},
        {key = "turretdecor", name = a1.turretstr, folder = a3},
        {key = "gundecor", name = a1.gunstr, folder = a4},
    }
    local v5 = nil
    local v6 = nil
    local v7 = a1

    for i, j in v4, v5, v6 do
        v1 = false

        if typeof(v7[j.key]) == "table" then
            v1 = v7[j.key][j.name]
        end

        if typeof(v1) == "table" then
            v2 = nil
            v3 = nil

            for k, n in v1, v2, v3 do
                local u72 = Decors:FindFirstChild(k)

                if u72 and typeof(n) == "table" then
                    for m, i5 in if typeof(n[1]) ~= "string" then n else {n} do
                        pcall(function() -- Line: 149; upvalues: u72 (val), i5 (val), j (val)
                            local v1 = u72:Clone()
                            local v2 = CFrame.new(table.unpack(i5[2]))

                            if j.node then
                                v1:SetPrimaryPartCFrame(j.folder[j.node].CFrame * v2)

                                v1.Parent = j.folder

                                return
                            end

                            local v3 = j.folder[i5[1]]
                            v1:SetPrimaryPartCFrame(v3.PrimaryPart.CFrame * v2)

                            v1.Parent = v3
                        end)
                    end
                end
            end
        end
    end
end

local function aim(a1, a2) -- Line: 168
    local Camera = a1:FindFirstChildOfClass("Camera")

    if not Camera then
        Camera = Instance.new("Camera")
        Camera.Parent = a1
    end

    Camera.FieldOfView = 1
    a1.CurrentCamera = Camera
    local HullNode = a2:FindFirstChild("HullNode") or a2.PrimaryPart

    if HullNode then
        Camera.CFrame = (CFrame.new(HullNode.CFrame.Position))
            * CFrame.Angles(0, 3.6651914291880923, 0)
            * CFrame.Angles(-0.5235987755982988, 0, 0)
            * CFrame.new(0, 3, 1200)
    end
end

local function hullReady(a1) -- Line: 185
    local Config = a1:FindFirstChild("Config")
    local v1 = false

    if a1.PrimaryPart ~= nil then
        v1 = false

        if Config ~= nil then
            v1 = Config:FindFirstChild("HzPos") ~= nil
        end
    end

    return v1
end

local function turretReady(a1) -- Line: 190
    local Config = a1:FindFirstChild("Config")
    local v1 = false

    if a1.PrimaryPart ~= nil then
        v1 = false

        if Config ~= nil then
            v1 = false

            if Config:FindFirstChild("VtPos") ~= nil then
                v1 = Config:FindFirstChild("GunPos") ~= nil
            end
        end
    end

    return v1
end

local function gunReady(a1) -- Line: 198
    local v1 = false

    if a1.PrimaryPart ~= nil then
        v1 = a1:FindFirstChild("Config") ~= nil
    end

    return v1
end

function v1.build(a1, a2, a3)
    -- Line: 202
    -- upvalues: ReplicatedStorage (val), u12 (val), settle (val), paint (val), aim (val), hullReady (val)
    -- upvalues: turretReady (val), gunReady (val), decorate (val)
    local hullstr = a2.hullstr
    local Storage = ReplicatedStorage:FindFirstChild("Storage")
    local Hulls = Storage and Storage:FindFirstChild("Hulls")
    local v1 = if not Hulls then
        nil
    else
        if typeof(hullstr) == "string" then Hulls:WaitForChild(hullstr, 10) else nil

    if v1 and a3() then
        local v2
        local colour_2 = typeof(a2.colour) == "table"
            and #a2.colour >= 3 and a2.colour
            or u12
        local camo_2 = not (typeof(a2.camo) ~= "string") and a2.camo or "Tanmk Rolled Texture"

        if not v1:GetAttribute("heli") and not v1:GetAttribute("plane") then
            local turretstr = a2.turretstr
            local Storage_2 = ReplicatedStorage:FindFirstChild("Storage")
            local Turrets = Storage_2 and Storage_2:FindFirstChild("Turrets")
            v2 = if not Turrets then
                nil
            else
                if typeof(turretstr) == "string" then Turrets:WaitForChild(turretstr, 10) else nil
            local gunstr = a2.gunstr
            local Storage_3 = ReplicatedStorage:FindFirstChild("Storage")
            local Guns = Storage_3 and Storage_3:FindFirstChild("Guns")
            local v3 = if not Guns then
                nil
            else
                if typeof(gunstr) == "string" then Guns:WaitForChild(gunstr, 10) else nil

            if v2 and v3 and a3() then
                if settle(v1, hullReady, a3)
                    and settle(v2, turretReady, a3)
                    and settle(v3, gunReady, a3) then
                    local u154 = v1:Clone()
                    local u158 = v2:Clone()
                    local u161 = v3:Clone()

                    paint(u154, colour_2, camo_2)
                    paint(u158, colour_2, camo_2)
                    paint(u161, colour_2, camo_2)

                    if pcall(function() -- Line: 233; upvalues: u158 (val), u154 (val), u161 (val)
                            u158:PivotTo(((u154:GetPivot()):ToWorldSpace((CFrame.new(u154.Config.HzPos.Value)))))

                            local Mantlet = u158:FindFirstChild("Mantlet")

                            if Mantlet then
                                Mantlet:PivotTo(((u158:GetPivot()):ToWorldSpace((CFrame.new(u158.Config.VtPos.Value)))))
                            end

                            u161:PivotTo(((u158:GetPivot()):ToWorldSpace((CFrame.new(u158.Config.VtPos.Value - u158.Config.GunPos.Value)))))
                        end)
                        and a3() then
                        decorate(a2, u154, u158, u161)

                        u154.Parent = a1
                        u158.Parent = a1
                        u161.Parent = a1

                        aim(a1, u154)

                        return true
                    end

                    u154:Destroy()
                    u158:Destroy()
                    u161:Destroy()

                    return false
                end

                return false
            end

            return false
        end

        if not settle(
            v1,
            function(a1) -- Line: 210
                local v1

                if a1.PrimaryPart ~= nil then
                    v1 = true
                else
                    v1 = false
                end

                return v1
            end,
            a3
        ) then
            return false
        end

        v2 = v1:Clone()
        paint(v2, colour_2, camo_2)

        v2.Parent = a1
        aim(a1, v2)

        return true
    end

    return false
end

function v1.pve(a1) -- Line: 255; upvalues: ReplicatedStorage (val)
    local Storage_2, v1, v2, v3, v4, v5, v6
    local hullstr = a1.hullstr
    local Storage = ReplicatedStorage:FindFirstChild("Storage")
    local Hulls = Storage and Storage:FindFirstChild("Hulls")
    local v7 = if not Hulls then
        nil
    else
        if typeof(hullstr) == "string" then Hulls:WaitForChild(hullstr, 10) else nil

    if v7 and v7:GetAttribute("PvEOnly") then
        return true
    end

    if not v7 then
        v2 = {{"Turrets", a1.turretstr}, {"Guns", a1.gunstr}}
        v3 = nil
        v4 = nil

        for k, n in v2, v3, v4 do
            v5 = n[1]
            v6 = n[2]
            Storage_2 = ReplicatedStorage:FindFirstChild("Storage")
            v1 = Storage_2 and Storage_2:FindFirstChild(v5)
            v7 = if not v1 then
                nil
            else
                if typeof(v6) == "string" then v1:WaitForChild(v6, 10) else nil

            if v7 and v7:GetAttribute("PvEOnly") then
                return true
            end
        end

        return false
    end

    if not v7:GetAttribute("heli") and not v7:GetAttribute("plane") then
        v2 = {{"Turrets", a1.turretstr}, {"Guns", a1.gunstr}}
        v3 = nil
        v4 = nil

        for i, j in v2, v3, v4 do
            v5 = j[1]
            v6 = j[2]
            Storage_2 = ReplicatedStorage:FindFirstChild("Storage")
            v1 = Storage_2 and Storage_2:FindFirstChild(v5)
            v7 = if not v1 then
                nil
            else
                if typeof(v6) == "string" then v1:WaitForChild(v6, 10) else nil

            if v7 and v7:GetAttribute("PvEOnly") then
                return true
            end
        end

        return false
    end

    return false
end

return v1