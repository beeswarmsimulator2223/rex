-- Script path: game:GetService("ReplicatedStorage").DistanceFade
-- Decompile time: 357.34 ms

local LocalPlayer = game.Players.LocalPlayer
local u3 = {}
u3.__index = u3
local u4 = {
    DistanceOuter = 40,
    DistanceInner = 10,
    EffectRadius = 40,
    EffectRadiusMin = 0,
    EdgeDistanceCalculations = false,
    Texture = "rbxassetid://18838056070",
    TextureTransparency = 0,
    TextureTransparencyMin = 1,
    BackgroundTransparency = 1,
    BackgroundTransparencyMin = 1,
}
u4.TextureColor = Color3.fromRGB(255, 255, 255)
u4.BackgroundColor = Color3.fromRGB(255, 255, 255)
u4.TextureSize = Vector2.new(8, 8)
u4.TextureOffset = Vector2.new(0, 0)
u4.ZOffset = 0
u4.AlwaysOnTop = false
u4.Brightness = 1
u4.LightInfluence = 0
u4.MaxDistance = 1000
u4.PixelsPerStud = 100
u4.SizingMode = Enum.SurfaceGuiSizingMode.PixelsPerStud

local function SetUpFolders(a1) -- Line: 31
    if a1.WorkspaceFolder == nil then
        local DistanceFade_SurfaceParts = game.Workspace:FindFirstChild("DistanceFade_SurfaceParts")

        if DistanceFade_SurfaceParts ~= nil then
            a1.WorkspaceFolder = DistanceFade_SurfaceParts
            return
        end

        a1.WorkspaceFolder = Instance.new("Folder")
        a1.WorkspaceFolder.Name = "DistanceFade_SurfaceParts"
        a1.WorkspaceFolder.Parent = workspace
    end
end

function u3.new() -- Line: 45; upvalues: u3 (val), u4 (val)
    local v1 = {Settings = {}, FaceSettings = {}, TargetParts = {}}
    setmetatable(v1, u3)

    v1.Settings = {}

    for i, j in u4 do
        v1.Settings[i] = j
    end

    if v1.WorkspaceFolder == nil then
        local DistanceFade_SurfaceParts = game.Workspace:FindFirstChild("DistanceFade_SurfaceParts")

        if DistanceFade_SurfaceParts ~= nil then
            v1.WorkspaceFolder = DistanceFade_SurfaceParts
            return v1
        end

        v1.WorkspaceFolder = Instance.new("Folder")
        v1.WorkspaceFolder.Name = "DistanceFade_SurfaceParts"
        v1.WorkspaceFolder.Parent = workspace
    end

    return v1
end

function u3.UpdateSettings(a1, a2) -- Line: 63; upvalues: u4 (val)
    if a1.Settings == nil then
        a1.Settings = {}
    end

    if a2 == nil then
        for k, n in u4 do
            a1.Settings[k] = n
        end

        return
    end

    assert(type(a2) == "table", "Expected table as parameter")

    for i, j in u4 do
        if a2[i] ~= nil then
            a1.Settings[i] = a2[i]
        elseif a1.Settings[i] == nil then
            a1.Settings[i] = j
        end
    end
end

function u3.UpdateFaceSettings(a1, a2, a3, a4) -- Line: 85; types: a1: table, a2: userdata
    local v1

    if a1.FaceSettings[a2] == nil then
        a1.FaceSettings[a2] = {}
    end

    if a1.FaceSettings[a2][a3] == nil then
        v1 = a1.FaceSettings[a2]
        v1[a3] = {}
    end

    if a4 == nil then
        v1 = a1.FaceSettings[a2]
        v1[a3] = nil

        return
    end

    assert(type(a4) == "table", "Expected table as parameter")

    for k, v in pairs(a4) do
        a1.FaceSettings[a2][a3][k] = v
    end
end

local function GetNormalDirection(a1, a2) -- Line: 104
    local v1 = nil

    if a1 == Enum.NormalId.Front then
        return a2.CFrame.LookVector
    end

    if a1 == Enum.NormalId.Back then
        return -a2.CFrame.LookVector
    end

    if a1 == Enum.NormalId.Left then
        return -a2.CFrame.RightVector
    end

    if a1 == Enum.NormalId.Right then
        return a2.CFrame.RightVector
    end

    if a1 == Enum.NormalId.Top then
        return a2.CFrame.UpVector
    end

    if a1 == Enum.NormalId.Bottom then
        v1 = -a2.CFrame.UpVector
    end

    return v1
end

local function GetNormalOffset(a1, a2) -- Line: 124
    local v1 = Vector3.new()
    local v2 = CFrame.new()

    if a1 == Enum.NormalId.Front then
        return a2.Size.Z / 2 * a2.CFrame.LookVector, (CFrame.Angles(0, 0, 0))
    end

    if a1 == Enum.NormalId.Back then
        return a2.Size.Z / 2 * -a2.CFrame.LookVector, (CFrame.Angles(0, 3.141592653589793, 0))
    end

    if a1 == Enum.NormalId.Left then
        return a2.Size.X / 2 * -a2.CFrame.RightVector, (CFrame.Angles(0, 1.5707963267948966, 0))
    end

    if a1 == Enum.NormalId.Right then
        return a2.Size.X / 2 * a2.CFrame.RightVector, (CFrame.Angles(0, -1.5707963267948966, 0))
    end

    if a1 == Enum.NormalId.Top then
        return a2.Size.Y / 2 * a2.CFrame.UpVector, (CFrame.Angles(1.5707963267948966, 0, 0))
    end

    if a1 == Enum.NormalId.Bottom then
        v1 = a2.Size.Y / 2 * -a2.CFrame.UpVector
        v2 = CFrame.Angles(-1.5707963267948966, 0, 0)
    end

    return v1, v2
end

