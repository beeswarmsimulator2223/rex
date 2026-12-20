-- Script path: game:GetService("ReplicatedStorage").CharacterIK.ZeroG
-- Decompile time: 132.26 ms

local CollectionService = game:GetService("CollectionService")
local Workspace = game:GetService("Workspace")
local Rig = require(script.Parent.Rig)
local u15 = {}
local u16 = {}
local u20 = setmetatable(
    {},
    {__mode = "k"}
)

function u15.railLine(a1) -- Line: 72; types: a1: userdata
    local RightVector, v1
    local Size = a1.Size

    if not (Size.Y <= Size.X) then
        if not (Size.Z <= Size.Y) then
            RightVector = a1.CFrame.LookVector
            v1 = Size.Z / 2
        else
            RightVector = a1.CFrame.UpVector
            v1 = Size.Y / 2
        end
    elseif Size.Z <= Size.X then
        RightVector = a1.CFrame.RightVector
        v1 = Size.X / 2
    elseif not (Size.Z <= Size.Y) then
        RightVector = a1.CFrame.LookVector
        v1 = Size.Z / 2
    else
        RightVector = a1.CFrame.UpVector
        v1 = Size.Y / 2
    end

    return a1.Position, RightVector, v1
end

local function railPoint(a1, a2) -- Line: 86; types: a1: userdata, a2: number
    local RightVector, v1
    local Size = a1.Size

    if not (Size.Y <= Size.X) then
        if not (Size.Z <= Size.Y) then
            RightVector = a1.CFrame.LookVector
            v1 = Size.Z / 2
        else
            RightVector = a1.CFrame.UpVector
            v1 = Size.Y / 2
        end
    elseif Size.Z <= Size.X then
        RightVector = a1.CFrame.RightVector
        v1 = Size.X / 2
    elseif not (Size.Z <= Size.Y) then
        RightVector = a1.CFrame.LookVector
        v1 = Size.Z / 2
    else
        RightVector = a1.CFrame.UpVector
        v1 = Size.Y / 2
    end

    local v2 = v1

    return a1.Position + RightVector * math.clamp(a2, -v2, v2)
end

local function pointOn(a1, a2) -- Line: 92; types: a1: userdata, a2: vector
    local RightVector, v1
    local Size = a1.Size

    if not (Size.Y <= Size.X) then
        if not (Size.Z <= Size.Y) then
            RightVector = a1.CFrame.LookVector
            v1 = Size.Z / 2
        else
            RightVector = a1.CFrame.UpVector
            v1 = Size.Y / 2
        end
    elseif Size.Z <= Size.X then
        RightVector = a1.CFrame.RightVector
        v1 = Size.X / 2
    elseif not (Size.Z <= Size.Y) then
        RightVector = a1.CFrame.LookVector
        v1 = Size.Z / 2
    else
        RightVector = a1.CFrame.UpVector
        v1 = Size.Y / 2
    end

    local Position = a1.Position
    local v2 = RightVector
    local v3 = v1
    local v4 = math.clamp((a2 - Position):Dot(v2), -v3, v3)
    v3 = Position + v2 * v4

    return v4, v3, (v3 - a2).Magnitude
end

local function nearestRail(a1, a2) -- Line: 100; upvalues: CollectionService (val); types: a1: vector, a2: number
    local Magnitude, Position, RightVector, Size, v1, v2, v3, v4
    local v5 = nil
    local v6 = 0
    local v7 = a1
    local v8 = a2
    local v9 = a1

    for i, j in CollectionService:GetTagged("Rail") do
        if j:IsA("BasePart") then
            Size = j.Size

            if not (Size.Y <= Size.X) then
                if not (Size.Z <= Size.Y) then
                    RightVector = j.CFrame.LookVector
                    v4 = Size.Z / 2
                else
                    RightVector = j.CFrame.UpVector
                    v4 = Size.Y / 2
                end
            elseif Size.Z <= Size.X then
                RightVector = j.CFrame.RightVector
                v4 = Size.X / 2
            elseif not (Size.Z <= Size.Y) then
                RightVector = j.CFrame.LookVector
                v4 = Size.Z / 2
            else
                RightVector = j.CFrame.UpVector
                v4 = Size.Y / 2
            end

            Position = j.Position
            v1 = RightVector
            v2 = v4
            v3 = math.clamp((v9 - Position):Dot(v1), -v2, v2)
            v2 = Position + v1 * v3
            Magnitude = (v2 - v9).Magnitude

            if Magnitude < v8 then
                v5 = j
                v6 = v3
                v7 = v2
                v8 = Magnitude
            end
        end
    end

    return v5, v6, v7, v8
end

u15.nearestRail = nearestRail

local function arcPoint(a1, a2, a3, a4, a5)
    -- Line: 116
    -- types: a1: vector, a2: vector, a3: number, a4: vector, a5: number
    local v1 = a3 * a3 * (3 - a3 * 2)
    local v2 = a2 - a1
    local v3 = a4 - a2

    if 0.001 < v2.Magnitude then
        local Unit = v2.Unit
        v3 = v3 - Unit * v3:Dot(Unit)
    end

    v2 = 0.001 < v3.Magnitude
        and v3.Unit * 0.28 * a5 * math.sin(3.141592653589793 * a3)
        or Vector3.new(0, 0, 0)

    return a1:Lerp(a2, v1) + v2
end

function u15.isOn(a1, a2) -- Line: 129; upvalues: CollectionService (val); types: a1: userdata, a2: userdata
    local v1, v2

    if a1:GetAttribute("IKZeroG") == true then
        return true
    end

    for i, j in CollectionService:GetTagged("ZeroGZone") do
        if j:IsA("BasePart") then
            v1 = j.CFrame:PointToObjectSpace(a2.Position)
            v2 = j.Size / 2

            if (math.abs(v1.X)) <= v2.X
                and (math.abs(v1.Y)) <= v2.Y
                and (math.abs(v1.Z)) <= v2.Z then
                return true
            end
        end
    end

    return false
end

function u15.get(a1) -- Line: 145; upvalues: u16 (val); types: a1: userdata
    return u16[a1]
end

local u31 = setmetatable(
    {},
    {__mode = "k"}
)

local function scaleOf(a1) -- Line: 152; upvalues: u31 (val), Rig (val); types: a1: userdata?
    if not a1 then
        return 1
    end

    local v1 = u31[a1]
    local v2 = os.clock()

    if not v1 or 2 < v2 - v1.at then
        u31[a1] = {k = Rig.scale(a1), at = v2}
    end

    return v1.k
end

u15.scaleOf = scaleOf

local function shoulderOf(a1, a2, a3) -- Line: 166; upvalues: Rig (val); types: a1: userdata, a2: string, a3: number
    local Shoulder = a1.Parent and Rig.get(a1.Parent).Shoulder
        or Vector3.new(0.5, 1.2999999523162842, 0)
    local CFrame_2 = a1.CFrame
    local X = not (a2 ~= "L") and -Shoulder.X or Shoulder.X

    return CFrame_2:PointToWorldSpace((Vector3.new(X, Shoulder.Y, Shoulder.Z)) * a3)
end

local function handStart(a1, a2, a3, a4) -- Line: 174; types: a1: userdata, a2: string, a4: number
    if a3.mode == "free" and not (os.clock() - (a3.freeAt or 0) < 0.35) then
        return a1.CFrame:PointToWorldSpace((Vector3.new(if a2 ~= "L" then 0.55 else -0.55, 0.9, -0.7)) * a4)
    end

    return a3.p
end

local function handGoal(a1) -- Line: 182
    if a1.mode == "reach" and a1.rail then
        local RightVector, v1
        local rail = a1.rail
        local to = a1.to
        local Size = rail.Size

        if not (Size.Y <= Size.X) then
            if not (Size.Z <= Size.Y) then
                RightVector = rail.CFrame.LookVector
                v1 = Size.Z / 2
            else
                RightVector = rail.CFrame.UpVector
                v1 = Size.Y / 2
            end
        elseif Size.Z <= Size.X then
            RightVector = rail.CFrame.RightVector
            v1 = Size.X / 2
        elseif not (Size.Z <= Size.Y) then
            RightVector = rail.CFrame.LookVector
            v1 = Size.Z / 2
        else
            RightVector = rail.CFrame.UpVector
            v1 = Size.Y / 2
        end

        local v2 = v1

        return rail.Position + RightVector * math.clamp(to, -v2, v2)
    end

    return a1.p
end

