-- Script path: game:GetService("Players").Gloofuzz0782.PlayerScripts.CustomiseRoom.Vehicle
-- Decompile time: 32.16 ms

local v1
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local PaintCatalog = require(ReplicatedStorage:WaitForChild("PaintCatalog"))
local SpecialCamo = require(ReplicatedStorage:WaitForChild("SpecialCamo"))
local u22 = {}
local u27 = Color3.fromRGB(35, 35, 35)
local u28 = {"BasePart", "Model", "Folder", "Bone", "DataModelMesh", "Decal", "Texture", "SurfaceAppearance"}
local u37 = {"SurfaceGui", "GuiObject", "UIComponent", "Light"}
local u42 = {
    Missile = true,
    Rocket = true,
    Gun = true,
    Bomb = true,
    Pylon = true,
}
local u43 = {"hulldecor", "turretdecor", "gundecor"}
u22.KEYS = u43
local LocalPlayer = Players.LocalPlayer

local function folder(a1) -- Line: 21; upvalues: ReplicatedStorage (val)
    return ReplicatedStorage:FindFirstChild(a1)
end

local function has(a1, a2) -- Line: 25; upvalues: ReplicatedStorage (val)
    local v1 = ReplicatedStorage:FindFirstChild(a1)
    local v2 = false

    if typeof(a2) == "string" then
        v2 = false

        if v1 ~= nil then
            v2 = v1:FindFirstChild(a2) ~= nil
        end
    end

    return v2
end

local function keepable(a1, a2) -- Line: 30
    for i, j in a2 do
        if a1:IsA(j) then
            return true
        end
    end

    return false
end

function u22.isAir(a1) -- Line: 39; upvalues: ReplicatedStorage (val)
    local Hulls = ReplicatedStorage:FindFirstChild("Hulls")
    local v1 = false

    if typeof(a1) == "string" then
        v1 = Hulls and Hulls:FindFirstChild(a1)
    end

    if v1 == nil then
        return false
    end

    if not v1:GetAttribute("heli") and not v1:GetAttribute("plane") then
        return false
    end

    return true
end

function u22.placementsOf(a1) -- Line: 45
    if typeof(a1) ~= "table" then
        return {}
    end

    if typeof(a1[1]) == "string" then
        return {a1}
    end

    return a1
end

function u22.paintable(a1) -- Line: 55
    local Attribute = a1:GetAttribute("Color")

    if typeof(Attribute) == "boolean" then
        return Attribute
    end

    return a1.BrickColor.Name == "Sand green"
end

local function track(a1) -- Line: 63
    local Parent = a1.Parent
    local v1 = false

    if Parent ~= nil then
        v1 = Parent:IsA("Folder")

        if v1 then
            v1 = true

            if Parent.Name ~= "Left" then
                v1 = Parent.Name == "Right"
            end
        end
    end

    return v1
end

local function assemble(a1, a2, a3, a4) -- Line: 68; upvalues: ReplicatedStorage (val)
    local Hulls = ReplicatedStorage:FindFirstChild("Hulls")
    local v1 = false

    if typeof(a1) == "string" then
        v1 = false

        if Hulls ~= nil then
            v1 = Hulls:FindFirstChild(a1) ~= nil
        end
    end

    if v1 then
        v1 = a4

        if not v1 then
            local Turrets = ReplicatedStorage:FindFirstChild("Turrets")
            v1 = false

            if typeof(a2) == "string" then
                v1 = false

                if Turrets ~= nil then
                    v1 = Turrets:FindFirstChild(a2) ~= nil
                end
            end

            if v1 then
                local Guns = ReplicatedStorage:FindFirstChild("Guns")
                v1 = false

                if typeof(a3) == "string" then
                    v1 = false

                    if Guns ~= nil then
                        v1 = Guns:FindFirstChild(a3) ~= nil
                    end
                end
            end
        end
    end

    if not v1 then
        pcall(function() -- Line: 71; upvalues: ReplicatedStorage (upval)
            ReplicatedStorage:WaitForChild("RequestModels"):InvokeServer()
        end)
    end

    local Hulls_2 = ReplicatedStorage:FindFirstChild("Hulls")
    local v2 = Hulls_2 and Hulls_2:FindFirstChild(a1)

    if not v2 then
        return nil
    end

    v1 = Instance.new("Model")
    v1.Name = "CustomiseVehicle"
    local v3 = v2:Clone()
    v3.Parent = v1
    v1.PrimaryPart = v3.PrimaryPart
    v2 = {hull = v3}

    if a4 then
        return v1, v2
    end

    local v4 = ReplicatedStorage:FindFirstChild("Turrets")
    local Guns_2 = ReplicatedStorage:FindFirstChild("Guns")
    local v5 = v4 and v4:WaitForChild(a2, 10)
    v4 = Guns_2 and Guns_2:WaitForChild(a3, 10)
    local v6 = v3:FindFirstChild("Config")

    if v5 and v4 and v6 and v6:FindFirstChild("HzPos") then
        local v7 = v5:Clone()
        local v8 = v4:Clone()
        v5 = v7:FindFirstChild("Config")

        v7:PivotTo(((v3:GetPivot()):ToWorldSpace((CFrame.new(v6.HzPos.Value)))))

        v6 = v7:FindFirstChild("Mantlet")

        if v6 and v5 then
            v6:PivotTo(((v7:GetPivot()):ToWorldSpace((CFrame.new(v5.VtPos.Value)))))
        end

        if v5 then
            v8:PivotTo(((v7:GetPivot()):ToWorldSpace((CFrame.new(v5.VtPos.Value - v5.GunPos.Value)))))
        end

        v7.Parent = v1
        v8.Parent = v1
        v2.turret = v7
        v2.gun = v8

        return v1, v2
    end

    v1:Destroy()

    return nil