local function GetSidePositionsOfPartAlongNormal(a1, a2, a3, a4) -- Line: 151
    local v1
    local v2 = nil
    local v3 = nil
    local RightVector = nil
    local UpVector = nil
    local v4 = nil

    if a3 == Enum.NormalId.Front or a3 == Enum.NormalId.Back then
        v2 = a4.X / 2
        v3 = a4.Y / 2
        v1 = a4.Z / 2
        RightVector = not (a3 ~= Enum.NormalId.Front) and a2.RightVector
            or -a2.RightVector
        UpVector = a2.UpVector
        v4 = not (a3 ~= Enum.NormalId.Front) and a2.LookVector * v1
            or -a2.LookVector * v1
    elseif a3 == Enum.NormalId.Left or a3 == Enum.NormalId.Right then
        v2 = a4.Z / 2
        v3 = a4.Y / 2
        v1 = a4.X / 2
        RightVector = not (a3 ~= Enum.NormalId.Left) and a2.LookVector
            or -a2.LookVector
        UpVector = a2.UpVector
        v4 = not (a3 ~= Enum.NormalId.Left) and -a2.RightVector * v1
            or a2.RightVector * v1
    elseif a3 == Enum.NormalId.Top or a3 == Enum.NormalId.Bottom then
        v2 = a4.X / 2
        v3 = a4.Z / 2
        v1 = a4.Y / 2
        RightVector = a2.RightVector
        UpVector = not (a3 ~= Enum.NormalId.Top) and -a2.LookVector or a2.LookVector
        v4 = not (a3 ~= Enum.NormalId.Top) and a2.UpVector * v1
            or -a2.UpVector * v1
    end

    v1 = a1 + v4

    return {
        Left = v1 - RightVector * v2,
        Right = v1 + RightVector * v2,
        Top = v1 + UpVector * v3,
        Bottom = v1 - UpVector * v3,
    }
end

local function ToNormalSpace(a1, a2, a3) -- Line: 196
    local v1 = a1:PointToObjectSpace(a2)

    if a3 == Enum.NormalId.Front then
        return v1
    end

    if a3 == Enum.NormalId.Back then
        return (Vector3.new(-v1.X, v1.Y, v1.Z))
    end

    if a3 == Enum.NormalId.Left then
        return (Vector3.new(-v1.Z, v1.Y, v1.X))
    end

    if a3 == Enum.NormalId.Right then
        return (Vector3.new(v1.Z, v1.Y, v1.X))
    end

    if a3 == Enum.NormalId.Top then
        return (Vector3.new(v1.X, v1.Z, v1.Y))
    end

    return (Vector3.new(v1.X, -v1.Z, v1.Y))
end

local function NewTile() -- Line: 217
    local Frame = Instance.new("Frame")
    Frame.BackgroundTransparency = 1
    local Frame_2 = Instance.new("Frame")
    Frame_2.BackgroundTransparency = 1
    Frame_2.ClipsDescendants = true
    Frame_2.AnchorPoint = Vector2.new(0.5, 0.5)
    Frame_2.Position = UDim2.new(0.5, 0, 0.5, 0)
    Frame_2.Size = UDim2.new(1, 0, 1, 0)
    Frame_2.Name = "ScaleFrame"
    Frame_2.Parent = Frame
    local ImageLabel = Instance.new("ImageLabel")
    ImageLabel.BackgroundTransparency = 1
    ImageLabel.Parent = Frame_2
    ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5)
    ImageLabel.Position = UDim2.new(0.5, 0, 0.5, 0)
    ImageLabel.Size = UDim2.new(9, 0, 9, 0)
    ImageLabel.ScaleType = Enum.ScaleType.Tile
    ImageLabel.TileSize = UDim2.new(0.111, 0, 0.111, 0)

    return Frame
end

