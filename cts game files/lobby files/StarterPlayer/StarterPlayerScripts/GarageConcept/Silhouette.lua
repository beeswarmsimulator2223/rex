-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts.GarageConcept.Silhouette
-- Decompile time: 8.44 ms

local Bridge = require(script.Parent.Bridge)
local Ui = require(script.Parent.Ui)
local u10 = {}

local function strip(a1) -- Line: 9
    for i, v in ipairs(a1:GetDescendants()) do
        if not v:IsA("BasePart")
            and not v:IsA("Model")
            and not v:IsA("Folder")
            and not v:IsA("Bone") then
            if not v:IsA("DataModelMesh") or not v.Parent or not v.Parent:IsA("BasePart") then
                v:Destroy()
            end
        end
    end

    for i2, i3 in ipairs(a1:GetDescendants()) do
        if i3:IsA("Folder") then
            if i3.Parent and not i3:FindFirstChildWhichIsA("BasePart", true) then
                i3:Destroy()
            end
        elseif i3:IsA("Model") and i3.Parent and not i3:FindFirstChildWhichIsA("BasePart", true) then
            i3:Destroy()
        end
    end
end

local function whiten(a1, a2) -- Line: 26
    for i, v in ipairs(a1:GetDescendants()) do
        if v:IsA("BasePart") then
            v.Color = a2
            v.Material = Enum.Material.SmoothPlastic
            v.MaterialVariant = ""
            v.Reflectance = 0
            v.CastShadow = false

            if v:IsA("MeshPart") then
                v.TextureID = ""

                if v.Name == "Left Track" or v.Name == "Right Track" then
                    v.Transparency = 0
                end
            end
        elseif v:IsA("DataModelMesh") then
            pcall(function() -- Line: 41; upvalues: v (val)
                v.TextureId = ""
            end)
        end
    end
end

function u10.assemble(a1) -- Line: 48; upvalues: Bridge (val)
    if type(a1) ~= "table" then
        return nil
    end

    local v1 = Bridge.storageModel("Hulls", a1.hullstr)

    if not v1 then
        return nil
    end

    local Model = Instance.new("Model")
    local u16 = v1:Clone()
    u16.Parent = Model

    if not u16:GetAttribute("heli") and not u16:GetAttribute("plane") then
        v1 = Bridge.storageModel("Turrets", a1.turretstr)
        local v2 = Bridge.storageModel("Guns", a1.gunstr)

        if v1 and v2 then
            local u38 = v1:Clone()
            local u42 = v2:Clone()

            if pcall(function() -- Line: 69; upvalues: u38 (val), u16 (val), u42 (val)
                u38:PivotTo(((u16:GetPivot()):ToWorldSpace((CFrame.new(u16.Config.HzPos.Value)))))

                local Mantlet = u38:FindFirstChild("Mantlet")

                if Mantlet then
                    Mantlet:PivotTo(((u38:GetPivot()):ToWorldSpace((CFrame.new(u38.Config.VtPos.Value)))))
                end

                u42:PivotTo(((u38:GetPivot()):ToWorldSpace((CFrame.new(u38.Config.VtPos.Value - u38.Config.GunPos.Value)))))
            end) then
                u38.Parent = Model
                u42.Parent = Model

                return Model
            end

            u38:Destroy()
            u42:Destroy()

            return Model
        end

        return Model
    end

    return Model
end

local function fit(a1, a2, a3) -- Line: 87
    local v1, v2
    local BoundingBox, BoundingBox_2 = a2:GetBoundingBox()
    local Camera = a1:FindFirstChildOfClass("Camera")

    if not Camera then
        Camera = Instance.new("Camera")
        Camera.Parent = a1
    end

    Camera.FieldOfView = 1
    a1.CurrentCamera = Camera
    local v3 = 1
    local AbsoluteSize = a1.AbsoluteSize

    if 0 < AbsoluteSize.X and 0 < AbsoluteSize.Y then
        v3 = AbsoluteSize.X / AbsoluteSize.Y
    end

    local v4 = v3 * 0.00872686779075879
    v3 = CFrame.lookAt(BoundingBox.Position + Vector3.new(1, 0, 0), BoundingBox.Position)
    local v5 = BoundingBox_2 * 0.5
    local v6 = 0

    for i = 0, 7 do
        v2 = v3:PointToObjectSpace(BoundingBox * (Vector3.new(not (i % 2 ~= 0) and -v5.X or v5.X, not (math.floor(i / 2) % 2 ~= 0) and -v5.Y or v5.Y, not (math.floor(i / 4) % 2 ~= 0) and -v5.Z or v5.Z)))
        v1 = (math.max(math.abs(v2.Y) / 0.00872686779075879, (math.abs(v2.X)) / v4))
            + v2.Z

        if v6 < v1 then
            v6 = v1
        end
    end

    v6 = v6 * (a3 or 1.05)
    Camera.CFrame = CFrame.lookAt(BoundingBox.Position + Vector3.new(v6, 0, 0), BoundingBox.Position)
end

function u10.viewport(a1) -- Line: 122; upvalues: Ui (val)
    local v1 = {
        BackgroundTransparency = 1,
        LightDirection = Vector3.new(0, -1, 0),
        Ambient = Color3.new(1, 1, 1),
        LightColor = Color3.new(1, 1, 1),
    }
    local _pairs = pairs

    for k, v in _pairs(
        a1 or {}
    ) do
        v1[k] = v
    end

    return Ui.new("ViewportFrame", v1)
end

function u10.fill(a1, a2, a3, a4) -- Line: 135; upvalues: u10 (val), strip (val), whiten (val), fit (val)
    for i, v in ipairs(a1:GetChildren()) do
        if v:IsA("Model") then
            v:Destroy()
        end
    end

    local v1 = u10.assemble(a2)

    if not v1 then
        return nil
    end

    strip(v1)
    whiten(v1, a3 or Color3.new(1, 1, 1))
    v1:PivotTo((CFrame.new()))

    v1.Parent = a1
    fit(a1, v1, a4)

    if not a1:GetAttribute("fitHooked") then
        a1:SetAttribute("fitHooked", true)

        ;(a1:GetPropertyChangedSignal("AbsoluteSize")):Connect(function()
            -- Line: 152
            -- upvalues: a1 (val), fit (upval), a4 (val)
            local Model = a1:FindFirstChildOfClass("Model")

            if Model then
                fit(a1, Model, a4)
            end
        end)
    end

    return v1
end

function u10.key(a1) -- Line: 162
    if type(a1) ~= "table" then
        return ""
    end

    return (tostring(a1.hullstr))
        .. "|" .. (tostring(a1.turretstr)) .. "|" .. tostring(a1.gunstr)
end

return u10