end

local function slim(a1) -- Line: 113; upvalues: u42 (val), u28 (val)
    for i, j in a1:GetDescendants() do
        if j:IsA("BasePart") then
            j.Anchored = true
            j.CanCollide = false
            j.CanTouch = false
            j.Massless = true
        elseif not j:IsA("Attachment") then
            for k, n in u28 do
                if j:IsA(n) then
                    if false then
                        j:Destroy()
                    end

                    break
                end
            end

            if true then
                j:Destroy()
            end
        elseif not u42[j.Name] then
            for m, i5 in u28 do
                if j:IsA(i5) then
                    if false then
                        j:Destroy()
                    end

                    break
                end
            end

            if true then
                j:Destroy()
            end
        elseif not j.Parent then
            for i6, i7 in u28 do
                if j:IsA(i7) then
                    if false then
                        j:Destroy()
                    end

                    break
                end
            end

            if true then
                j:Destroy()
            end
        elseif not j.Parent:IsA("BasePart") then
            for i8, i9 in u28 do
                if j:IsA(i9) then
                    if false then
                        j:Destroy()
                    end

                    break
                end
            end

            if true then
                j:Destroy()
            end
        end
    end

    for i10, i11 in a1:GetDescendants() do
        if i11:IsA("MeshPart") then
            if i11.Name == "Left Track" or i11.Name == "Right Track" then
                i11.Transparency = 0
            end
        end
    end
end

local function remember(a1, a2, a3) -- Line: 136; upvalues: u22 (val)
    local Parent, base, v1, v2
    local v3, v4 = a1, a3

    for i, j in a2:GetDescendants() do
        if j:IsA("BasePart") and not v3.base[j] then
            base = v3.base
            v2 = {
                colour = j.Color,
                material = j.Material,
                variant = j.MaterialVariant,
                paint = v4 and u22.paintable(j),
            }
            Parent = j.Parent
            v1 = false

            if Parent ~= nil then
                v1 = Parent:IsA("Folder")

                if v1 then
                    v1 = true

                    if Parent.Name ~= "Left" then
                        v1 = Parent.Name == "Right"
                    end
                end
            end

            v2.track = v1
            v1 = j:IsA("MeshPart")

            if v1 then
                v1 = true

                if j.Name ~= "Left Track" then
                    v1 = j.Name == "Right Track"
                end
            end

            v2.dark = v1
            base[j] = v2
        end
    end
end

function u22.colourFor(a1, a2) -- Line: 151; upvalues: PaintCatalog (val)
    local v1 = a2 and PaintCatalog.presets[a2.selectedcolor]

    if v1 then
        return Color3.new(v1[1], v1[2], v1[3])
    end

    local colour = a1 and a1.colour

    if typeof(colour) == "table" and typeof(colour[1]) == "number" then
        return Color3.new(colour[1], colour[2], colour[3])
    end

    return nil
end

local function follow(a1) -- Line: 163
    for i, j in a1:GetDescendants() do
        if j:IsA("Light")
            and j:GetAttribute("followpart")
            and j.Parent
            and j.Parent:IsA("BasePart") then
            j.Color = j.Parent.Color
        end
    end