local function pickRail(a1, a2, a3, a4, a5)
    -- Line: 194
    -- upvalues: Workspace (val), Rig (val), CollectionService (val)
    -- types: a2: userdata, a3: vector, a4: vector?, a5: number
    local Magnitude, Magnitude_2, Position, Position_2, Position_3, Position_4, Position_5, Position_6, RightVector,
        RightVector_2, RightVector_3, RightVector_4, RightVector_5, Shoulder, Shoulder_2, Size, Size_2, Size_3,
        Size_4, Size_5, Unit, hands, rail, rail_2, rail_3, room, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12,
        v13, v14, v15, v16, v17, v18, v19, v20, v21
    local CurrentCamera = Workspace.CurrentCamera
    local CFrame_2 = a4 and CurrentCamera and CurrentCamera.CFrame
    local X = 0
    local v22 = 0

    if not CFrame_2 then
        if a3.Magnitude < 0.3 then
            return nil, 0
        end

        v21, v1, v9 = a5, a1, a3
        Unit = CFrame_2 and (CFrame_2.LookVector + CFrame_2.UpVector).Unit
        Shoulder = a2.Parent and Rig.get(a2.Parent).Shoulder
            or Vector3.new(0.5, 1.2999999523162842, 0)
        v2 = a2.CFrame:PointToWorldSpace((Vector3.new(-Shoulder.X or Shoulder.X, Shoulder.Y, Shoulder.Z)) * v21)
        Shoulder_2 = a2.Parent and Rig.get(a2.Parent).Shoulder
            or Vector3.new(0.5, 1.2999999523162842, 0)
        v3 = a2.CFrame:PointToWorldSpace((Vector3.new(Shoulder_2.X, Shoulder_2.Y, Shoulder_2.Z)) * v21)
        hands = v1.hands

        function room(a1, a2_2) -- Line: 211; upvalues: hands (val), a2 (val); types: a1: userdata, a2_2: number
            local Position, RightVector, RightVector_2, Size_2, p, rail, to, v1, v2, v3, v4, v5
            local Size = a1.Size

            if not (Size.Y <= Size.X) then
                if not (Size.Z <= Size.Y) then
                    RightVector = a1.CFrame.LookVector
                    v5 = Size.Z / 2
                else
                    RightVector = a1.CFrame.UpVector
                    v5 = Size.Y / 2
                end
            elseif Size.Z <= Size.X then
                RightVector = a1.CFrame.RightVector
                v5 = Size.X / 2
            elseif not (Size.Z <= Size.Y) then
                RightVector = a1.CFrame.LookVector
                v5 = Size.Z / 2
            else
                RightVector = a1.CFrame.UpVector
                v5 = Size.Y / 2
            end

            local v6 = v5
            local v7 = nil
            v5 = nil
            local v8 = nil

            for i, j in hands, v5, v8 do
                if j.mode ~= "free" then
                    if j.mode ~= "reach" or not j.rail then
                        p = j.p
                    else
                        rail = j.rail
                        to = j.to
                        Size_2 = rail.Size

                        if not (Size_2.Y <= Size_2.X) then
                            if not (Size_2.Z <= Size_2.Y) then
                                RightVector_2 = rail.CFrame.LookVector
                                v3 = Size_2.Z / 2
                            else
                                RightVector_2 = rail.CFrame.UpVector
                                v3 = Size_2.Y / 2
                            end
                        elseif Size_2.Z <= Size_2.X then
                            RightVector_2 = rail.CFrame.RightVector
                            v3 = Size_2.X / 2
                        elseif not (Size_2.Z <= Size_2.Y) then
                            RightVector_2 = rail.CFrame.LookVector
                            v3 = Size_2.Z / 2
                        else
                            RightVector_2 = rail.CFrame.UpVector
                            v3 = Size_2.Y / 2
                        end

                        v2 = v3
                        p = rail.Position + RightVector_2 * math.clamp(to, -v2, v2)
                    end

                    v1 = (p - a1.Position):Dot(RightVector) * a2_2
                    v7 = v7 and math.max(v7, v1) or v1
                end
            end

            return v6
                - math.clamp(v7 or (a2.Position - Position):Dot(v4) * a2_2, -v6, v6)
        end

        rail_3 = nil
        v4 = 0
        v5 = (-1 / 0)

        for i, j in CollectionService:GetTagged("Rail") do
            if j:IsA("BasePart") then
                Size_3 = j.Size

                if not (Size_3.Y <= Size_3.X) then
                    if not (Size_3.Z <= Size_3.Y) then
                        RightVector_3 = j.CFrame.LookVector
                        v18 = Size_3.Z / 2
                    else
                        RightVector_3 = j.CFrame.UpVector
                        v18 = Size_3.Y / 2
                    end
                elseif Size_3.Z <= Size_3.X then
                    RightVector_3 = j.CFrame.RightVector
                    v18 = Size_3.X / 2
                elseif not (Size_3.Z <= Size_3.Y) then
                    RightVector_3 = j.CFrame.LookVector
                    v18 = Size_3.Z / 2
                else
                    RightVector_3 = j.CFrame.UpVector
                    v18 = Size_3.Y / 2
                end

                Position_4 = j.Position
                v14 = RightVector_3
                v15 = v18
                v16 = math.clamp((v2 - Position_4):Dot(v14), -v15, v15)
                v15 = Position_4 + v14 * v16
                Magnitude_2 = (v15 - v2).Magnitude
                Size_4 = j.Size

                if not (Size_4.Y <= Size_4.X) then
                    if not (Size_4.Z <= Size_4.Y) then
                        RightVector_4 = j.CFrame.LookVector
                        v20 = Size_4.Z / 2
                    else
                        RightVector_4 = j.CFrame.UpVector
                        v20 = Size_4.Y / 2
                    end
                elseif Size_4.Z <= Size_4.X then
                    RightVector_4 = j.CFrame.RightVector
                    v20 = Size_4.X / 2
                elseif not (Size_4.Z <= Size_4.Y) then
                    RightVector_4 = j.CFrame.LookVector
                    v20 = Size_4.Z / 2
                else
                    RightVector_4 = j.CFrame.UpVector
                    v20 = Size_4.Y / 2
                end

                Position_5 = j.Position
                v17 = RightVector_4
                v18 = v20
                v18 = Position_5
                    + v17 * (math.clamp((v3 - Position_5):Dot(v17), -v18, v18))
                v16 = math.min(Magnitude_2, (v18 - v3).Magnitude)

                if v16 <= v21 * 2.35 then
                    Size_5 = j.Size

                    if not (Size_5.Y <= Size_5.X) then
                        if not (Size_5.Z <= Size_5.Y) then
                            RightVector_5 = j.CFrame.LookVector
                            v19 = Size_5.Z / 2
                        else
                            RightVector_5 = j.CFrame.UpVector
                            v19 = Size_5.Y / 2
                        end
                    elseif Size_5.Z <= Size_5.X then
                        RightVector_5 = j.CFrame.RightVector
                        v19 = Size_5.X / 2
                    elseif not (Size_5.Z <= Size_5.Y) then
                        RightVector_5 = j.CFrame.LookVector
                        v19 = Size_5.Z / 2
                    else
                        RightVector_5 = j.CFrame.UpVector
                        v19 = Size_5.Y / 2
                    end

                    Position_6 = j.Position
                    v17 = RightVector_5

                    if not CFrame_2 then
                        v18 = v9.Unit:Dot(v17)
                    else
                        v19 = v17:Dot(CFrame_2.RightVector)
                        v20 = v17:Dot(Unit)
                        v16 = math.sqrt(v19 * v19 + v20 * v20)
                        v18 = v16 > 0.2 and (X * v19 + v22 * v20) / (v16 * 0) or 0
                    end

                    v17 = if not (v18 >= 0) then -1 else 1
                    v18 = math.abs(v18)
                    v13 = v18 + (if j ~= v1.rail then 0 else 0.2)

                    if v18 >= 0.5 and v5 < v13 then
                        v19 = room(j, v17)

                        if v21 * 0.3 < v19 then
                            rail_3 = j
                            v4 = v17
                            v5 = v13
                        end
                    end
                end
            end
        end

        if not rail_3 and CFrame_2 and v1.rail and v1.rail.Parent then
            v6 = math.abs(v22)

            if math.abs(X) < v6 then
                rail = v1.rail
                Size = rail.Size

                if not (Size.Y <= Size.X) then
                    if not (Size.Z <= Size.Y) then
                        RightVector = rail.CFrame.LookVector
                        v11 = Size.Z / 2
                    else
                        RightVector = rail.CFrame.UpVector
                        v11 = Size.Y / 2
                    end
                elseif Size.Z <= Size.X then
                    RightVector = rail.CFrame.RightVector
                    v11 = Size.X / 2
                elseif not (Size.Z <= Size.Y) then
                    RightVector = rail.CFrame.LookVector
                    v11 = Size.Z / 2
                else
                    RightVector = rail.CFrame.UpVector
                    v11 = Size.Y / 2
                end

                Position = rail.Position
                v7 = RightVector
                rail_2 = v1.rail
                Position_2 = a2.Position
                Size_2 = rail_2.Size

                if not (Size_2.Y <= Size_2.X) then
                    if not (Size_2.Z <= Size_2.Y) then
                        RightVector_2 = rail_2.CFrame.LookVector
                        v16 = Size_2.Z / 2
                    else
                        RightVector_2 = rail_2.CFrame.UpVector
                        v16 = Size_2.Y / 2
                    end
                elseif Size_2.Z <= Size_2.X then
                    RightVector_2 = rail_2.CFrame.RightVector
                    v16 = Size_2.X / 2
                elseif not (Size_2.Z <= Size_2.Y) then
                    RightVector_2 = rail_2.CFrame.LookVector
                    v16 = Size_2.Z / 2
                else
                    RightVector_2 = rail_2.CFrame.UpVector
                    v16 = Size_2.Y / 2
                end

                Position_3 = rail_2.Position
                v13 = RightVector_2
                v14 = v16
                v14 = Position_3
                    + v13 * (math.clamp((Position_2 - Position_3):Dot(v13), -v14, v14))
                Magnitude = (v14 - Position_2).Magnitude
                v12 = math.abs((v7:Dot(Unit)))

                if v12 < 0.35 and Magnitude <= v21 * 4.1 then
                    v10 = if not (0 <= (v7:Dot(a2.CFrame.UpVector))) then -1 else 1
                    v8 = v22 > 0 and v10 or -v10
                    v12 = room(v1.rail, v8)

                    if v21 * 0.3 < v12 then
                        rail_3 = v1.rail
                        v4 = v8
                    end
                end
            end
        end

        return rail_3, v4
    end

    X = a4.X
    v22 = -a4.Z
    local v23 = math.sqrt(X * X + v22 * v22)

    if v23 < 0.3 then
        return nil, 0
    end

    v21, v1, v9 = a5, a1, a3
    Unit = CFrame_2 and (CFrame_2.LookVector + CFrame_2.UpVector).Unit
    Shoulder = a2.Parent and Rig.get(a2.Parent).Shoulder
        or Vector3.new(0.5, 1.2999999523162842, 0)
    v2 = a2.CFrame:PointToWorldSpace((Vector3.new(-Shoulder.X or Shoulder.X, Shoulder.Y, Shoulder.Z)) * v21)
    Shoulder_2 = a2.Parent and Rig.get(a2.Parent).Shoulder
        or Vector3.new(0.5, 1.2999999523162842, 0)
    v3 = a2.CFrame:PointToWorldSpace((Vector3.new(Shoulder_2.X, Shoulder_2.Y, Shoulder_2.Z)) * v21)
    hands = v1.hands

    function room(a1, a2_2) -- Line: 211; upvalues: hands (val), a2 (val); types: a1: userdata, a2_2: number
        local Position, RightVector, RightVector_2, Size_2, p, rail, to, v1, v2, v3, v4, v5
        local Size = a1.Size

        if not (Size.Y <= Size.X) then
            if not (Size.Z <= Size.Y) then
                RightVector = a1.CFrame.LookVector
                v5 = Size.Z / 2
            else
                RightVector = a1.CFrame.UpVector
                v5 = Size.Y / 2
            end
        elseif Size.Z <= Size.X then
            RightVector = a1.CFrame.RightVector
            v5 = Size.X / 2
        elseif not (Size.Z <= Size.Y) then
            RightVector = a1.CFrame.LookVector
            v5 = Size.Z / 2
        else
            RightVector = a1.CFrame.UpVector
            v5 = Size.Y / 2
        end

        local v6 = v5
        local v7 = nil
        v5 = nil
        local v8 = nil

        for i, j in hands, v5, v8 do
            if j.mode ~= "free" then
                if j.mode ~= "reach" or not j.rail then
                    p = j.p
                else
                    rail = j.rail
                    to = j.to
                    Size_2 = rail.Size

                    if not (Size_2.Y <= Size_2.X) then
                        if not (Size_2.Z <= Size_2.Y) then
                            RightVector_2 = rail.CFrame.LookVector
                            v3 = Size_2.Z / 2
                        else
                            RightVector_2 = rail.CFrame.UpVector
                            v3 = Size_2.Y / 2
                        end
                    elseif Size_2.Z <= Size_2.X then
                        RightVector_2 = rail.CFrame.RightVector
                        v3 = Size_2.X / 2
                    elseif not (Size_2.Z <= Size_2.Y) then
                        RightVector_2 = rail.CFrame.LookVector
                        v3 = Size_2.Z / 2
                    else
                        RightVector_2 = rail.CFrame.UpVector
                        v3 = Size_2.Y / 2
                    end

                    v2 = v3
                    p = rail.Position + RightVector_2 * math.clamp(to, -v2, v2)
                end

                v1 = (p - a1.Position):Dot(RightVector) * a2_2
                v7 = v7 and math.max(v7, v1) or v1
            end
        end

        return v6
            - math.clamp(v7 or (a2.Position - Position):Dot(v4) * a2_2, -v6, v6)
    end

    rail_3 = nil
    v4 = 0
    v5 = (-1 / 0)

    for k, n in CollectionService:GetTagged("Rail") do
        if n:IsA("BasePart") then
            Size_3 = n.Size

            if not (Size_3.Y <= Size_3.X) then
                if not (Size_3.Z <= Size_3.Y) then
                    RightVector_3 = n.CFrame.LookVector
                    v18 = Size_3.Z / 2
                else
                    RightVector_3 = n.CFrame.UpVector
                    v18 = Size_3.Y / 2
                end
            elseif Size_3.Z <= Size_3.X then
                RightVector_3 = n.CFrame.RightVector
                v18 = Size_3.X / 2
            elseif not (Size_3.Z <= Size_3.Y) then
                RightVector_3 = n.CFrame.LookVector
                v18 = Size_3.Z / 2
            else
                RightVector_3 = n.CFrame.UpVector
                v18 = Size_3.Y / 2
            end

            Position_4 = n.Position
            v14 = RightVector_3
            v15 = v18
            v16 = math.clamp((v2 - Position_4):Dot(v14), -v15, v15)
            v15 = Position_4 + v14 * v16
            Magnitude_2 = (v15 - v2).Magnitude
            Size_4 = n.Size

            if not (Size_4.Y <= Size_4.X) then
                if not (Size_4.Z <= Size_4.Y) then
                    RightVector_4 = n.CFrame.LookVector
                    v20 = Size_4.Z / 2
                else
                    RightVector_4 = n.CFrame.UpVector
                    v20 = Size_4.Y / 2
                end
            elseif Size_4.Z <= Size_4.X then
                RightVector_4 = n.CFrame.RightVector
                v20 = Size_4.X / 2
            elseif not (Size_4.Z <= Size_4.Y) then
                RightVector_4 = n.CFrame.LookVector
                v20 = Size_4.Z / 2
            else
                RightVector_4 = n.CFrame.UpVector
                v20 = Size_4.Y / 2
            end

            Position_5 = n.Position
            v17 = RightVector_4
            v18 = v20
            v18 = Position_5 + v17 * (math.clamp((v3 - Position_5):Dot(v17), -v18, v18))
            v16 = math.min(Magnitude_2, (v18 - v3).Magnitude)

            if v16 <= v21 * 2.35 then
                Size_5 = n.Size

                if not (Size_5.Y <= Size_5.X) then
                    if not (Size_5.Z <= Size_5.Y) then
                        RightVector_5 = n.CFrame.LookVector
                        v19 = Size_5.Z / 2
                    else
                        RightVector_5 = n.CFrame.UpVector
                        v19 = Size_5.Y / 2
                    end
                elseif Size_5.Z <= Size_5.X then
                    RightVector_5 = n.CFrame.RightVector
                    v19 = Size_5.X / 2
                elseif not (Size_5.Z <= Size_5.Y) then
                    RightVector_5 = n.CFrame.LookVector
                    v19 = Size_5.Z / 2
                else
                    RightVector_5 = n.CFrame.UpVector
                    v19 = Size_5.Y / 2
                end

                Position_6 = n.Position
                v17 = RightVector_5

                if not CFrame_2 then
                    v18 = v9.Unit:Dot(v17)
                else
                    v19 = v17:Dot(CFrame_2.RightVector)
                    v20 = v17:Dot(Unit)
                    v16 = math.sqrt(v19 * v19 + v20 * v20)
                    v18 = v16 > 0.2 and (X * v19 + v22 * v20) / (v16 * v23) or 0
                end

                v17 = if not (v18 >= 0) then -1 else 1
                v18 = math.abs(v18)
                v13 = v18 + (if n ~= v1.rail then 0 else 0.2)

                if v18 >= 0.5 and v5 < v13 then
                    v19 = room(n, v17)

                    if v21 * 0.3 < v19 then
                        rail_3 = n
                        v4 = v17
                        v5 = v13
                    end
                end
            end
        end
    end

    if not rail_3 and CFrame_2 and v1.rail and v1.rail.Parent then
        v6 = math.abs(v22)

        if math.abs(X) < v6 then
            rail = v1.rail
            Size = rail.Size

            if not (Size.Y <= Size.X) then
                if not (Size.Z <= Size.Y) then
                    RightVector = rail.CFrame.LookVector
                    v11 = Size.Z / 2
                else
                    RightVector = rail.CFrame.UpVector
                    v11 = Size.Y / 2
                end
            elseif Size.Z <= Size.X then
                RightVector = rail.CFrame.RightVector
                v11 = Size.X / 2
            elseif not (Size.Z <= Size.Y) then
                RightVector = rail.CFrame.LookVector
                v11 = Size.Z / 2
            else
                RightVector = rail.CFrame.UpVector
                v11 = Size.Y / 2
            end

            Position = rail.Position
            v7 = RightVector
            rail_2 = v1.rail
            Position_2 = a2.Position
            Size_2 = rail_2.Size

            if not (Size_2.Y <= Size_2.X) then
                if not (Size_2.Z <= Size_2.Y) then
                    RightVector_2 = rail_2.CFrame.LookVector
                    v16 = Size_2.Z / 2
                else
                    RightVector_2 = rail_2.CFrame.UpVector
                    v16 = Size_2.Y / 2
                end
            elseif Size_2.Z <= Size_2.X then
                RightVector_2 = rail_2.CFrame.RightVector
                v16 = Size_2.X / 2
            elseif not (Size_2.Z <= Size_2.Y) then
                RightVector_2 = rail_2.CFrame.LookVector
                v16 = Size_2.Z / 2
            else
                RightVector_2 = rail_2.CFrame.UpVector
                v16 = Size_2.Y / 2
            end

            Position_3 = rail_2.Position
            v13 = RightVector_2
            v14 = v16
            v14 = Position_3
                + v13 * (math.clamp((Position_2 - Position_3):Dot(v13), -v14, v14))
            Magnitude = (v14 - Position_2).Magnitude
            v12 = math.abs((v7:Dot(Unit)))

            if v12 < 0.35 and Magnitude <= v21 * 4.1 then
                v10 = if not (0 <= (v7:Dot(a2.CFrame.UpVector))) then -1 else 1
                v8 = v22 > 0 and v10 or -v10
                v12 = room(v1.rail, v8)

                if v21 * 0.3 < v12 then
                    rail_3 = v1.rail
                    v4 = v8
                end
            end
        end
    end

    return rail_3, v4