local function CreateGrid(a1, a2) -- Line: 239; upvalues: NewTile (val)
    local v1
    local v2 = {}

    for i = 1, 4 do
        for j = 1, 4 do
            v1 = NewTile()
            v1.Parent = a2.ScaleFrame
            v1.Size = UDim2.new(0.25, 0, 0.25, 0)
            v1.Position = UDim2.new((j - 1) * 0.25, 0, (i - 1) * 0.25, 0)
            v1.BorderSizePixel = 0

            table.insert(v2, v1)

            v1.Name = tostring(#v2)
        end
    end

    return v2
end

local function ApplyCircularGradient(a1) -- Line: 257
    local UIGradient, v1, v2
    local v3 = {45, [4] = 135, [13] = -45, [16] = -135}
    local v4 = {
        [2] = 75,
        [3] = 105,
        [5] = 15,
        [8] = 165,
        [9] = -15,
        [12] = -165,
        [14] = -75,
        [15] = -105,
    }
    local v5 = #a1

    for i = 1, v5 do
        v1 = a1[i]
        v2 = false

        for j, k in v3 do
            if j == i then
                UIGradient = Instance.new("UIGradient")
                UIGradient.Parent = v1.ScaleFrame.ImageLabel
                UIGradient.Rotation = k
                v2 = true
                break
            end
        end

        if not v2 then
            for n, m in v4 do
                if n == i then
                    v2 = Instance.new("UIGradient")
                    v2.Parent = v1.ScaleFrame.ImageLabel
                    v2.Rotation = m
                    break
                end
            end
        end
    end
end

local function SetUpSurface(a1, a2, a3)
    -- Line: 299
    -- upvalues: GetNormalOffset (val), CreateGrid (val), ApplyCircularGradient (val)
    local Part = Instance.new("Part")
    Part.Transparency = 1
    Part.Parent = a3.WorkspaceFolder
    Part.Size = Vector3.new(0, 0, 0)
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanTouch = false
    Part.CanQuery = false
    Part.Locked = true
    local v1, v2 = GetNormalOffset(a2, a1)
    Part.CFrame = a1.CFrame * CFrame.new(v1) * v2
    local SurfaceGui = Instance.new("SurfaceGui")
    SurfaceGui.ResetOnSpawn = false
    SurfaceGui.ClipsDescendants = true
    SurfaceGui.Parent = game.Players.LocalPlayer.PlayerGui
    SurfaceGui.Adornee = Part
    SurfaceGui.Face = Enum.NormalId.Front
    SurfaceGui.SizingMode = Enum.SurfaceGuiSizingMode.PixelsPerStud
    SurfaceGui.PixelsPerStud = 1000
    v1 = Instance.new("Frame")
    v1.Size = UDim2.new(1, 0, 1, 0)
    v1.AnchorPoint = Vector2.new(0.5, 0.5)
    v1.Position = UDim2.new(0.5, 0, 0.5, 0)
    v1.BackgroundTransparency = 1
    v1.Name = "ScaleFrame"
    v1.Parent = SurfaceGui
    SurfaceGui.Enabled = false
    local EffectResolution = a3.Settings.EffectResolution

    ApplyCircularGradient(CreateGrid(EffectResolution, SurfaceGui), EffectResolution)

    return Part, SurfaceGui
end

function u3.AddFace(a1, a2, a3) -- Line: 335; upvalues: SetUpSurface (val); types: a1: table, a2: userdata
    if a3 == nil then
        a3 = Enum.NormalId.Front
    end

    local v1, v2 = SetUpSurface(a2, a3, a1)
    local v3 = {SurfaceNormal = a3, SurfacePart = v1, SurfaceGui = v2}

    if a1.TargetParts[a2] == nil then
        a1.TargetParts[a2] = {}
    end

    a1.TargetParts[a2][a3] = v3
end

function u3.RemoveFace(a1, a2, a3) -- Line: 351; types: a1: table, a2: userdata
    if a3 == nil then
        a3 = Enum.NormalId.Front
    end

    if a1.TargetParts[a2] == nil then
        return
    end

    local v1 = a1.TargetParts[a2][a3]

    if v1 == nil then
        return
    end

    v1.SurfacePart:Destroy()
    v1.SurfaceGui:Destroy()

    local v2 = a1.TargetParts[a2]
    v2[a3] = nil

    if next(a1.TargetParts[a2]) == nil then
        a1.TargetParts[a2] = nil

        if a1.WorkspaceFolder ~= nil and #a1.WorkspaceFolder:GetChildren() == 0 then
            a1.WorkspaceFolder:Destroy()

            a1.WorkspaceFolder = nil
        end
    end
end

function u3.Clear(a1) -- Line: 372
    local v1 = nil
    local v2 = nil
    local v3 = a1

    for i, j in a1.TargetParts, v1, v2 do
        for k, n in j do
            n.SurfacePart:Destroy()
            n.SurfaceGui:Destroy()
        end
    end

    if v3.WorkspaceFolder ~= nil and #v3.WorkspaceFolder:GetChildren() == 0 then
        v3.WorkspaceFolder:Destroy()

        v3.WorkspaceFolder = nil
    end

    table.clear(v3.TargetParts)
end

local u55 = {
    {OffsetX = 3, OffsetY = 3},
    {OffsetX = 2, OffsetY = 3},
    {OffsetX = 1, OffsetY = 3},
    {OffsetX = 0, OffsetY = 3},
    {OffsetX = 3, OffsetY = 2},
    {OffsetX = 2, OffsetY = 2},
    {OffsetX = 1, OffsetY = 2},
    {OffsetX = 0, OffsetY = 2},
    {OffsetX = 3, OffsetY = 1},
    {OffsetX = 2, OffsetY = 1},
    {OffsetX = 1, OffsetY = 1},
    {OffsetX = 0, OffsetY = 1},
    {OffsetX = 3, OffsetY = 0},
    {OffsetX = 2, OffsetY = 0},
    {OffsetX = 1, OffsetY = 0},
    {OffsetX = 0, OffsetY = 0},
}

local function UpdateTextureOffset(a1, a2, a3, a4) -- Line: 455
    local function ConvertToRange(a1, a2) -- Line: 456
        local v1 = math.abs(a1) / a2 % 1

        if a1 < 0 then
            return -v1
        end

        return v1
    end

    local v1 = math.abs(a1) / a3 % 1
    local v2 = if not (a1 < 0) then v1 else -v1
    local v3 = math.abs(a2) / a4 % 1

    return UDim2.new(0.5 + v2 * a3, 0, 0.5 + (if not (a2 < 0) then v3 else -v3) * a4, 0)
end

local function AdjustGradientOffset(a1, a2) -- Line: 469
    local v1 = math.rad(a1.Rotation)
    local v2 = math.cos(v1)
    local v3 = math.sin(v1)

    return Vector2.new(a2.X * v2 - a2.Y * v3, a2.X * v3 + a2.Y * v2)
end

function UpdateSideGradient(a1) -- Line: 479
    local new, v1, v2, v3
    local UIGradient = a1.ScaleFrame.ImageLabel.UIGradient
    local Size = a1.ScaleFrame.Size
    local Position = a1.ScaleFrame.ImageLabel.Position
    local v4 = -(Position.X.Scale + 0.5) / 200

    if a1.Name == "2" or a1.Name == "3" or a1.Name == "14" or a1.Name == "15" then
        v4 = 0
    end

    local v5 = -(Position.Y.Scale + 0.5) / 200

    if a1.Name == "5" or a1.Name == "8" or a1.Name == "9" or a1.Name == "12" then
        v5 = 0
    end

    if a1.Name == "5" or a1.Name == "9" then
        v4 = v4 + 0.01
    end

    if a1.Name == "2" or a1.Name == "3" then
        v5 = v5 + 0.01
    end

    local v6 = (Position.X.Scale - 0.5) / 9 + v4
    v4 = (Position.Y.Scale - 0.5) / 9 + v5

    if a1.Name == "12" or a1.Name == "9" or a1.Name == "2" or a1.Name == "3" then
        v4 = -v4
    end

    if a1.Name == "5" or a1.Name == "9" or a1.Name == "15" or a1.Name == "3" then
        v6 = -v6
    end

    if a1.Name == "2" or a1.Name == "3" or a1.Name == "14" or a1.Name == "15" then
        v5 = v6
        v6 = v4
        v4 = v5
    end

    local v7 = {
        NumberSequenceKeypoint.new(0, 1),
        NumberSequenceKeypoint.new(0.444, 1),
        NumberSequenceKeypoint.new(0.466, 1),
        NumberSequenceKeypoint.new(0.555, 0),
        (NumberSequenceKeypoint.new(1, 0)),
    }
    local v8 = {}
    local v9 = #v7

    for i = 1, v9 do
        v1 = v7[i]
        v2 = v1.Time + v6
        new = NumberSequenceKeypoint.new
        v3 = math.clamp(v2, 0, 1)
        v8[i] = (new(v3, v1.Value))
    end

    if 0 < v8[1].Time then
        table.insert(v8, 1, (NumberSequenceKeypoint.new(0, v8[1].Value)))
    end

    if v8[#v8].Time < 1 then
        table.insert(v8, (NumberSequenceKeypoint.new(1, v8[#v8].Value)))
    end

    for j, k in v8 do
        if k.Time < 0 then
            k.Time = 0
        elseif 1 < k.Time then
            k.Time = 1
        end
    end

    UIGradient.Transparency = NumberSequence.new(v8)
    local v10 = Vector2.new(-v4 / 4, 0)
    v8 = math.rad(UIGradient.Rotation)
    v6 = math.cos(v8)
    v7 = math.sin(v8)
    UIGradient.Offset = Vector2.new(v10.X * v6 - v10.Y * v7, v10.X * v7 + v10.Y * v6)
end

function UpdateCornerGradient(a1) -- Line: 545
    local new, v1, v2
    local UIGradient = a1.ScaleFrame.ImageLabel.UIGradient
    local Size = a1.ScaleFrame.Size
    local Position = a1.ScaleFrame.ImageLabel.Position
    local v3 = -(Position.X.Scale + 0.5) / 75
    local v4 = -(Position.Y.Scale + 0.5) / 75
    local v5 = (Position.X.Scale - 0.5) / 9 + v3
    v3 = (Position.Y.Scale - 0.5) / 9 + v4

    if a1.Name == "13" or a1.Name == "1" then
        v5 = -v5
    end

    if a1.Name == "1" or a1.Name == "4" then
        v3 = -v3
    end

    v4 = 0

    if a1.Name == "1" then
        v4 = -0.015
    elseif a1.Name == "4" then
        v4 = 0.0025
    elseif a1.Name == "16" then
        v4 = 0.02
    elseif a1.Name == "13" then
        v4 = 0.0025
    end

    local v6 = (v5 + v3) / 1.4142135623730951 + v4
    local v7 = (v5 + v3) / 1.4142135623730951 + v4
    v5 = {
        NumberSequenceKeypoint.new(0, 1),
        NumberSequenceKeypoint.new(0.444, 1),
        NumberSequenceKeypoint.new(0.51, 1),
        NumberSequenceKeypoint.new(0.555, 0.2),
        (NumberSequenceKeypoint.new(1, 0.2)),
    }
    v4 = {}
    local v8 = #v5

    for i = 1, v8 do
        v3 = v5[i]
        v1 = v3.Time + v6
        new = NumberSequenceKeypoint.new
        v2 = math.clamp(v1, 0, 1)
        v4[i] = (new(v2, v3.Value))
    end

    if 0 < v4[1].Time then
        table.insert(v4, 1, (NumberSequenceKeypoint.new(0, v4[1].Value)))
    end

    if v4[#v4].Time < 1 then
        table.insert(v4, (NumberSequenceKeypoint.new(1, v4[#v4].Value)))
    end

    if a1.Name == "1" then
        v5 = {}

        for j, k in v4 do
            if k.Time == 1 then
                for n = 1, j do
                    table.insert(v5, v4[n])
                end

                v4 = v5
                break
            end
        end
    elseif a1.Name == "4" then
        v5 = {}

        for m, i5 in v4 do
            if i5.Time == 1 then
                for i6 = 1, m do
                    table.insert(v5, v4[i6])
                end

                v4 = v5
                break
            end
        end
    end

    for i7, i8 in v4 do
        if i8.Time < 0 then
            i8.Time = 0
        elseif 1 < i8.Time then
            i8.Time = 1
        end
    end

    UIGradient.Transparency = NumberSequence.new(v4)
    local v9 = Vector2.new(-v7 / 4, 0)
    v4 = math.rad(UIGradient.Rotation)
    v6 = math.cos(v4)
    local v10 = math.sin(v4)
    UIGradient.Offset = Vector2.new(v9.X * v6 - v9.Y * v10, v9.X * v10 + v9.Y * v6)
end

local function setProp(a1, a2, a3, a4) -- Line: 623
    if a4[a2] ~= a3 then
        a4[a2] = a3
        a1[a2] = a3
    end
end

function u3.Step(a1, a2)
    -- Line: 630
    -- upvalues: LocalPlayer (val), GetNormalOffset (val), GetNormalDirection (val)
    -- upvalues: GetSidePositionsOfPartAlongNormal (val), ToNormalSpace (val), u55 (val), UpdateTextureOffset (val)
    -- types: a1: table, a2: vector?
    local AlwaysOnTop, Brightness, CFrame_2, GuiCache, ImageLabel, LightInfluence, Magnitude_2, Magnitude_3,
        Magnitude_4, Magnitude_5, Magnitude_6, MaxDistance, PixelsPerStud, Position_2, SizingMode, SurfaceGui,
        SurfacePart, ZOffset, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19,
        v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30

    if a1.WorkspaceFolder == nil then
        local DistanceFade_SurfaceParts = game.Workspace:FindFirstChild("DistanceFade_SurfaceParts")

        if DistanceFade_SurfaceParts == nil then
            a1.WorkspaceFolder = Instance.new("Folder")
            a1.WorkspaceFolder.Name = "DistanceFade_SurfaceParts"
            a1.WorkspaceFolder.Parent = workspace
        else
            a1.WorkspaceFolder = DistanceFade_SurfaceParts
        end
    end

    local Settings = a1.Settings

    if Settings.EffectRadius < Settings.EffectRadiusMin then
        Settings.EffectRadiusMin = Settings.EffectRadius
    end

    if Settings.DistanceOuter < Settings.DistanceInner then
        Settings.DistanceInner = Settings.DistanceOuter
    end

    if a2 ~= nil then
        v1 = a2
    else
        local v31 = workspace.Drones:FindFirstChild("Drone" .. LocalPlayer.Name)
        v27 = workspace.Vehicles:FindFirstChild("Chassis" .. LocalPlayer.Name)
        v1 = v31 and v31:GetPivot().Position
            or v27 and v27:GetPivot().Position
                or workspace.CurrentCamera.CFrame.Position
    end

    v27 = nil
    local v32 = nil
    local v33 = a1

    for i, j in a1.TargetParts, v27, v32 do
        v30 = nil
        v2 = nil

        for k, n in j, v30, v2 do
            v3 = {}

            if v33.FaceSettings[i] ~= nil and v33.FaceSettings[i][k] ~= nil then
                for m, i5 in Settings do
                    v3[m] = i5

                    if v33.FaceSettings[i][k][m] ~= nil then
                        v3[m] = v33.FaceSettings[i][k][m]
                    end
                end
            end

            v4 = Settings

            if next(v3) ~= nil then
                v4 = v3
            end

            SurfacePart = n.SurfacePart
            SurfaceGui = n.SurfaceGui
            GuiCache = n.GuiCache

            if GuiCache == nil then
                n.GuiCache = {}
            end

            v6 = i.Size.Magnitude * 0.5
            v7 = (v1 - i.Position).Magnitude - v6

            if not (v4.DistanceOuter < v7) then
                ZOffset = v4.ZOffset

                if GuiCache.ZOffset ~= ZOffset then
                    GuiCache.ZOffset = ZOffset
                    SurfaceGui.ZOffset = ZOffset
                end

                AlwaysOnTop = v4.AlwaysOnTop

                if GuiCache.AlwaysOnTop ~= AlwaysOnTop then
                    GuiCache.AlwaysOnTop = AlwaysOnTop
                    SurfaceGui.AlwaysOnTop = AlwaysOnTop
                end

                Brightness = v4.Brightness

                if GuiCache.Brightness ~= Brightness then
                    GuiCache.Brightness = Brightness
                    SurfaceGui.Brightness = Brightness
                end

                LightInfluence = v4.LightInfluence

                if GuiCache.LightInfluence ~= LightInfluence then
                    GuiCache.LightInfluence = LightInfluence
                    SurfaceGui.LightInfluence = LightInfluence
                end

                MaxDistance = v4.MaxDistance

                if GuiCache.MaxDistance ~= MaxDistance then
                    GuiCache.MaxDistance = MaxDistance
                    SurfaceGui.MaxDistance = MaxDistance
                end

                PixelsPerStud = v4.PixelsPerStud

                if GuiCache.PixelsPerStud ~= PixelsPerStud then
                    GuiCache.PixelsPerStud = PixelsPerStud
                    SurfaceGui.PixelsPerStud = PixelsPerStud
                end

                SizingMode = v4.SizingMode

                if GuiCache.SizingMode ~= SizingMode then
                    GuiCache.SizingMode = SizingMode
                    SurfaceGui.SizingMode = SizingMode
                end

                CFrame_2 = i.CFrame
                v7, v8 = GetNormalOffset(n.SurfaceNormal, i)
                v6 = GetNormalDirection(n.SurfaceNormal, i)
                v9 = v1 - (i.Position + v7)
                v10 = v9 - v6 * (v9:Dot(v6))
                v9 = i.Position + v10 + v7
                v10 = i.CFrame * CFrame.new(v7) * v8
                SurfacePart.CFrame = (CFrame.new(v9))
                    * CFrame.fromMatrix(Vector3.new(), v10.RightVector, v10.UpVector)
                Magnitude_2 = (v1 - SurfacePart.Position).Magnitude
                v9 = GetSidePositionsOfPartAlongNormal(i.Position, i.CFrame, n.SurfaceNormal, i.Size)

                if v4.EdgeDistanceCalculations then
                    v8 = (1 / 0)
                    v7 = ToNormalSpace((CFrame.new(v9.Top)) * (i.CFrame - i.CFrame.Position), v1, n.SurfaceNormal)
                    Magnitude_3 = Vector3.new(0, v7.Y, v7.Z).Magnitude

                    if Magnitude_3 < v8 then
                        v8 = Magnitude_3
                    end

                    v7 = ToNormalSpace((CFrame.new(v9.Bottom)) * (i.CFrame - i.CFrame.Position), v1, n.SurfaceNormal)
                    Magnitude_4 = Vector3.new(0, v7.Y, v7.Z).Magnitude

                    if Magnitude_4 < v8 then
                        v8 = Magnitude_4
                    end

                    v7 = ToNormalSpace((CFrame.new(v9.Left)) * (i.CFrame - i.CFrame.Position), v1, n.SurfaceNormal)
                    Magnitude_5 = Vector3.new(v7.X, 0, v7.Z).Magnitude

                    if Magnitude_5 < v8 then
                        v8 = Magnitude_5
                    end

                    v7 = ToNormalSpace((CFrame.new(v9.Right)) * (i.CFrame - i.CFrame.Position), v1, n.SurfaceNormal)
                    Magnitude_6 = Vector3.new(v7.X, 0, v7.Z).Magnitude

                    if Magnitude_6 < v8 then
                        v8 = Magnitude_6
                    end

                    if v8 < Magnitude_2 then
                        Magnitude_2 = v8
                    end
                end

                v11 = 1 / (v4.TextureSize.X * 2 / v4.EffectRadius)

                if Magnitude_2 < v4.DistanceInner then
                    if GuiCache.Enabled ~= true then
                        GuiCache.Enabled = true
                        SurfaceGui.Enabled = true
                    end

                    v10 = v4.EffectRadius / v11
                    v13 = v4.TextureSize.X * 2 / v4.EffectRadius
                    v14 = (v4.EffectRadiusMin
                        + (v4.EffectRadius - v4.EffectRadiusMin) * v11 * v13)
                        * 2
                    SurfacePart.Size = Vector3.new(v14, v14, SurfacePart.Size.Z)
                    v14 = GetSidePositionsOfPartAlongNormal(SurfacePart.Position, SurfacePart.CFrame, Enum.NormalId.Front, SurfacePart.Size)
                    v13 = {
                        Left = ToNormalSpace(i.CFrame, v9.Left, n.SurfaceNormal),
                        Right = ToNormalSpace(i.CFrame, v9.Right, n.SurfaceNormal),
                        Top = ToNormalSpace(i.CFrame, v9.Top, n.SurfaceNormal),
                        Bottom = ToNormalSpace(i.CFrame, v9.Bottom, n.SurfaceNormal),
                    }
                    v9 = {
                        Left = ToNormalSpace(i.CFrame, v14.Left, n.SurfaceNormal),
                        Right = ToNormalSpace(i.CFrame, v14.Right, n.SurfaceNormal),
                        Top = ToNormalSpace(i.CFrame, v14.Top, n.SurfaceNormal),
                        Bottom = ToNormalSpace(i.CFrame, v14.Bottom, n.SurfaceNormal),
                    }
                    v14 = 1
                    v15 = 1

                    if v9.Left.X < v13.Left.X then
                        v14 = 1 - (v13.Left.X - v9.Left.X) / SurfacePart.Size.X
                    end

                    if v13.Right.X < v9.Right.X then
                        v15 = 1
                            - (v9.Right.X - v13.Right.X) / SurfacePart.Size.X
                    end

                    v16 = 1
                    v17 = 1

                    if v9.Bottom.Y < v13.Bottom.Y then
                        v17 = 1
                            - (v13.Bottom.Y - v9.Bottom.Y) / SurfacePart.Size.Y
                    end

                    if v13.Top.Y < v9.Top.Y then
                        v16 = 1 - (v9.Top.Y - v13.Top.Y) / SurfacePart.Size.Y
                    end

                    if v16 < 0 or v17 < 0 or v14 < 0 then
                        if GuiCache.Enabled ~= false then
                            GuiCache.Enabled = false
                            SurfaceGui.Enabled = false
                        end
                    elseif not (v15 < 0) then
                        v5 = 1 - (1 - v14 + (1 - v15))
                        v18 = 1 - (1 - v16 + (1 - v17))
                        v19 = if not (v14 <= v15) then -1 else 1
                        v20 = if not (v17 <= v16) then -1 else 1
                        v21 = SurfacePart.Size * Vector3.new(v5, v18, 1)

                        if not (v15 < 1) or not (v14 < 1) then
                            v22 = (SurfacePart.Size.X - v21.X) / 2 * v19
                        else
                            v23 = (v15 - v14) * 2
                            v22 = (SurfacePart.Size.X - v21.X) / 2 * v23
                            v24 = (v9.Right.X + v9.Left.X) / 2
                            v25 = (v13.Right.X + v13.Left.X) / 2
                            v26 = math.abs(v13.Right.X - v13.Left.X)
                            v22 = v22 - (v24 + v22 + v21.X - (v25 + v26))
                            v19 = v23 / ((1 - (v15 + v14 - 1)) * 2)
                        end

                        if not (v16 < 1) or not (v17 < 1) then
                            v23 = (SurfacePart.Size.Y - v21.Y) / 2 * v20
                        else
                            v15 = (v16 - v17) * 2
                            v23 = (SurfacePart.Size.Y - v21.Y) / 2 * v15
                            v14 = (v9.Top.Y + v9.Bottom.Y) / 2
                            v24 = (v13.Top.Y + v13.Bottom.Y) / 2
                            v25 = math.abs(v13.Top.Y - v13.Bottom.Y)
                            v23 = v23 - (v14 + v23 + v21.Y - (v24 + v25))
                            v20 = v15 / ((1 - (v16 + v17 - 1)) * 2)
                        end

                        SurfacePart.CFrame = SurfacePart.CFrame * CFrame.new(v22, v23, 0)
                        SurfacePart.Size = v21
                        SurfaceGui.ScaleFrame.Size = UDim2.new(1 / v5, 0, 1 / v18, 0)
                        SurfaceGui.ScaleFrame.Position = UDim2.new(0.5 - (1 - 1 / v5) / 2 * v19, 0, 0.5 - (1 - 1 / v18) / 2 * v20, 0)
                        v23 = 1

                        if v11 > 1 then
                            v23 = v11
                        end

                        v22 = math.min((1 - (v12 + (1 - v11))) / (0.8 - (1 - v11)), 1) * v23

                        if v22 < 0 then
                            v22 = 1
                        end

                        v23 = v4.TextureTransparency
                            + (v4.TextureTransparencyMin - v4.TextureTransparency) * v22
                        v21 = v4.BackgroundTransparency
                            + (v4.BackgroundTransparencyMin - v4.BackgroundTransparency) * v22
                        v22 = 1 / (v12 + (v11 - v12) * (v4.EffectRadiusMin / v4.EffectRadius))
                        Position_2 = SurfacePart.Position
                        v16 = Position_2 - v6 * Position_2:Dot(v6)
                        v17 = ToNormalSpace(i.CFrame, v16, n.SurfaceNormal)
                        v16 = (1 / v22 - 1) * 3 * v22
                        v13 = -(1 - v5) / 0.5 * v19
                        v19 = -(1 - v18) / 0.5 * v20
                        v20 = -v4.TextureOffset.X / v4.TextureSize.X * v22
                        v18 = v4.TextureSize.Y / v4.TextureSize.X
                        v11 = v18 - 1
                        v9 = -v4.TextureOffset.Y / v4.TextureSize.X * v22

                        for i8, i9 in SurfaceGui.ScaleFrame:GetChildren() do
                            ImageLabel = i9.ScaleFrame.ImageLabel
                            ImageLabel.Image = v4.Texture
                            ImageLabel.ImageTransparency = v23
                            ImageLabel.ImageColor3 = v4.TextureColor
                            ImageLabel.BackgroundTransparency = v21
                            ImageLabel.BackgroundColor3 = v4.BackgroundColor
                            v5 = u55[tonumber(i9.Name)]
                            v3 = (1 / v22 - 1) * v22 * v5.OffsetX
                            v28 = (1 / v22 - 1) * v22 * v5.OffsetY
                            v5 = v20 + v3 + v13 + v16 + v17.X / (v10 / 2) * v22
                            v3 = v9 + v28 + v19 + v16 + v17.Y / (v10 / 2) * v22
                            ImageLabel.TileSize = UDim2.new(math.max(0.111 * v22, 0.001), 0, math.max(0.111 * v22 * v18, 0.001), 0)

                            if i9.Name == "1"
                                or i9.Name == "2"
                                or i9.Name == "3"
                                or i9.Name == "4" then
                                v3 = v3 - v11 * v22
                            elseif i9.Name == "9"
                                or i9.Name == "10"
                                or i9.Name == "11"
                                or i9.Name == "12" then
                                v3 = v3 + v11 * v22
                            elseif i9.Name == "13"
                                or i9.Name == "14"
                                or i9.Name == "15"
                                or i9.Name == "16" then
                                v3 = v3 + v11 * v22 * 2
                            end

                            v28 = UpdateTextureOffset(v5, v3, v22, v22 * v18)
                            v5 = 0
                            v3 = 0

                            if 4.5 < v28.X.Scale then
                                v5 = v28.X.Scale - 4.5
                            elseif v28.X.Scale < -3.5 then
                                v5 = v28.X.Scale + 3.5
                            end

                            if 4.5 < v28.Y.Scale then
                                v3 = v28.Y.Scale - 4.5
                            elseif v28.Y.Scale < -3.5 then
                                v3 = v28.Y.Scale + 3.5
                            end

                            v29 = Vector2.new(-v5, -v3)

                            if v3 < 0 then
                                v29 = if not (v12 < 0.125) then
                                    Vector2.new(v29.X, 1 * v22)
                                else
                                    Vector2.new(v29.X, -v3)
                            end

                            if v5 < 0 then
                                v29 = if not (v12 < 0.125) then
                                    Vector2.new(1 * v22, v29.Y)
                                else
                                    Vector2.new(-v5, v29.Y)
                            end

                            ImageLabel.Position = UDim2.new(v28.X.Scale + v29.X, 0, v28.Y.Scale + v29.Y, 0)

                            if table.find(
                                {2, 3, 5, 9, 8, 12, 14, 15},
                                (tonumber(i9.Name))
                            ) then
                                pcall(function() -- Line: 904; upvalues: i9 (val)
                                    UpdateSideGradient(i9)
                                end)
                            elseif table.find(
                                {1, 4, 13, 16},
                                (tonumber(i9.Name))
                            ) then
                                pcall(function() -- Line: 908; upvalues: i9 (val)
                                    UpdateCornerGradient(i9)
                                end)
                            end
                        end
                    elseif GuiCache.Enabled ~= false then
                        GuiCache.Enabled = false
                        SurfaceGui.Enabled = false
                    end
                elseif Magnitude_2 < v4.DistanceOuter then
                    if GuiCache.Enabled ~= true then
                        GuiCache.Enabled = true
                        SurfaceGui.Enabled = true
                    end

                    v12 = v11
                        - math.clamp((Magnitude_2 - v4.DistanceInner) / (v4.DistanceOuter - v4.DistanceInner), 0, 1)
                    v10 = v4.EffectRadius / v11
                    v13 = v4.TextureSize.X * 2 / v4.EffectRadius
                    v14 = (v4.EffectRadiusMin
                        + (v4.EffectRadius - v4.EffectRadiusMin) * v12 * v13)
                        * 2
                    SurfacePart.Size = Vector3.new(v14, v14, SurfacePart.Size.Z)
                    v14 = GetSidePositionsOfPartAlongNormal(SurfacePart.Position, SurfacePart.CFrame, Enum.NormalId.Front, SurfacePart.Size)
                    v13 = {
                        Left = ToNormalSpace(i.CFrame, v9.Left, n.SurfaceNormal),
                        Right = ToNormalSpace(i.CFrame, v9.Right, n.SurfaceNormal),
                        Top = ToNormalSpace(i.CFrame, v9.Top, n.SurfaceNormal),
                        Bottom = ToNormalSpace(i.CFrame, v9.Bottom, n.SurfaceNormal),
                    }
                    v9 = {
                        Left = ToNormalSpace(i.CFrame, v14.Left, n.SurfaceNormal),
                        Right = ToNormalSpace(i.CFrame, v14.Right, n.SurfaceNormal),
                        Top = ToNormalSpace(i.CFrame, v14.Top, n.SurfaceNormal),
                        Bottom = ToNormalSpace(i.CFrame, v14.Bottom, n.SurfaceNormal),
                    }
                    v14 = 1
                    v15 = 1

                    if v9.Left.X < v13.Left.X then
                        v14 = 1 - (v13.Left.X - v9.Left.X) / SurfacePart.Size.X
                    end

                    if v13.Right.X < v9.Right.X then
                        v15 = 1
                            - (v9.Right.X - v13.Right.X) / SurfacePart.Size.X
                    end

                    v16 = 1
                    v17 = 1

                    if v9.Bottom.Y < v13.Bottom.Y then
                        v17 = 1
                            - (v13.Bottom.Y - v9.Bottom.Y) / SurfacePart.Size.Y
                    end

                    if v13.Top.Y < v9.Top.Y then
                        v16 = 1 - (v9.Top.Y - v13.Top.Y) / SurfacePart.Size.Y
                    end

                    if v16 < 0 or v17 < 0 or v14 < 0 then
                        if GuiCache.Enabled ~= false then
                            GuiCache.Enabled = false
                            SurfaceGui.Enabled = false
                        end
                    elseif not (v15 < 0) then
                        v5 = 1 - (1 - v14 + (1 - v15))
                        v18 = 1 - (1 - v16 + (1 - v17))
                        v19 = if not (v14 <= v15) then -1 else 1
                        v20 = if not (v17 <= v16) then -1 else 1
                        v21 = SurfacePart.Size * Vector3.new(v5, v18, 1)

                        if not (v15 < 1) or not (v14 < 1) then
                            v22 = (SurfacePart.Size.X - v21.X) / 2 * v19
                        else
                            v23 = (v15 - v14) * 2
                            v22 = (SurfacePart.Size.X - v21.X) / 2 * v23
                            v24 = (v9.Right.X + v9.Left.X) / 2
                            v25 = (v13.Right.X + v13.Left.X) / 2
                            v26 = math.abs(v13.Right.X - v13.Left.X)
                            v22 = v22 - (v24 + v22 + v21.X - (v25 + v26))
                            v19 = v23 / ((1 - (v15 + v14 - 1)) * 2)
                        end

                        if not (v16 < 1) or not (v17 < 1) then
                            v23 = (SurfacePart.Size.Y - v21.Y) / 2 * v20
                        else
                            v15 = (v16 - v17) * 2
                            v23 = (SurfacePart.Size.Y - v21.Y) / 2 * v15
                            v14 = (v9.Top.Y + v9.Bottom.Y) / 2
                            v24 = (v13.Top.Y + v13.Bottom.Y) / 2
                            v25 = math.abs(v13.Top.Y - v13.Bottom.Y)
                            v23 = v23 - (v14 + v23 + v21.Y - (v24 + v25))
                            v20 = v15 / ((1 - (v16 + v17 - 1)) * 2)
                        end

                        SurfacePart.CFrame = SurfacePart.CFrame * CFrame.new(v22, v23, 0)
                        SurfacePart.Size = v21
                        SurfaceGui.ScaleFrame.Size = UDim2.new(1 / v5, 0, 1 / v18, 0)
                        SurfaceGui.ScaleFrame.Position = UDim2.new(0.5 - (1 - 1 / v5) / 2 * v19, 0, 0.5 - (1 - 1 / v18) / 2 * v20, 0)
                        v23 = 1

                        if v11 > 1 then
                            v23 = v11
                        end

                        v22 = math.min((1 - (v12 + (1 - v11))) / (0.8 - (1 - v11)), 1) * v23

                        if v22 < 0 then
                            v22 = 1
                        end

                        v23 = v4.TextureTransparency
                            + (v4.TextureTransparencyMin - v4.TextureTransparency) * v22
                        v21 = v4.BackgroundTransparency
                            + (v4.BackgroundTransparencyMin - v4.BackgroundTransparency) * v22
                        v22 = 1 / (v12 + (v11 - v12) * (v4.EffectRadiusMin / v4.EffectRadius))
                        Position_2 = SurfacePart.Position
                        v16 = Position_2 - v6 * Position_2:Dot(v6)
                        v17 = ToNormalSpace(i.CFrame, v16, n.SurfaceNormal)
                        v16 = (1 / v22 - 1) * 3 * v22
                        v13 = -(1 - v5) / 0.5 * v19
                        v19 = -(1 - v18) / 0.5 * v20
                        v20 = -v4.TextureOffset.X / v4.TextureSize.X * v22
                        v18 = v4.TextureSize.Y / v4.TextureSize.X
                        v11 = v18 - 1
                        v9 = -v4.TextureOffset.Y / v4.TextureSize.X * v22

                        for i6, i7 in SurfaceGui.ScaleFrame:GetChildren() do
                            ImageLabel = i7.ScaleFrame.ImageLabel
                            ImageLabel.Image = v4.Texture
                            ImageLabel.ImageTransparency = v23
                            ImageLabel.ImageColor3 = v4.TextureColor
                            ImageLabel.BackgroundTransparency = v21
                            ImageLabel.BackgroundColor3 = v4.BackgroundColor
                            v5 = u55[tonumber(i7.Name)]
                            v3 = (1 / v22 - 1) * v22 * v5.OffsetX
                            v28 = (1 / v22 - 1) * v22 * v5.OffsetY
                            v5 = v20 + v3 + v13 + v16 + v17.X / (v10 / 2) * v22
                            v3 = v9 + v28 + v19 + v16 + v17.Y / (v10 / 2) * v22
                            ImageLabel.TileSize = UDim2.new(math.max(0.111 * v22, 0.001), 0, math.max(0.111 * v22 * v18, 0.001), 0)

                            if i7.Name == "1"
                                or i7.Name == "2"
                                or i7.Name == "3"
                                or i7.Name == "4" then
                                v3 = v3 - v11 * v22
                            elseif i7.Name == "9"
                                or i7.Name == "10"
                                or i7.Name == "11"
                                or i7.Name == "12" then
                                v3 = v3 + v11 * v22
                            elseif i7.Name == "13"
                                or i7.Name == "14"
                                or i7.Name == "15"
                                or i7.Name == "16" then
                                v3 = v3 + v11 * v22 * 2
                            end

                            v28 = UpdateTextureOffset(v5, v3, v22, v22 * v18)
                            v5 = 0
                            v3 = 0

                            if 4.5 < v28.X.Scale then
                                v5 = v28.X.Scale - 4.5
                            elseif v28.X.Scale < -3.5 then
                                v5 = v28.X.Scale + 3.5
                            end

                            if 4.5 < v28.Y.Scale then
                                v3 = v28.Y.Scale - 4.5
                            elseif v28.Y.Scale < -3.5 then
                                v3 = v28.Y.Scale + 3.5
                            end

                            v29 = Vector2.new(-v5, -v3)

                            if v3 < 0 then
                                v29 = if not (v12 < 0.125) then
                                    Vector2.new(v29.X, 1 * v22)
                                else
                                    Vector2.new(v29.X, -v3)
                            end

                            if v5 < 0 then
                                v29 = if not (v12 < 0.125) then
                                    Vector2.new(1 * v22, v29.Y)
                                else
                                    Vector2.new(-v5, v29.Y)
                            end

                            ImageLabel.Position = UDim2.new(v28.X.Scale + v29.X, 0, v28.Y.Scale + v29.Y, 0)

                            if table.find(
                                {2, 3, 5, 9, 8, 12, 14, 15},
                                (tonumber(i7.Name))
                            ) then
                                pcall(function() -- Line: 904; upvalues: i7 (val)
                                    UpdateSideGradient(i7)
                                end)
                            elseif table.find(
                                {1, 4, 13, 16},
                                (tonumber(i7.Name))
                            ) then
                                pcall(function() -- Line: 908; upvalues: i7 (val)
                                    UpdateCornerGradient(i7)
                                end)
                            end
                        end
                    elseif GuiCache.Enabled ~= false then
                        GuiCache.Enabled = false
                        SurfaceGui.Enabled = false
                    end
                elseif GuiCache.Enabled ~= false then
                    GuiCache.Enabled = false
                    SurfaceGui.Enabled = false
                end
            elseif GuiCache.Enabled ~= false then
                GuiCache.Enabled = false
                SurfaceGui.Enabled = false
            end
        end
    end
end

return u3