end

function u22.tint(a1, a2) -- Line: 171; upvalues: u22 (val), SpecialCamo (val), follow (val)
    local Parent, camo_2, v1
    local v2, v3 = a2, a1

    for i, j in a2:GetDescendants() do
        if j:IsA("BasePart") and u22.paintable(j) then
            if v3.colour then
                j.Color = v3.colour
            end

            Parent = j.Parent
            v1 = false

            if Parent ~= nil then
                v1 = Parent:IsA("Folder")

                if v1 then
                    v1 = true

                    if Parent.Name ~= "Left" then
                        v1 = Parent.Name == "Right"
                    end
                end
            end

            if not v1 then
                camo_2 = not (typeof(v3.camo) ~= "string") and v3.camo or ""
                j.MaterialVariant = camo_2
            end
        end
    end

    SpecialCamo.apply(v2, v3.camo)
    follow(v2)
end

function u22.paint(a1, a2, a3) -- Line: 186; upvalues: u27 (val), SpecialCamo (val), follow (val)
    local v1
    a1.colour = a2
    a1.camo = a3
    local base = a1.base
    local v2 = nil
    local v3 = nil
    local v4, v5, v6 = a1, a3, a2

    for i, j in base, v2, v3 do
        if i.Parent then
            i.Material = j.material
            i.Color = j.colour
            i.MaterialVariant = j.variant

            if j.paint then
                if v6 then
                    i.Color = v6
                end

                if not j.track then
                    v1 = not (typeof(v5) ~= "string") and v5 or ""
                    i.MaterialVariant = v1
                end
            end

            if j.dark then
                i.Color = u27
            end
        else
            v4.base[i] = nil
        end
    end

    SpecialCamo.apply(v4.model, v5)
    follow(v4.decorFolder or v4.model)
end

local function decorRef(a1) -- Line: 213
    if not a1 then
        return nil
    end

    return a1.PrimaryPart or a1:FindFirstChild("GunMount") or a1:FindFirstChildWhichIsA("BasePart")
end

function u22.surfaceRef(a1, a2) -- Line: 220
    if a2 == "Hull" then
        return a1.parts.hull.PrimaryPart
    end

    local turret = if a2 == "Turret" then
        a1.parts.turret or a1.parts.gun
    else
        not (a2 ~= "Mantlet") and a1.parts.turret or a1.parts.gun
    local v1 = turret and turret:FindFirstChild(a2)

    if not v1 then
        return nil
    end

    return v1.PrimaryPart or v1:FindFirstChild("GunMount") or v1:FindFirstChildWhichIsA("BasePart")
end

function u22.surfaceOf(a1, a2) -- Line: 229
    local v1
    local Hull = a1.parts.hull:FindFirstChild("Hull")

    if Hull and a2:IsDescendantOf(Hull) then
        return "Hull"
    end

    local v2 = {
        {"Turret", a1.parts.turret},
        {"Mantlet", a1.parts.turret},
        {"Fixed", a1.parts.gun},
        {"MovingParts", a1.parts.gun},
    }
    local v3 = nil
    local v4 = nil

    for i, j in v2, v3, v4 do
        v1 = j[2] and j[2]:FindFirstChild(j[1])

        if v1 and v5:IsDescendantOf(v1) then
            return j[1]
        end
    end

    return nil
end

function u22.targets(a1) -- Line: 243
    local v1 = {}
    local Hull = a1.parts.hull:FindFirstChild("Hull")

    if Hull then
        table.insert(v1, Hull)
    end

    if a1.parts.turret then
        table.insert(v1, a1.parts.turret)
    end

    if a1.parts.gun then
        table.insert(v1, a1.parts.gun)
    end

    return v1
end

function u22.source(a1) -- Line: 258; upvalues: LocalPlayer (val), ReplicatedStorage (val)
    local PlayerGui = LocalPlayer:FindFirstChildOfClass("PlayerGui")
    local CustomiseDecors = PlayerGui and PlayerGui:FindFirstChild("CustomiseDecors")
    local v1 = CustomiseDecors and CustomiseDecors:FindFirstChild(a1)

    if not v1 then
        local Decors = ReplicatedStorage:FindFirstChild("Decors")
        v1 = Decors and Decors:FindFirstChild(a1)
    end

    return v1 and v1:IsA("Model") and v1.PrimaryPart and v1 or nil
end