end

local function newState(a1, a2) -- Line: 260; upvalues: u16 (val); types: a1: userdata, a2: userdata
    local Attachment = Instance.new("Attachment")
    Attachment.Name = "IKZeroGAttach"
    Attachment.Parent = a2
    local VectorForce = Instance.new("VectorForce")
    VectorForce.Name = "IKZeroGLift"
    VectorForce.Attachment0 = Attachment
    VectorForce.RelativeTo = Enum.ActuatorRelativeTo.World
    VectorForce.ApplyAtCenterOfMass = true
    VectorForce.Force = Vector3.new(0, 0, 0)
    VectorForce.Enabled = false
    VectorForce.Parent = a2
    local AlignOrientation = Instance.new("AlignOrientation")
    AlignOrientation.Name = "IKZeroGTurn"
    AlignOrientation.Mode = Enum.OrientationAlignmentMode.OneAttachment
    AlignOrientation.Attachment0 = Attachment
    AlignOrientation.Responsiveness = 6
    AlignOrientation.MaxTorque = 100000
    AlignOrientation.Enabled = false
    AlignOrientation.Parent = a2
    local v1 = {
        on = false,
        lead = "R",
        travel = Vector3.new(0, 0, 0),
        accel = Vector3.new(0, 0, 0),
        vel = Vector3.new(0, 0, 0),
        regrab = 0,
        model = a1,
        root = a2,
        hands = {
            L = {mode = "free", t = 0, p = a2.Position},
            R = {mode = "free", t = 0, p = a2.Position},
        },
        force = VectorForce,
        align = AlignOrientation,
        att = Attachment,
        face = a2.CFrame,
    }
    u16[a1] = v1

    return v1
