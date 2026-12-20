-- Script path: game:GetService("CoreGui").RobloxGui.Modules.FTUX.Utility.GenerateDummy
-- Decompile time: 5.65 ms

local Scan, v1
local u0 = {}
local u1 = {}
local u2 = {ID = 0, Type = "Model", Properties = {Name = "Safety Bubble Dummy", PrimaryPart = "_R:1_"}}
u2.Children = {
    {
        ID = 1,
        Type = "Part",
        Properties = {
            Transparency = 0.5,
            Name = "HumanoidRootPart",
            Size = Vector3.new(2, 2, 1),
            Anchored = true,
            BottomSurface = Enum.SurfaceType.Smooth,
            TopSurface = Enum.SurfaceType.Smooth,
        },
        Children = {
            {
                ID = 2,
                Type = "Motor6D",
                Properties = {
                    Part1 = "_R:3_",
                    Name = "Root Hip",
                    Part0 = "_R:1_",
                    MaxVelocity = 0.10000000149011612,
                    C1 = CFrame.new(0, 0, 0, -1, 0, 0, 0, 0, 1, 0, 1, -0),
                    C0 = CFrame.new(0, 0, 0, -1, 0, 0, 0, 0, 1, 0, 1, -0),
                },
                Children = {},
            },
        },
    },
    {
        ID = 3,
        Type = "Part",
        Properties = {
            Size = Vector3.new(2, 2, 1),
            Name = "Torso",
            BottomSurface = Enum.SurfaceType.Smooth,
            TopSurface = Enum.SurfaceType.Smooth,
        },
        Children = {
            {
                ID = 4,
                Type = "Motor6D",
                Properties = {
                    Part1 = "_R:9_",
                    Name = "Left Hip",
                    Part0 = "_R:3_",
                    MaxVelocity = 0.10000000149011612,
                    C1 = CFrame.new(-0.5, 1, 0, -4.371138828673793e-08, 0, -1, 0, 0.9999999403953552, 0, 1, 0, -4.371138828673793e-08),
                    C0 = CFrame.new(-1, -1, 0, -4.371138828673793e-08, 0, -1, 0, 0.9999999403953552, 0, 1, 0, -4.371138828673793e-08),
                },
                Children = {},
            },
            {
                ID = 5,
                Type = "Motor6D",
                Properties = {
                    Part1 = "_R:10_",
                    Name = "Right Hip",
                    Part0 = "_R:3_",
                    MaxVelocity = 0.10000000149011612,
                    C1 = CFrame.new(0.5, 1, 0, -4.371138828673793e-08, 0, 1, 0, 0.9999999403953552, 0, -1, 0, -4.371138828673793e-08),
                    C0 = CFrame.new(1, -1, 0, -4.371138828673793e-08, 0, 1, -0, 0.9999999403953552, 0, -1, 0, -4.371138828673793e-08),
                },
                Children = {},
            },
            {
                ID = 6,
                Type = "Motor6D",
                Properties = {
                    Part1 = "_R:11_",
                    Name = "Left Shoulder",
                    Part0 = "_R:3_",
                    MaxVelocity = 0.10000000149011612,
                    C1 = CFrame.new(0.5, 0.5, 0, -4.371138828673793e-08, 0, -1, 0, 0.9999999403953552, 0, 1, 0, -4.371138828673793e-08),
                    C0 = CFrame.new(-1, 0.5, 0, -4.371138828673793e-08, 0, -1, 0, 0.9999999403953552, 0, 1, 0, -4.371138828673793e-08),
                },
                Children = {},
            },
            {
                ID = 7,
                Type = "Motor6D",
                Properties = {
                    Part1 = "_R:12_",
                    Name = "Right Shoulder",
                    Part0 = "_R:3_",
                    MaxVelocity = 0.10000000149011612,
                    C1 = CFrame.new(-0.5, 0.5, 0, -4.371138828673793e-08, 0, 1, 0, 0.9999999403953552, 0, -1, 0, -4.371138828673793e-08),
                    C0 = CFrame.new(1, 0.5, 0, -4.371138828673793e-08, 0, 1, -0, 0.9999999403953552, 0, -1, 0, -4.371138828673793e-08),
                },
                Children = {},
            },
            {
                ID = 8,
                Type = "Motor6D",
                Properties = {
                    Part1 = "_R:13_",
                    Name = "Neck",
                    Part0 = "_R:3_",
                    MaxVelocity = 0.10000000149011612,
                    C1 = CFrame.new(0, -0.5, 0, -1, 0, 0, 0, 0, 1, 0, 1, -0),
                    C0 = CFrame.new(0, 1, 0, -1, 0, 0, 0, 0, 1, 0, 1, -0),
                },
                Children = {},
            },
        },
    },
    {
        ID = 9,
        Type = "Part",
        Properties = {
            Size = Vector3.new(1, 2, 1),
            Name = "Left Leg",
            CanCollide = false,
            Position = Vector3.new(-0.5, -1.9999998807907104, 0),
            BottomSurface = Enum.SurfaceType.Smooth,
            CFrame = CFrame.new(-0.5, -1.9999998807907104, 0, 1, 0, 0, 0, 0.9999998807907104, 0, 0, 0, 1),
            TopSurface = Enum.SurfaceType.Smooth,
        },
        Children = {},
    },
    {
        ID = 10,
        Type = "Part",
        Properties = {
            Size = Vector3.new(1, 2, 1),
            Name = "Right Leg",
            CanCollide = false,
            Position = Vector3.new(0.5, -1.9999998807907104, 0),
            BottomSurface = Enum.SurfaceType.Smooth,
            CFrame = CFrame.new(0.5, -1.9999998807907104, 0, 1, 0, 0, 0, 0.9999998807907104, 0, 0, 0, 1),
            TopSurface = Enum.SurfaceType.Smooth,
        },
        Children = {},
    },
    {
        ID = 11,
        Type = "Part",
        Properties = {
            Size = Vector3.new(1, 2, 1),
            Name = "Left Arm",
            CanCollide = false,
            Position = Vector3.new(-1.5, 5.9604644775390625e-08, 0),
            BottomSurface = Enum.SurfaceType.Smooth,
            CFrame = CFrame.new(-1.5, 5.9604644775390625e-08, 0, 1, 0, 0, 0, 0.9999998807907104, 0, 0, 0, 1),
            TopSurface = Enum.SurfaceType.Smooth,
        },
        Children = {},
    },
    {
        ID = 12,
        Type = "Part",
        Properties = {
            Size = Vector3.new(1, 2, 1),
            Name = "Right Arm",
            CanCollide = false,
            Position = Vector3.new(1.5, 5.9604644775390625e-08, 0),
            BottomSurface = Enum.SurfaceType.Smooth,
            CFrame = CFrame.new(1.5, 5.9604644775390625e-08, 0, 1, 0, 0, 0, 0.9999998807907104, 0, 0, 0, 1),
            TopSurface = Enum.SurfaceType.Smooth,
        },
        Children = {},
    },
    {
        ID = 13,
        Type = "Part",
        Properties = {
            Name = "Head",
            Position = Vector3.new(0, 1.5, 0),
            Size = Vector3.new(2, 1, 1),
            CFrame = CFrame.new(0, 1.5, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1),
            BottomSurface = Enum.SurfaceType.Smooth,
            TopSurface = Enum.SurfaceType.Smooth,
        },
        Children = {
            {
                ID = 14,
                Type = "Decal",
                Properties = {Name = "Face", Texture = "rbxasset://textures/face.png"},
                Children = {},
            },
            {
                ID = 15,
                Type = "SpecialMesh",
                Properties = {Scale = Vector3.new(1.25, 1.25, 1.25)},
                Children = {},
            },
        },
    },
    {ID = 16, Type = "Humanoid", Properties = {}, Children = {}},
}

function Scan(a1, a2, a3, a4) -- Line: 316; upvalues: u1 (val), u0 (val), Scan (val)
    local v1
    local v2 = Instance.new(a1.Type)

    if a1.ID then
        local v3 = u1[a1.ID]

        if not v3 then
            u0[a1.ID] = v2
        else
            v3[1][v3[2]] = v2
            u1[a1.ID] = nil
        end
    end

    for k, v in pairs(a1.Properties) do
        if type(v) == "string" then
            v1 = tonumber((v:match("^_R:(%w+)_$")))

            if v1 then
                if not u0[v1] then
                    u1[v1] = {v2, k}
                    v = nil
                else
                    v = u0[v1]
                end
            end
        end

        v2[k] = v
    end

    for k2, i in pairs(a1.Children) do
        Scan(i, v2, v4, v5)
    end

    v2.Parent = v6

    if v2:IsA("Part") then
        v2.Position = v2.Position + v4
        v2.Orientation = v2.Orientation + v5
        v2.Anchored = true
    end

    return v2
end

return function(a1, a2) -- Line: 354; upvalues: Scan (val), u2 (val)
    return (Scan(u2, nil, a1, a2))
end