function u22.flagParts(a1) -- Line: 269
    local PrimaryPart = a1 and a1.PrimaryPart
    local SurfaceGui = PrimaryPart and PrimaryPart:FindFirstChild("SurfaceGui")
    local v1 = SurfaceGui and SurfaceGui:FindFirstChild("Flag")
    local Flags = v1 and v1:FindFirstChild("Flags")
    local Selected = v1 and v1:FindFirstChild("Selected")

    if Flags and Selected and Selected:IsA("ImageLabel") then
        return Flags, Selected
    end

    return nil
end

function u22.setFlag(a1, a2) -- Line: 281; upvalues: u22 (val)
    local v1, v2 = u22.flagParts(a1)
    local v3 = v1

    if v3 then
        v3 = false

        if typeof(a2) == "string" then
            v3 = v1:FindFirstChild(a2)
        end
    end

    if not v3 then
        return false
    end

    if not v3:IsA("ImageLabel") and not v3:IsA("ImageButton") then
        return false
    end

    v2.Image = v3.Image
    v2.Visible = true

    a1:SetAttribute("flag", a2)

    return true
end

local function flag(a1, a2) -- Line: 293; upvalues: u22 (val)
    if not u22.flagParts(a1) then
        return
    end

    local v1 = a2 and a2[4]

    if typeof(v1) ~= "string" or v1 == "" then
        local Attribute = a1.PrimaryPart:GetAttribute("Flag")
        v1 = not (typeof(Attribute) ~= "string") and not (Attribute == "") and Attribute
            or "England"
    end

    u22.setFlag(a1, v1)
end