end

function u15.step(a1, a2, a3, a4, a5, a6, a7)
    -- Line: 304
    -- upvalues: u16 (val), newState (val), u15 (val), Workspace (val), scaleOf (val), Rig (val), nearestRail (val)
    -- upvalues: pickRail (val), arcPoint (val)
    -- types: a1: userdata, a2: userdata, a3: userdata, a4: number, a5: vector, a6: boolean, a7: vector?
    local AssemblyLinearVelocity, CFrame_2, CFrame_3, CFrame_4, CFrame_5, CFrame_7, CurrentCamera, LookVector,
        Magnitude, Magnitude_2, Position, Position_2, Position_3, Position_4, Position_6, RightVector, RightVector_2,
        RightVector_3, RightVector_4, RightVector_5, Shoulder, Shoulder_2, Shoulder_3, Size, Size_2, Size_3, Size_4,
        Size_5, Unit, Unit_2, Unit_3, X, X_13, X_6, from, hands, hands_2, p, p_2, p_4, rail, rail_2, rail_3, rail_4,
        rail_5, side, side_2, t, to, to_2, travel_10, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14,
        v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31
    local dispatch = 0

    while true do
        if dispatch < 120 then
            if dispatch < 78 then
                if dispatch < 15 then
                    if dispatch < 8 then
                        if dispatch < 3 then
                            if dispatch < 1 then
                                v29 = u16[a1]
                                dispatch = if v29 then 2 else 1
                            elseif dispatch < 2 then
                                v29 = newState(a1, a2)
                                dispatch = 2
                            else
                                v30 = u15.isOn(a1, a2)
                                dispatch = if v30 == v29.on then 7 else 3
                            end
                        elseif dispatch < 6 then
                            v29.on = v30
                            a3.PlatformStand = v30
                            v29.align.Enabled = v30
                            v29.force.Enabled = v30
                            v29.force.Force = Vector3.new(0, 0, 0)
                            hands = v29.hands
                            v2 = nil
                            v3 = nil
                            local dispatchExit = nil

                            for i28, i29 in hands, v2, v3 do
                                local dispatch2 = 4

                                while true do
                                    v8 = os.clock()
                                    i29.mode = "free"
                                    i29.rail = nil
                                    i29.freeAt = v8
                                    break
                                end

                                if dispatchExit then
                                    break
                                end
                            end

                            dispatch = 6
                        elseif dispatch < 7 then
                            v29.face = a2.CFrame
                            v29.rail = nil
                            dispatch = 7
                        else
                            dispatch = if v30 then 9 else 8
                        end
                    elseif dispatch < 11 then
                        if dispatch < 9 then
                            return false
                        elseif dispatch < 10 then
                            v29.force.Force = Vector3.new(0, a2.AssemblyMass * Workspace.Gravity, 0)
                            AssemblyLinearVelocity = a2.AssemblyLinearVelocity
                            v31 = scaleOf(a1)
                            v29.regrab = math.max(v29.regrab - a4, 0)
                            hands_2 = v29.hands
                            v3 = true
                            dispatch = if v29.hands.L.mode ~= "free" then 13 else 10
                        else
                            dispatch = if v29.hands.R.mode ~= "free" then 12 else 11
                        end
                    elseif dispatch < 13 then
                        v3 = not (dispatch < 12)
                        dispatch = 13
                    elseif not (dispatch < 14) then
                        dispatch = if v3 then 16 else 15
                    elseif not (v29.regrab <= 0) then
                        v1, v22, v26, v27, v28 = a2, a4, a5, a6, a7
                        dispatch = 46
                    else
                        dispatch = 14
                    end
                elseif dispatch < 71 then
                    if dispatch < 67 then
                        if dispatch < 16 then
                            if not (AssemblyLinearVelocity.Magnitude < v31 * 3) then
                                v1, v22, v26, v27, v28 = a2, a4, a5, a6, a7
                                dispatch = 46
                            else
                                dispatch = 16
                            end
                        elseif dispatch < 46 then
                            v4 = hands_2
                            v5 = nil
                            v6 = nil
                            local dispatchExit2 = nil
                            v1, v22, v26, v27, v28 = a2, a4, a5, a6, a7

                            for i30, i31 in v4, v5, v6 do
                                local dispatch3 = 17

                                while true do
                                    if dispatch3 < 31 then
                                        if dispatch3 < 24 then
                                            if dispatch3 < 20 then
                                                if dispatch3 < 18 then
                                                    if i31.mode ~= "free" then
                                                        break
                                                    else
                                                        dispatch3 = 18
                                                    end
                                                elseif dispatch3 < 19 then
                                                    dispatch3 = if not v1.Parent then 20 else 19
                                                else
                                                    Shoulder = Rig.get(v1.Parent).Shoulder
                                                    dispatch3 = if Shoulder then 21 else 20
                                                end
                                            elseif dispatch3 < 22 then
                                                if dispatch3 < 21 then
                                                    Shoulder = Vector3.new(0.5, 1.2999999523162842, 0)
                                                    dispatch3 = 21
                                                else
                                                    CFrame_2 = v1.CFrame
                                                    dispatch3 = if i30 ~= "L" then 23 else 22
                                                end
                                            elseif dispatch3 < 23 then
                                                X = -Shoulder.X
                                                dispatch3 = if X then 24 else 23
                                            else
                                                X = Shoulder.X
                                                dispatch3 = 24
                                            end
                                        elseif dispatch3 < 27 then
                                            if dispatch3 < 25 then
                                                v9 = CFrame_2:PointToWorldSpace((Vector3.new(X, Shoulder.Y, Shoulder.Z)) * v31)
                                                rail_2 = nil
                                                v11 = 0
                                                dispatch3 = if not v29.rail then 34 else 25
                                            elseif dispatch3 < 26 then
                                                dispatch3 = if not v29.rail.Parent then 34 else 26
                                            else
                                                rail = v29.rail
                                                Size = rail.Size
                                                dispatch3 = if not (Size.Y <= Size.X) then 29 else 27
                                            end
                                        elseif dispatch3 < 29 then
                                            if dispatch3 < 28 then
                                                dispatch3 = if not (Size.Z <= Size.X) then 29 else 28
                                            else
                                                RightVector = rail.CFrame.RightVector
                                                v21 = Size.X / 2
                                                dispatch3 = 32
                                            end
                                        elseif dispatch3 < 30 then
                                            dispatch3 = if not (Size.Z <= Size.Y) then 31 else 30
                                        else
                                            RightVector = rail.CFrame.UpVector
                                            v21 = Size.Y / 2
                                            dispatch3 = 32
                                        end
                                    elseif dispatch3 < 38 then
                                        if dispatch3 < 34 then
                                            if dispatch3 < 32 then
                                                RightVector = rail.CFrame.LookVector
                                                v21 = Size.Z / 2
                                                dispatch3 = 32
                                            elseif dispatch3 < 33 then
                                                Position = rail.Position
                                                v17 = RightVector
                                                v18 = v21
                                                v19 = math.clamp((v9 - Position):Dot(v17), -v18, v18)
                                                v18 = Position + v17 * v19
                                                dispatch3 = if not ((v18 - v9).Magnitude
                                                    <= v31 * 2.35) then
                                                    34
                                                else
                                                    33
                                            else
                                                rail_2 = v29.rail
                                                v11 = v19
                                                dispatch3 = 34
                                            end
                                        elseif dispatch3 < 36 then
                                            if dispatch3 < 35 then
                                                dispatch3 = if rail_2 then 36 else 35
                                            else
                                                v12, v13 = nearestRail(v9, v31 * 2.35)
                                                rail_2 = v12
                                                v11 = v13
                                                dispatch3 = 36
                                            end
                                        elseif not (dispatch3 < 37) then
                                            dispatch3 = if i31.mode ~= "free" then 39 else 38
                                        elseif not rail_2 then
                                            break
                                        else
                                            dispatch3 = 37
                                        end
                                    elseif dispatch3 < 41 then
                                        if dispatch3 < 39 then
                                            dispatch3 = if not (os.clock() - (i31.freeAt or 0)
                                                < 0.35) then
                                                40
                                            else
                                                39
                                        elseif dispatch3 < 40 then
                                            p = i31.p
                                            dispatch3 = 44
                                        else
                                            CFrame_3 = v1.CFrame
                                            dispatch3 = if i30 ~= "L" then 42 else 41
                                        end
                                    elseif not (dispatch3 < 43) then
                                        if not (dispatch3 < 44) then
                                            i31.from = p
                                            i31.mode = "reach"
                                            i31.rail = rail_2
                                            i31.to = v11
                                            i31.k = 0
                                            i31.t = v11
                                            break
                                        end

                                        p = CFrame_3:PointToWorldSpace((Vector3.new(v16, 0.9, -0.7)) * v31)
                                        dispatch3 = 44
                                    else
                                        v16 = if dispatch3 < 42 then -0.55 else 0.55
                                        dispatch3 = 43
                                    end
                                end

                                if dispatchExit2 then
                                    break
                                end
                            end

                            if not dispatchExit2 then end

                            dispatch = 46
                        else
                            v4 = hands_2
                            v5 = nil
                            v6 = nil
                            local dispatchExit3 = nil

                            for i32, i33 in v4, v5, v6 do
                                local dispatch4 = 47

                                while true do
                                    if dispatch4 < 56 then
                                        if dispatch4 < 51 then
                                            if dispatch4 < 49 then
                                                dispatch4 = if dispatch4 < 48 then
                                                    if i33.mode ~= "hold" then 64 else 48
                                                else
                                                    if not i33.rail then 64 else 49
                                            elseif dispatch4 < 50 then
                                                dispatch4 = if not i33.rail.Parent then 64 else 50
                                            else
                                                rail_5 = i33.rail
                                                t = i33.t
                                                Size_5 = rail_5.Size
                                                dispatch4 = if not (Size_5.Y <= Size_5.X) then
                                                    53
                                                else
                                                    51
                                            end
                                        elseif dispatch4 < 53 then
                                            if dispatch4 < 52 then
                                                dispatch4 = if not (Size_5.Z <= Size_5.X) then
                                                    53
                                                else
                                                    52
                                            else
                                                RightVector_5 = rail_5.CFrame.RightVector
                                                v16 = Size_5.X / 2
                                                dispatch4 = 56
                                            end
                                        elseif dispatch4 < 54 then
                                            dispatch4 = if not (Size_5.Z <= Size_5.Y) then 55 else 54
                                        else
                                            if dispatch4 < 55 then
                                                RightVector_5 = rail_5.CFrame.UpVector
                                                v16 = Size_5.Y / 2
                                            else
                                                RightVector_5 = rail_5.CFrame.LookVector
                                                v16 = Size_5.Z / 2
                                            end

                                            dispatch4 = 56
                                        end
                                    elseif dispatch4 < 61 then
                                        if dispatch4 < 58 then
                                            if dispatch4 < 57 then
                                                Position_6 = rail_5.Position
                                                v14 = v16
                                                v18 = -v14
                                                i33.p = Position_6
                                                    + RightVector_5 * math.clamp(t, v18, v14)
                                                p_4 = i33.p
                                                dispatch4 = if not v1.Parent then 58 else 57
                                            else
                                                Shoulder_3 = Rig.get(v1.Parent).Shoulder
                                                dispatch4 = if Shoulder_3 then 59 else 58
                                            end
                                        elseif dispatch4 < 59 then
                                            Shoulder_3 = Vector3.new(0.5, 1.2999999523162842, 0)
                                            dispatch4 = 59
                                        elseif dispatch4 < 60 then
                                            CFrame_7 = v1.CFrame
                                            dispatch4 = if i32 ~= "L" then 61 else 60
                                        else
                                            X_13 = -Shoulder_3.X
                                            dispatch4 = if X_13 then 62 else 61
                                        end
                                    elseif dispatch4 < 63 then
                                        if dispatch4 < 62 then
                                            X_13 = Shoulder_3.X
                                            dispatch4 = 62
                                        else
                                            Magnitude_2 = (p_4 - (CFrame_7:PointToWorldSpace((Vector3.new(X_13, Shoulder_3.Y, Shoulder_3.Z)) * v31))).Magnitude

                                            if not (v31 * 2.35 * 1.25 < Magnitude_2) then
                                                break
                                            else
                                                dispatch4 = 63
                                            end
                                        end
                                    elseif dispatch4 < 64 then
                                        v11 = os.clock()
                                        i33.mode = "free"
                                        i33.rail = nil
                                        i33.freeAt = v11
                                        break
                                    else
                                        if not (dispatch4 < 65) then
                                            v11 = os.clock()
                                            i33.mode = "free"
                                            i33.rail = nil
                                            i33.freeAt = v11
                                            break
                                        end

                                        if i33.mode ~= "hold" then
                                            break
                                        else
                                            dispatch4 = 65
                                        end
                                    end
                                end

                                if dispatchExit3 then
                                    break
                                end
                            end

                            dispatch = 67
                        end
                    elseif dispatch < 69 then
                        if dispatch < 68 then
                            v4 = hands_2[v29.lead]
                            dispatch = if v29.lead ~= "L" then 69 else 68
                        else
                            v6 = "R"
                            dispatch = 70
                        end
                    elseif dispatch < 70 then
                        v6 = "L"
                        dispatch = 70
                    else
                        v5 = hands_2[v6]
                        dispatch = if v4.mode ~= "hold" then 72 else 71
                    end
                elseif dispatch < 74 then
                    if dispatch < 72 then
                        rail_3 = v4.rail
                        dispatch = if rail_3 then 79 else 72
                    elseif dispatch < 73 then
                        dispatch = if v5.mode ~= "hold" then 74 else 73
                    else
                        rail_3 = v5.rail
                        dispatch = if rail_3 then 79 else 74
                    end
                elseif dispatch < 76 then
                    if dispatch < 75 then
                        dispatch = if v4.mode ~= "reach" then 76 else 75
                    else
                        rail_3 = v4.rail
                        dispatch = if rail_3 then 79 else 76
                    end
                elseif dispatch < 77 then
                    dispatch = if v5.mode ~= "reach" then 78 else 77
                else
                    rail_3 = v5.rail
                    dispatch = if rail_3 then 79 else 78
                end
            elseif dispatch < 93 then
                if dispatch < 84 then
                    if dispatch < 81 then
                        if dispatch < 79 then
                            rail_3 = nil
                            dispatch = 79
                        else
                            dispatch = if dispatch < 80 then
                                if not v27 then 88 else 80
                            else
                                if not rail_3 then 88 else 81
                        end
                    elseif dispatch < 82 then
                        CurrentCamera = Workspace.CurrentCamera
                        dispatch = if not CurrentCamera then 83 else 82
                    elseif dispatch < 83 then
                        LookVector = CurrentCamera.CFrame.LookVector
                        dispatch = if LookVector then 84 else 83
                    else
                        LookVector = v1.CFrame.LookVector
                        dispatch = 84
                    end
                elseif dispatch < 89 then
                    if dispatch < 87 then
                        AssemblyLinearVelocity = AssemblyLinearVelocity + LookVector * 7 * v31
                        v7 = hands_2
                        v8 = nil
                        v9 = nil
                        local dispatchExit4 = nil

                        for i34, i35 in v7, v8, v9 do
                            local dispatch5 = 85

                            while true do
                                v14 = os.clock()
                                i35.mode = "free"
                                i35.rail = nil
                                i35.freeAt = v14
                                break
                            end

                            if dispatchExit4 then
                                break
                            end
                        end

                        dispatch = 87
                    elseif dispatch < 88 then
                        v29.regrab = 0.45
                        v29.travel = Vector3.new(0, 0, 0)
                        v29.rail = nil
                        dispatch = 192
                    else
                        dispatch = if not rail_3 then 191 else 89
                    end
                elseif dispatch < 91 then
                    if dispatch < 90 then
                        v7, v8 = pickRail(v29, v1, v26, v28, v31)
                        dispatch = if not v7 then 91 else 90
                    else
                        v29.rail = v7
                        dispatch = 91
                    end
                elseif dispatch < 92 then
                    v12 = v7 or rail_3
                    Size_2 = v12.Size
                    dispatch = if not (Size_2.Y <= Size_2.X) then 94 else 92
                else
                    dispatch = if not (Size_2.Z <= Size_2.X) then 94 else 93
                end
            elseif dispatch < 113 then
                if dispatch < 96 then
                    if dispatch < 94 then
                        RightVector_2 = v12.CFrame.RightVector
                        v15 = Size_2.X / 2
                        dispatch = 97
                    elseif dispatch < 95 then
                        dispatch = if not (Size_2.Z <= Size_2.Y) then 96 else 95
                    else
                        RightVector_2 = v12.CFrame.UpVector
                        v15 = Size_2.Y / 2
                        dispatch = 97
                    end
                elseif dispatch < 108 then
                    if dispatch < 97 then
                        RightVector_2 = v12.CFrame.LookVector
                        v15 = Size_2.Z / 2
                        dispatch = 97
                    else
                        Position_2 = v12.Position
                        v10 = RightVector_2
                        v11 = v15
                        v29.travel = v10 * v8
                        v12 = hands_2
                        v13 = nil
                        v14 = nil
                        local dispatchExit5 = nil

                        for i36, i37 in v12, v13, v14 do
                            local dispatch6 = 98

                            while true do
                                if dispatch6 < 102 then
                                    if dispatch6 < 100 then
                                        if not (dispatch6 < 99) then
                                            v18 = (i37.k or 0) + v22 / 0.38
                                            i37.k = math.min(v18, 1)
                                            v17 = arcPoint
                                            from = i37.from
                                            rail_4 = i37.rail
                                            to = i37.to
                                            Size_4 = rail_4.Size
                                            dispatch6 = if not (Size_4.Y <= Size_4.X) then 102 else 100
                                        elseif i37.mode ~= "reach" then
                                            break
                                        else
                                            dispatch6 = 99
                                        end
                                    elseif dispatch6 < 101 then
                                        dispatch6 = if not (Size_4.Z <= Size_4.X) then 102 else 101
                                    else
                                        RightVector_4 = rail_4.CFrame.RightVector
                                        v25 = Size_4.X / 2
                                        dispatch6 = 105
                                    end
                                elseif dispatch6 < 104 then
                                    if dispatch6 < 103 then
                                        dispatch6 = if not (Size_4.Z <= Size_4.Y) then 104 else 103
                                    else
                                        RightVector_4 = rail_4.CFrame.UpVector
                                        v25 = Size_4.Y / 2
                                        dispatch6 = 105
                                    end
                                elseif dispatch6 < 105 then
                                    RightVector_4 = rail_4.CFrame.LookVector
                                    v25 = Size_4.Z / 2
                                    dispatch6 = 105
                                else
                                    if not (dispatch6 < 106) then
                                        to_2 = i37.to
                                        i37.mode = "hold"
                                        i37.t = to_2
                                        v29.lead = i36
                                        break
                                    end

                                    v24 = v25
                                    v19 = rail_4.Position
                                        + RightVector_4 * math.clamp(to, -v24, v24)
                                    i37.p = v17(from, v19, i37.k, v1.Position, v31)

                                    if not (1 <= i37.k) then
                                        break
                                    else
                                        dispatch6 = 106
                                    end
                                end
                            end

                            if dispatchExit5 then
                                break
                            end
                        end

                        dispatch = 108
                    end
                elseif dispatch < 112 then
                    v12 = {}
                    v13 = hands_2
                    v14 = nil
                    v15 = nil
                    local dispatchExit6 = nil

                    for i38, i39 in v13, v14, v15 do
                        local dispatch7 = 109

                        while true do
                            if not (dispatch7 < 110) then
                                table.insert(v12, i38)
                                break
                            end

                            if i39.mode ~= "hold" then
                                break
                            else
                                dispatch7 = 110
                            end
                        end

                        if dispatchExit6 then
                            break
                        end
                    end

                    dispatch = 112
                else
                    dispatch = if not v7 then 159 else 113
                end
            elseif dispatch < 116 then
                if dispatch < 114 then
                    dispatch = if v8 == 0 then 159 else 114
                elseif dispatch < 115 then
                    v13 = true
                    dispatch = if hands_2.L.mode == "reach" then 118 else 115
                else
                    dispatch = if hands_2.R.mode == "reach" then 117 else 116
                end
            elseif not (dispatch < 118) then
                dispatch = if dispatch < 119 then
                    if v13 then 145 else 119
                else
                    if not (#v12 >= 1) then 145 else 120
            else
                v13 = not (dispatch < 117)
                dispatch = 118
            end
        elseif dispatch < 168 then
            if dispatch < 140 then
                if dispatch < 133 then
                    if dispatch < 130 then
                        if dispatch < 128 then
                            v14 = nil
                            v15 = nil
                            v16 = v12
                            v17 = nil
                            v18 = nil
                            local dispatchExit7 = nil

                            for i40, i41 in v16, v17, v18 do
                                local dispatch8 = 121

                                while true do
                                    if dispatch8 < 124 then
                                        if dispatch8 < 122 then
                                            v23 = (hands_2[i41].p - Position_2):Dot(v10) * v8
                                            dispatch8 = if not v14 then 123 else 122
                                        elseif dispatch8 < 123 then
                                            dispatch8 = if not (v23 < v14.a) then 124 else 123
                                        else
                                            v14 = {side = i41, a = v23}
                                            dispatch8 = 124
                                        end
                                    elseif dispatch8 < 125 then
                                        dispatch8 = if not v15 then 126 else 125
                                    else
                                        if not (dispatch8 < 126) then
                                            v15 = {side = i41, a = v23}
                                            break
                                        end

                                        if not (v15.a < v23) then
                                            break
                                        else
                                            dispatch8 = 126
                                        end
                                    end
                                end

                                if dispatchExit7 then
                                    break
                                end
                            end

                            dispatch = 128
                        elseif dispatch < 129 then
                            dispatch = if #v12 ~= 2 then 130 else 129
                        else
                            side = v14.side
                            dispatch = if side then 133 else 130
                        end
                    elseif dispatch < 131 then
                        dispatch = if v12[1] ~= "L" then 132 else 131
                    else
                        side = if dispatch < 132 then "R" else "L"
                        dispatch = 133
                    end
                elseif dispatch < 136 then
                    if dispatch < 134 then
                        dispatch = if #v12 ~= 2 then 135 else 134
                    elseif dispatch < 135 then
                        side_2 = v15.side
                        dispatch = if side_2 then 136 else 135
                    else
                        side_2 = v12[1]
                        dispatch = 136
                    end
                elseif dispatch < 138 then
                    if dispatch < 137 then
                        v15 = hands_2[side_2]
                        v14 = hands_2[side]
                        v17 = math.clamp((v15.p - Position_2):Dot(v10), -v11, v11)
                        v15 = math.clamp(v17 + v8 * 0.95 * v31, -v11, v11)
                        v18 = math.abs(v15 - v17)
                        dispatch = if not (v31 * 0.2 < v18) then 145 else 137
                    else
                        dispatch = if v14.mode ~= "free" then 139 else 138
                    end
                elseif dispatch < 139 then
                    dispatch = if not (os.clock() - (v14.freeAt or 0) < 0.35) then 140 else 139
                else
                    p_2 = v14.p
                    dispatch = 144
                end
            elseif dispatch < 147 then
                if dispatch < 143 then
                    if dispatch < 141 then
                        CFrame_4 = v1.CFrame
                        dispatch = if side ~= "L" then 142 else 141
                    else
                        v23 = if dispatch < 142 then -0.55 else 0.55
                        dispatch = 143
                    end
                elseif dispatch < 145 then
                    if dispatch < 144 then
                        p_2 = CFrame_4:PointToWorldSpace((Vector3.new(v23, 0.9, -0.7)) * v31)
                        dispatch = 144
                    else
                        v14.from = p_2
                        v14.mode = "reach"
                        v14.rail = v7
                        v14.to = v15
                        v14.k = 0
                        dispatch = 145
                    end
                elseif dispatch < 146 then
                    dispatch = if not (#v12 >= 1) then 147 else 146
                else
                    AssemblyLinearVelocity = AssemblyLinearVelocity
                        - (AssemblyLinearVelocity
                            - v29.travel * (AssemblyLinearVelocity:Dot(v29.travel)))
                            * (1 - math.exp(v22 * -6))
                    dispatch = 147
                end
            elseif dispatch < 160 then
                if dispatch < 158 then
                    v14 = v12
                    v15 = nil
                    v16 = nil
                    local dispatchExit8 = nil

                    for i42, i43 in v14, v15, v16 do
                        local dispatch9 = 148

                        while true do
                            if dispatch9 < 152 then
                                if dispatch9 < 150 then
                                    if dispatch9 < 149 then
                                        v19 = hands_2[i43]
                                        dispatch9 = if not v1.Parent then 150 else 149
                                    else
                                        Shoulder_2 = Rig.get(v1.Parent).Shoulder
                                        dispatch9 = if Shoulder_2 then 151 else 150
                                    end
                                elseif dispatch9 < 151 then
                                    Shoulder_2 = Vector3.new(0.5, 1.2999999523162842, 0)
                                    dispatch9 = 151
                                else
                                    CFrame_5 = v1.CFrame
                                    dispatch9 = if i43 ~= "L" then 153 else 152
                                end
                            elseif dispatch9 < 154 then
                                if dispatch9 < 153 then
                                    X_6 = -Shoulder_2.X
                                    dispatch9 = if X_6 then 154 else 153
                                else
                                    X_6 = Shoulder_2.X
                                    dispatch9 = 154
                                end
                            elseif dispatch9 < 155 then
                                v21 = (v19.p - (CFrame_5:PointToWorldSpace((Vector3.new(X_6, Shoulder_2.Y, Shoulder_2.Z)) * v31))):Dot(v29.travel)

                                if not (v31 * -0.45 < v21) then
                                    break
                                else
                                    dispatch9 = 155
                                end
                            else
                                if not (dispatch9 < 156) then
                                    AssemblyLinearVelocity = AssemblyLinearVelocity
                                        + v29.travel * math.min(v19 * 4, v31 * 9) * v22
                                            / #v12
                                    break
                                end

                                v20 = AssemblyLinearVelocity:Dot(v29.travel)
                                v19 = v31 * 4.2 - v20

                                if not (v19 > 0) then
                                    break
                                else
                                    dispatch9 = 156
                                end
                            end
                        end

                        if dispatchExit8 then
                            break
                        end
                    end

                    dispatch = 158
                else
                    dispatch = if dispatch < 159 then 161 else if not (#v12 >= 1) then 161 else 160
                end
            elseif dispatch < 162 then
                if dispatch < 161 then
                    AssemblyLinearVelocity = AssemblyLinearVelocity * math.exp(v22 * -3.5)
                    dispatch = 161
                else
                    dispatch = if not (#v12 > 0) then 192 else 162
                end
            elseif dispatch < 167 then
                v13 = v12
                v14 = nil
                v15 = nil
                local dispatchExit9 = nil

                for i44, i45 in v13, v14, v15 do
                    local dispatch10 = 163

                    while true do
                        if not (dispatch10 < 164) then
                            if not (dispatch10 < 165) then
                                rail_3 = v7
                                break
                            end

                            if hands_2[i45].rail ~= v7 then
                                break
                            else
                                dispatch10 = 165
                            end
                        elseif not v7 then
                            break
                        else
                            dispatch10 = 164
                        end
                    end

                    if dispatchExit9 then
                        break
                    end
                end

                dispatch = 167
            else
                Size_3 = rail_3.Size
                dispatch = if not (Size_3.Y <= Size_3.X) then 170 else 168
            end
        elseif dispatch < 182 then
            if dispatch < 175 then
                if dispatch < 171 then
                    if dispatch < 169 then
                        dispatch = if not (Size_3.Z <= Size_3.X) then 170 else 169
                    elseif dispatch < 170 then
                        RightVector_3 = rail_3.CFrame.RightVector
                        v17 = Size_3.X / 2
                        dispatch = 173
                    else
                        dispatch = if not (Size_3.Z <= Size_3.Y) then 172 else 171
                    end
                elseif dispatch < 173 then
                    if dispatch < 172 then
                        RightVector_3 = rail_3.CFrame.UpVector
                        v17 = Size_3.Y / 2
                    else
                        RightVector_3 = rail_3.CFrame.LookVector
                        v17 = Size_3.Z / 2
                    end

                    dispatch = 173
                elseif dispatch < 174 then
                    Position_3 = rail_3.Position
                    v14 = RightVector_3
                    Position_4 = v1.Position
                    v13 = Position_4 - (Position_3 + v14 * (Position_4 - Position_3):Dot(v14))
                    Magnitude = v13.Magnitude
                    dispatch = if not (Magnitude > 0.001) then 179 else 174
                else
                    v8 = v13 / Magnitude
                    v15 = AssemblyLinearVelocity:Dot(v8)
                    v15 = v8 * ((v31 * 1.75 - Magnitude) * 18 - v15 * 6) * v22
                    dispatch = if not (0 < v29.travel.Magnitude) then 176 else 175
                end
            elseif dispatch < 178 then
                if dispatch < 176 then
                    v15 = v15 - v29.travel * v15:Dot(v29.travel)
                    dispatch = 176
                elseif dispatch < 177 then
                    v30 = AssemblyLinearVelocity + v15
                    v16 = v30 - v14 * v30:Dot(v14) - v8 * v30:Dot(v8)
                    dispatch = if not (0 < v29.travel.Magnitude) then 178 else 177
                else
                    v16 = v16 - v29.travel * v16:Dot(v29.travel)
                    dispatch = 178
                end
            elseif dispatch < 180 then
                if dispatch < 179 then
                    AssemblyLinearVelocity = v30 - v16 * (1 - math.exp(v22 * -6))
                    dispatch = 179
                else
                    dispatch = if not (0 < v29.travel.Magnitude) then 181 else 180
                end
            elseif dispatch < 181 then
                travel_10 = v29.travel
                dispatch = if travel_10 then 184 else 181
            else
                dispatch = if not (0 <= (v14:Dot(v1.CFrame.UpVector))) then 183 else 182
            end
        elseif dispatch < 189 then
            if dispatch < 185 then
                if dispatch < 183 then
                    travel_10 = v14
                    dispatch = if travel_10 then 184 else 183
                elseif dispatch < 184 then
                    travel_10 = -v14
                    dispatch = 184
                else
                    dispatch = if not (0.001 < v13.Magnitude) then 186 else 185
                end
            elseif dispatch < 187 then
                if dispatch < 186 then
                    Unit = v13.Unit
                    dispatch = if Unit then 187 else 186
                else
                    Unit = v1.CFrame.LookVector
                    dispatch = 187
                end
            elseif dispatch < 188 then
                v14 = -Unit
                v14 = v14 - travel_10 * v14:Dot(travel_10)
                dispatch = if not (0.001 < v14.Magnitude) then 189 else 188
            else
                Unit_2 = v14.Unit
                dispatch = if Unit_2 then 190 else 189
            end
        elseif dispatch < 192 then
            if dispatch < 190 then
                Unit_2 = v1.CFrame.LookVector
                dispatch = 190
            else
                if dispatch < 191 then
                    v14 = Unit_2
                    Unit_3 = (travel_10 * 0.9271838545667874 + v14 * 0.374606593415912).Unit
                    v14 = CFrame.lookAt(Position_4, Position_4 + (v14 * 0.9271838545667874 - travel_10 * 0.374606593415912).Unit, Unit_3)
                    v29.face = v29.face:Lerp(v14, 1 - (math.exp(v22 * -2.2)))
                else
                    v29.travel = Vector3.new(0, 0, 0)
                    AssemblyLinearVelocity = AssemblyLinearVelocity * math.exp(v22 * -0.02)
                end

                dispatch = 192
            end
        elseif not (dispatch < 194) then
            if not (dispatch < 195) then
                v29.accel = v7
                v29.vel = AssemblyLinearVelocity

                return true
            end

            v7 = Vector3.new(0, 0, 0)
            dispatch = 195
        elseif dispatch < 193 then
            v29.align.CFrame = v29.face.Rotation
            v1.AssemblyLinearVelocity = AssemblyLinearVelocity
            dispatch = if not (v22 > 0) then 194 else 193
        else
            v7 = (AssemblyLinearVelocity - v29.vel) / v22
            dispatch = if v7 then 195 else 194
        end
    end
end

function u15.carry(a1, a2) -- Line: 522; upvalues: u16 (val); types: a1: userdata, a2: userdata
    local v1 = u16[a1]

    if not v1 then
        return
    end

    local v2 = nil
    local v3 = nil
    local v4 = a2

    for i, j in v1.hands, v2, v3 do
        if j.p then
            j.p = v4 * j.p
        end

        if j.from then
            j.from = v4 * j.from
        end
    end

    v1.face = v4 * v1.face

    if 0 < v1.travel.Magnitude then
        v1.travel = v4:VectorToWorldSpace(v1.travel)
    end

    v1.vel = v4:VectorToWorldSpace(v1.vel)
end

function u15.share(a1) -- Line: 546; upvalues: u16 (val); types: a1: userdata
    local v1 = u16[a1]

    if v1 and v1.on then
        local RightVector, Size, p, rail, to, v2, v3, v4
        local v5 = {}
        local v6 = nil
        local v7 = nil

        for i, j in v1.hands, v6, v7 do
            if j.mode ~= "reach" then
                if j.mode ~= "hold" then
                    v5[i] = {mode = "free"}
                else
                    v4 = {mode = "hold", k = 1, p = j.p}
                    v5[i] = v4
                end
            elseif j.rail then
                v4 = {mode = "reach"}

                if j.mode ~= "reach" or not j.rail then
                    p = j.p
                else
                    rail = j.rail
                    to = j.to
                    Size = rail.Size

                    if not (Size.Y <= Size.X) then
                        if not (Size.Z <= Size.Y) then
                            RightVector = rail.CFrame.LookVector
                            v3 = Size.Z / 2
                        else
                            RightVector = rail.CFrame.UpVector
                            v3 = Size.Y / 2
                        end
                    elseif Size.Z <= Size.X then
                        RightVector = rail.CFrame.RightVector
                        v3 = Size.X / 2
                    elseif not (Size.Z <= Size.Y) then
                        RightVector = rail.CFrame.LookVector
                        v3 = Size.Z / 2
                    else
                        RightVector = rail.CFrame.UpVector
                        v3 = Size.Y / 2
                    end

                    v2 = v3
                    p = rail.Position + RightVector * math.clamp(to, -v2, v2)
                end

                v4.p = p
                v4.k = j.k or 0
                v5[i] = v4
            elseif j.mode ~= "hold" then
                v5[i] = {mode = "free"}
            else
                v4 = {mode = "hold", k = 1, p = j.p}
                v5[i] = v4
            end
        end

        return v5
    end

    return nil
end

function u15.net(a1, a2) -- Line: 566; upvalues: u20 (val); types: a1: userdata
    local v1, v2

    if not a2 then
        u20[a1] = nil
        return
    end

    local v3 = u20[a1]

    if not v3 then
        u20[a1] = {
            on = true,
            net = true,
            travel = Vector3.new(0, 0, 0),
            accel = Vector3.new(0, 0, 0),
            hands = {L = {mode = "free", t = 0}, R = {mode = "free", t = 0}},
        }
    end

    v3.at = os.clock()
    local v4 = nil
    local v5 = nil

    for i, j in a2, v4, v5 do
        v2 = v3.hands[i]

        if v2 then
            if j.mode ~= "free" then
                if v2.mode == "free"
                    or not v2.goal
                    or 0.05 < (j.p - v2.goal).Magnitude then
                    v2.from = not (v2.mode == "free") and v2.p or nil
                    v2.goal = j.p
                    v2.k = 0
                    v2.rate = 1 / math.max((1 - j.k) * 0.38, 0.12)
                    v2.mode = "reach"
                end
            elseif v2.mode ~= "free" then
                v1 = os.clock()
                v2.mode = "free"
                v2.goal = nil
                v2.freeAt = v1
            end
        end
    end
end

local function drawRemote(a1, a2, a3, a4)
    -- Line: 602
    -- upvalues: scaleOf (val), arcPoint (val)
    -- types: a2: userdata, a3: userdata, a4: number
    local CFrame_2, goal, v1, v2
    local v3 = scaleOf(a2)
    local AssemblyLinearVelocity = a3.AssemblyLinearVelocity
    a1.accel = a1.accel:Lerp(a4 > 0 and a1.vel and (AssemblyLinearVelocity - a1.vel) / a4 or Vector3.new(0, 0, 0), 1 - (math.exp(a4 * -8)))
    a1.vel = AssemblyLinearVelocity
    local v4 = nil
    local v5 = nil

    for i, j in a1.hands, v4, v5 do
        if j.mode == "reach" then
            if not j.from then
                CFrame_2 = a3.CFrame
                v2 = (Vector3.new(if i ~= "L" then 0.55 else -0.55, 0.9, -0.7)) * v3
                j.from = CFrame_2:PointToWorldSpace(v2)
            end

            v1 = j.k + a4 * j.rate
            j.k = math.min(v1, 1)
            j.p = arcPoint(j.from, j.goal, j.k, a3.Position, v3)

            if 1 <= j.k then
                goal = j.goal
                j.mode = "hold"
                j.p = goal
            end
        elseif j.mode == "hold" then
            j.p = j.goal
        elseif not j.p then
            j.p = a3.Position
        end
    end

    return a1
end

function u15.guess(a1, a2, a3)
    -- Line: 630
    -- upvalues: u16 (val), u20 (val), drawRemote (val), u15 (val), scaleOf (val), nearestRail (val), Rig (val)
    -- types: a1: userdata, a2: userdata, a3: number?
    local Shoulder, hands, v1, v2, v3, v4, v5
    local v6 = u16[a1]

    if v6 and v6.on then
        return v6
    end

    v6 = u20[a1]

    if v6 and os.clock() - v6.at < 5 and a1:GetAttribute("IKHandsGuess") ~= true then
        return (drawRemote(v6, a1, a2, a3 or 0))
    end

    if not u15.isOn(a1, a2) then
        return nil
    end

    v6 = {
        on = true,
        travel = Vector3.new(0, 0, 0),
        accel = Vector3.new(0, 0, 0),
        guessed = true,
    }
    v6.hands = {}
    v6.vel = a2.AssemblyLinearVelocity
    local v7 = {"L", "R"}
    local v8 = nil
    local v9 = nil
    local v10, v11 = a1, a2

    for i, j in v7, v8, v9 do
        v5 = scaleOf(v10)
        Shoulder = v11.Parent and Rig.get(v11.Parent).Shoulder
            or Vector3.new(0.5, 1.2999999523162842, 0)
        v1, v2, v3 = nearestRail(v11.CFrame:PointToWorldSpace((Vector3.new(not (j ~= "L") and -Shoulder.X or Shoulder.X, Shoulder.Y, Shoulder.Z)) * v5), v5 * 2.35)
        hands = v6.hands
        v4 = v1 and {mode = "hold", rail = v1, t = v2, p = v3}
            or {mode = "free", t = 0, p = v11.Position}
        hands[j] = v4
    end

    return v6
end

function u15.forget(a1) -- Line: 651; upvalues: u20 (val), u16 (val); types: a1: userdata
    u20[a1] = nil
    local u4 = u16[a1]

    if u4 then
        pcall(function() -- Line: 655; upvalues: u4 (val)
            u4.force:Destroy()
            u4.align:Destroy()
            u4.att:Destroy()
        end)

        u16[a1] = nil
    end
end

return u15