local function badge(a1) -- Line: 305; upvalues: LocalPlayer (val)
    local p = a1:FindFirstChild("p")
    local g = p and p:FindFirstChild("g")
    local v1 = g and g:FindFirstChild("t")

    if v1 and v1:IsA("TextLabel") and a1:FindFirstChild("owner") then
        local v2 = tostring(LocalPlayer.UserId)
        v1.Text = ("ID - %*"):format((v2:sub(#v2 - 4, #v2)))
    end
end

function u22.decorModel(a1, a2) -- Line: 315; upvalues: u22 (val), flag (val), badge (val), u28 (val), u37 (val)
    local v1, v2, v3, v4, v5, v6
    local dispatch = 0

    while true do
        if dispatch < 2 then
            if not (dispatch < 1) then
                return nil
            end

            v4 = u22.source(a1)
            dispatch = if v4 then 2 else 1
        elseif dispatch < 9 then
            v5 = v4:Clone()
            flag(v5, a2)
            badge(v5)

            local dispatchExit = nil

            for i8, i9 in v5:GetDescendants() do
                local dispatch2 = 3

                while true do
                    if dispatch2 < 5 then
                        if dispatch2 < 4 then
                            if not i9:IsA("BaseScript") then
                                break
                            else
                                dispatch2 = 4
                            end
                        elseif i9.Name ~= "setcolor" then
                            break
                        else
                            dispatch2 = 5
                        end
                    elseif not (dispatch2 < 6) then
                        if not (dispatch2 < 7) then
                            i9.Parent:SetAttribute("followpart", true)
                            break
                        end

                        if not i9.Parent:IsA("Light") then
                            break
                        else
                            dispatch2 = 7
                        end
                    elseif not i9.Parent then
                        break
                    else
                        dispatch2 = 6
                    end
                end

                if dispatchExit then
                    break
                end
            end

            dispatch = 9
        else
            if not (dispatch < 27) then
                return v5
            end

            local dispatchExit2 = nil

            for i10, i11 in v5:GetDescendants() do
                local dispatch3 = 10

                while true do
                    if dispatch3 < 18 then
                        if dispatch3 < 12 then
                            if not (dispatch3 < 11) then
                                i11.Anchored = true
                                i11.CanCollide = false
                                i11.CanQuery = false
                                i11.CanTouch = false
                                i11.Massless = true
                                break
                            end

                            dispatch3 = if not i11:IsA("BasePart") then 12 else 11
                        elseif dispatch3 < 16 then
                            v1 = u28
                            v2 = nil
                            v3 = nil
                            local dispatchExit3 = nil

                            for i12, i13 in v1, v2, v3 do
                                local dispatch4 = 13

                                while true do
                                    if not (dispatch4 < 14) then
                                        v6 = true
                                        dispatchExit3 = 17
                                        break
                                    end

                                    if not i11:IsA(i13) then
                                        break
                                    else
                                        dispatch4 = 14
                                    end
                                end

                                if dispatchExit3 then
                                    break
                                end
                            end

                            dispatch3 = if dispatchExit3 == 17 then 17 else 16
                        elseif dispatch3 < 17 then
                            v6 = false
                            dispatch3 = 17
                        elseif v6 then
                            break
                        else
                            dispatch3 = 18
                        end
                    elseif dispatch3 < 23 then
                        if dispatch3 < 22 then
                            v1 = u37
                            v2 = nil
                            v3 = nil
                            local dispatchExit4 = nil

                            for i14, i15 in v1, v2, v3 do
                                local dispatch5 = 19

                                while true do
                                    if not (dispatch5 < 20) then
                                        v6 = true
                                        dispatchExit4 = 23
                                        break
                                    end

                                    if not i11:IsA(i15) then
                                        break
                                    else
                                        dispatch5 = 20
                                    end
                                end

                                if dispatchExit4 then
                                    break
                                end
                            end

                            dispatch3 = if dispatchExit4 == 23 then 23 else 22
                        else
                            v6 = false
                            dispatch3 = 23
                        end
                    elseif not (dispatch3 < 24) then
                        if not (dispatch3 < 25) then
                            i11:Destroy()
                            break
                        end

                        if i11:IsA("Attachment") then
                            break
                        else
                            dispatch3 = 25
                        end
                    elseif v6 then
                        break
                    else
                        dispatch3 = 24
                    end
                end

                if dispatchExit2 then
                    break
                end
            end

            dispatch = 27
        end
    end
end

function u22.setPrimary(a1, a2) -- Line: 342
    a1:PivotTo(a2 * (a1.PrimaryPart.CFrame:ToObjectSpace((a1:GetPivot()))))
end

local function addDecor(a1, a2, a3, a4) -- Line: 346; upvalues: u22 (val), remember (val)
    local v1 = false

    if typeof(a3[2]) == "table" then
        v1 = u22.surfaceRef(a1, a3[1])
    end

    if not v1 then
        return
    end

    local v2 = u22.decorModel(a2, a3)

    if not v2 then
        return
    end

    local success, err = pcall(function() -- Line: 355; upvalues: a3 (val)
        return CFrame.new(table.unpack(a3[2]))
    end)

    if not success then
        v2:Destroy()
        return
    end

    local v3 = a1.scale or 1

    if v3 ~= 1 then
        v2:ScaleTo((v2:GetScale()) * v3)

        err = (CFrame.new(err.Position * v3)) * err.Rotation
    end

    u22.setPrimary(v2, v1.CFrame * err)
    v2:SetAttribute("decorname", a2)
    v2:SetAttribute("decorkey", a4)

    if typeof(a3[3]) == "number" then
        v2:SetAttribute("ident", a3[3])
    end

    v2.Parent = a1.decorFolder
    remember(a1, v2, true)

    table.insert(
        a1.decors,
        {model = v2, name = a2, key = a4, ident = a3[3]}
    )
end

function u22.decorate(a1, a2) -- Line: 378; upvalues: u43 (val), u22 (val), addDecor (val)
    local v1 = nil

    for i, j in a1.decors, nil, v1 do
        if j.model then
            j.model:Destroy()
        end
    end

    table.clear(a1.decors)

    local keys = a2 and a2.keys

    if not a1.air and typeof(keys) == "table" then
        local v2, v3, v4, v5, v6
        v1 = nil
        local v7 = nil

        for k, n in u43, v1, v7 do
            v5 = a2[n]
            v6 = false

            if typeof(v5) == "table" then
                v6 = v5[keys[n]]
            end

            if typeof(v6) == "table" then
                v5 = {}

                for m in v6 do
                    if typeof(m) == "string" then
                        table.insert(v5, m)
                    end
                end

                table.sort(v5)

                v3 = nil
                v4 = nil

                for i5, i6 in v5, v3, v4 do
                    for i7, i8 in u22.placementsOf(v6[i6]) do
                        if typeof(i8) == "table" then
                            addDecor(v2, i6, i8, n)
                        end
                    end
                end
            end
        end
    end
end

local function bounds(a1, a2, a3) -- Line: 412
    local LookVector, RightVector, Size, UpVector, v1, v2, v3, v4
    local v5 = nil
    local v6 = nil
    local base = a1.base
    local v7 = nil
    local v8 = nil
    local v9, v10 = a3, a2

    for i in base, v7, v8 do
        if i.Parent and i.Transparency < 1 then
            if not v9 or i:IsDescendantOf(v9) then
                Size = i.Size
                v1 = math.min(Size.X, Size.Y, Size.Z)

                if not (v1 < math.max(Size.X, Size.Y, Size.Z) * 0.04) then
                    v1 = v10:ToObjectSpace(i.CFrame)
                    RightVector = v1.RightVector
                    UpVector = v1.UpVector
                    LookVector = v1.LookVector
                    v2 = Vector3.new((math.abs(RightVector.X)) * Size.X + (math.abs(UpVector.X)) * Size.Y + (math.abs(LookVector.X)) * Size.Z, (math.abs(RightVector.Y)) * Size.X + (math.abs(UpVector.Y)) * Size.Y + (math.abs(LookVector.Y)) * Size.Z, (math.abs(RightVector.Z)) * Size.X + (math.abs(UpVector.Z)) * Size.Y + (math.abs(LookVector.Z)) * Size.Z)
                        * 0.5
                    v3 = v1.Position - v2
                    v4 = v1.Position + v2
                    v5 = v5 and v5:Min(v3) or v3
                    v6 = v6 and v6:Max(v4) or v4
                end
            end
        end
    end

    return v5, v6
end

function u22.place(a1, a2, a3, a4) -- Line: 436; upvalues: bounds (val)
    local v1, v2, v3, v4
    local model = a1.model
    local LookVector = a3 or a2.LookVector
    local v5 = Vector3.new(LookVector.X, 0, LookVector.Z)

    if v5.Magnitude < 0.001 then
        v5 = Vector3.new(0, 0, -1)
    end

    local u25 = CFrame.lookAt(a2.Position, a2.Position + v5.Unit)
    local hull = a1.parts.hull

    local function settle() -- Line: 445; upvalues: bounds (upval), a1 (val), u25 (val), hull (val), model (val)
        local v1, v2 = bounds(a1, u25, hull)
        local v3 = bounds(a1, u25)

        if v1 and v3 then
            local v4 = (v1 + v2) * 0.5
            model:PivotTo((model:GetPivot()) + (u25:VectorToWorldSpace((Vector3.new(-v4.X, -v3.Y, -v4.Z)))))
        end
    end

    model:PivotTo(u25)
    settle()

    a1.scale = 1
    local v6, v7 = bounds(a1, u25)

    if v6 and a4 then
        v1 = math.max(-v6.X, v7.X)
        v2 = math.max(-v6.Z, v7.Z)
        v3 = math.sqrt(v1 * v1 + v2 * v2)
        v2 = a4 * 1.45

        if v2 < v3 then
            a1.scale = v2 / v3
            model:ScaleTo((model:GetScale()) * a1.scale)
            settle()
        end
    end

    v1, v2 = bounds(a1, u25, hull)
    v3, v4 = bounds(a1, u25)
    v6 = v3
    v7 = v4

    if v1 and v6 then
        v3 = (v1.X + v2.X) * 0.5
        v4 = (v1.Z + v2.Z) * 0.5
        a1.centre = u25:PointToWorldSpace((Vector3.new(v3, (v6.Y + v7.Y) * 0.5, v4)))
        a1.size = Vector3.new(math.max(v3 - v6.X, v7.X - v3) * 2, v7.Y - v6.Y, (math.max(v4 - v6.Z, v7.Z - v4)) * 2)
        a1.forward = u25.LookVector
    end
end

function u22.build(a1, a2, a3) -- Line: 480; upvalues: u22 (val), assemble (val), slim (val), remember (val)
    local hullstr = a1 and a1.hullstr

    if typeof(hullstr) ~= "string" then
        return nil
    end

    local v1 = u22.isAir(hullstr)
    local keys = a3 and a3.keys
    local v2, v3 = assemble(hullstr, not (typeof(keys) ~= "table") and keys.turretdecor or a1.turretstr, not (typeof(keys) ~= "table") and keys.gundecor or a1.gunstr, v1)

    if not v2 then
        return nil
    end

    slim(v2)

    local v4 = {
        model = v2,
        parts = v3,
        base = {},
        decors = {},
        air = v1,
        sd = a1,
        entry = a2,
    }
    remember(v4, v2, true)

    local Folder = Instance.new("Folder")
    Folder.Name = "Decors"
    Folder.Parent = v2
    v4.decorFolder = Folder

    u22.decorate(v4, a3)
    u22.paint(v4, u22.colourFor(a1, a2), a1.camo)

    return v4
end

function u22.destroy(a1) -- Line: 505
    if a1 and a1.model then
        a1.model:Destroy()
    end
end

return u22