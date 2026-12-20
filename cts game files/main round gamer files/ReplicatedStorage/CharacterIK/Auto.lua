-- Script path: game:GetService("ReplicatedStorage").CharacterIK.Auto
-- Decompile time: 62.90 ms

local u0 = {}
local new = Vector3.new
u0.HRP_SIZE = Vector3.new(2, 2, 1)
u0.HIP_BELOW = 0.8
u0.REF_LEG = 2.5231

function u0.rootPart(a1) -- Line: 23; types: a1: userdata
    local HumanoidRootPart = a1:FindFirstChild("HumanoidRootPart") or a1:FindFirstChild("RootPart")

    if HumanoidRootPart and HumanoidRootPart:IsA("BasePart") then
        return HumanoidRootPart
    end

    for i, j in a1:GetChildren() do
        if j:IsA("BasePart") and j:FindFirstChildWhichIsA("Bone") then
            return j
        end
    end

    return nil
end

function u0.topBone(a1) -- Line: 38; types: a1: userdata
    local v1
    local v2 = nil
    local v3 = -1

    for i, j in a1:GetChildren() do
        if j:IsA("Bone") then
            v1 = 0

            for k, n in j:GetDescendants() do
                if n:IsA("Bone") then
                    v1 = v1 + 1
                end
            end

            if v3 < v1 then
                v2 = j
                v3 = v1
            end
        end
    end

    return v2
end

function u0.isRaw(a1) -- Line: 57; upvalues: u0 (val); types: a1: userdata
    if a1:IsA("Model") and not a1:FindFirstChildOfClass("Humanoid") then
        local v1 = u0.rootPart(a1)
        local v2 = false

        if v1 ~= nil then
            v2 = u0.topBone(v1) ~= nil
        end

        return v2
    end

    return false
end

function u0.bones(a1) -- Line: 65; types: a1: userdata
    local v1 = {}

    for i, j in a1:GetDescendants() do
        if j:IsA("Bone") then
            v1[j.Name] = j
        end
    end

    return v1
end

local function meshes(a1) -- Line: 75
    local v1 = {}

    for i, j in a1:GetChildren() do
        if j:IsA("MeshPart") then
            table.insert(v1, j)
        end
    end

    return v1
end

local function rest(a1) -- Line: 86; types: a1: userdata
    local CFrame_2 = a1.CFrame
    local Parent = a1.Parent

    while Parent do
        if not Parent:IsA("Bone") then
            break
        end

        CFrame_2 = Parent.CFrame * CFrame_2
        Parent = Parent.Parent
    end

    return CFrame_2.Position
end

u0.rest = rest

function u0.legLength(a1, a2) -- Line: 99; upvalues: rest (val); types: a1: userdata
    local foot, shin, thigh, v1, v2, v3

    if type(a2) ~= "table" then
        return nil
    end

    local v4 = 0
    local v5 = 0
    local v6 = nil
    local v7 = nil
    local v8 = a1

    for i, j in a2, v6, v7 do
        thigh = j.thigh and v8:FindFirstChild(j.thigh, true)
        shin = j.shin and v8:FindFirstChild(j.shin, true)
        foot = j.foot and v8:FindFirstChild(j.foot, true)

        if thigh
            and shin
            and foot
            and thigh:IsA("Bone")
            and shin:IsA("Bone")
            and foot:IsA("Bone") then
            v1 = rest(thigh)
            v2 = rest(shin)
            v3 = rest(foot)
            v4 = v4 + ((v2 - v1).Magnitude + (v3 - v2).Magnitude)
            v5 = v5 + 1
        end
    end

    return v5 > 0 and v4 / v5 or nil
end

local function extentY(a1, a2) -- Line: 118; upvalues: meshes (val), new (val)
    local v1, v2, v3, v4, v5, v6, v7, v8, v9
    local v10 = (1 / 0)
    local v11 = (-1 / 0)

    for i, j in meshes(a1) do
        v9 = a2.CFrame:ToObjectSpace(j.CFrame)
        v1 = j.Size / 2
        v2 = {-1, 1}
        v3 = nil
        v4 = nil

        for k, n in v2, v3, v4 do
            v5 = {-1, 1}
            v6 = nil
            v7 = nil

            for m, i5 in v5, v6, v7 do
                for i6, i7 in {-1, 1} do
                    v8 = v9 * new(n * v1.X, i5 * v1.Y, i7 * v1.Z)
                    v10 = math.min(v10, v8.Y)
                    v11 = math.max(v11, v8.Y)
                end
            end
        end
    end

    return v10, v11
end

local function sideOf(a1) -- Line: 136; types: a1: string
    local v1 = a1:lower()

    if not v1:find("left")
        and not v1:match("[%._%-:]l$")
        and not v1:match("^l[%._%-]")
        and not v1:match("[%._%-]l[%._%-]") then
        if not v1:find("right")
            and not v1:match("[%._%-:]r$")
            and not v1:match("^r[%._%-]")
            and not v1:match("[%._%-]r[%._%-]") then
            return nil
        end

        return "R"
    end

    return "L"
end

u0.sideOf = sideOf

local function find(a1, a2, a3, a4) -- Line: 148; upvalues: sideOf (val)
    local v1, v2
    local v3 = nil
    local v4 = nil
    local v5 = nil
    local v6, v7, v8 = a2, a3, a4

    for i, j in a1, v4, v5 do
        if sideOf(i) == v6 then
            v1 = (i:lower():gsub("left", "")):gsub("right", "")
            v2 = false

            for k, n in v7 do
                if v1:find(n) then
                    v2 = true
                    break
                end
            end

            for m, i5 in v8 or {} do
                if v1:find(i5) then
                    v2 = false
                end
            end

            if v2 then
                if not v3
                    or #i < #v3.Name
                    or #i == #v3.Name and i < v3.Name then
                    v3 = j
                end
            end
        end
    end

    return v3
end

function u0.draft(a1, a2)
    -- Line: 175
    -- upvalues: u0 (val), find (val), sideOf (val), extentY (val), rest (val), new (val)
    -- types: a1: userdata, a2: string?
    local v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12
    local u1356 = u0.bones(a1)
    local v13 = u0.rootPart(a1)
    local v14 = v13 and u0.topBone(v13)
    local u1432 = {}

    local function need(a1, a2) -- Line: 180; upvalues: u1432 (val)
        if not a1 then
            table.insert(u1432, "couldn't find " .. a2)
        end

        return a1 and a1.Name or nil
    end

    local v15 = {}
    local v16 = {}
    local v17 = {"L", "R"}
    local v18 = nil
    local v19 = nil

    for i, j in v17, v18, v19 do
        v5 = find(
            u1356,
            j,
            {"thigh", "upleg", "upperleg", "hip"},
            {"twist"}
        )
        v6 = find(
            u1356,
            j,
            {"shin", "calf", "lowerleg", "knee", "leg"},
            {"up", "upper", "twist", "thigh"}
        )
        v7 = find(
            u1356,
            j,
            {"foot", "ankle"},
            {"ik", "toe"}
        )
        v8 = find(
            u1356,
            j,
            {"toe", "ball"},
            {"end"}
        )
        v9 = {}
        v11 = j .. " thigh"

        if not v5 then
            table.insert(u1432, "couldn't find " .. v11)
        end

        v9.thigh = v5 and v5.Name or nil
        v11 = j .. " shin"

        if not v6 then
            table.insert(u1432, "couldn't find " .. v11)
        end

        v9.shin = v6 and v6.Name or nil
        v11 = j .. " foot"

        if not v7 then
            table.insert(u1432, "couldn't find " .. v11)
        end

        v9.foot = v7 and v7.Name or nil
        v9.toe = v8 and v8.Name or nil
        v15[j] = v9
        v8 = find(
            u1356,
            j,
            {"shoulder", "clavicle"},
            {}
        )
        v7 = find(
            u1356,
            j,
            {"upper_arm", "upperarm", "arm"},
            {"fore", "lower", "twist"}
        )
        v6 = find(
            u1356,
            j,
            {"forearm", "lowerarm", "fore"},
            {"twist"}
        )
        v5 = find(
            u1356,
            j,
            {"hand", "wrist"},
            {"ik", "index", "thumb", "middle", "ring", "pinky"}
        )
        v9 = {shoulder = v8 and v8.Name or nil}
        v11 = j .. " upper arm"

        if not v7 then
            table.insert(u1432, "couldn't find " .. v11)
        end

        v9.upper = v7 and v7.Name or nil
        v11 = j .. " forearm"

        if not v6 then
            table.insert(u1432, "couldn't find " .. v11)
        end

        v9.fore = v6 and v6.Name or nil
        v11 = j .. " hand"

        if not v5 then
            table.insert(u1432, "couldn't find " .. v11)
        end

        v9.hand = v5 and v5.Name or nil
        v16[j] = v9
    end

    local thigh = v15.L.thigh and u1356[v15.L.thigh]
    local Parent = thigh and thigh.Parent
    local v20 = {}

    local function count(a1) -- Line: 204
        local v1 = 0

        for i, j in a1:GetDescendants() do
            if j:IsA("Bone") then
                v1 = v1 + 1
            end
        end

        return v1
    end

    if not Parent or not Parent:IsA("Bone") then
        table.insert(u1432, "couldn't trace the spine (the thighs have no bone parent)")
    else
        v19 = Parent

        while v19 do
            table.insert(v20, v19.Name)

            v3 = nil
            v4 = 0

            for k, n in v19:GetChildren() do
                if n:IsA("Bone") and not sideOf(n.Name) then
                    v10 = count(n)

                    if v4 < v10 or v10 == v4 and v3 and n.Name < v3.Name then
                        v3 = n
                        v4 = v10
                    end
                end
            end

            v19 = v3 and v4 > 0 and v3 or v3 and #v20 < 3 and v3 or nil
        end
    end

    v18 = {}
    v17 = #v20

    if v17 >= 2 then
        v19 = v20[1]
        v3 = v20[v17]
        v18.pelvis = v19
        v18.head = v3

        if v17 >= 3 then
            v18.neck = v20[v17 - 1]
        end

        v19 = {}
        v3 = v17 - 2

        for m = 2, v3 do
            table.insert(v19, v20[m])
        end

        if #v19 >= 4 then
            v3 = v19[1]
            v4 = v19[2]
            v5 = v19[#v19 - 1]
            v6 = v19[#v19]
            v18.spine1 = v3
            v18.spine2 = v4
            v18.chest = v5
            v18.upperChest = v6
        elseif #v19 == 3 then
            v3 = v19[1]
            v4 = v19[2]
            v5 = v19[3]
            v18.spine1 = v3
            v18.spine2 = v4
            v18.chest = v5
        elseif #v19 == 2 then
            v3 = v19[1]
            v4 = v19[2]
            v18.spine1 = v3
            v18.chest = v4
        elseif #v19 == 1 then
            v18.chest = v19[1]
        end
    end

    v19 = 0
    v3 = 5

    if v13 then
        v4, v5 = extentY(v1, v13)
        v19 = v4
        v3 = v5
    end

    local function at(a1) -- Line: 257; upvalues: u1356 (val), rest (upval)
        local v1 = a1 and u1356[a1]
        return v1 and rest(v1)
    end

    v20 = u0.legLength(v1, v15)
    v13 = v20 and v20 / u0.REF_LEG or 1

    if (math.abs(v13 - 1)) < 0.01 then
        v13 = 1
    end

    local foot = v15.L.foot
    v20 = foot and u1356[foot]
    v4 = v20 and rest(v20)
    local toe = v15.L.toe
    v7 = toe and u1356[toe]
    v5 = v7 and rest(v7)
    v6 = v4 and (v4.Y - v19) / v13 or 0.27
    v7 = v4
        and v5
            and new(v5.X - v4.X, 0, v5.Z - v4.Z).Magnitude * 1.35 / v13
        or 0.5
    local thigh_2 = v15.L.thigh
    v5 = thigh_2 and u1356[thigh_2]
    v8 = v5 and rest(v5)
    local thigh_3 = v15.R.thigh
    v4 = thigh_3 and u1356[thigh_3]
    v9 = v4 and rest(v4)
    v10 = v8 and v9 and (v8.Y + v9.Y) / 2 or v19 + 3 * v13
    v9 = 0

    if u0.isRaw(v1) then
        v9 = v19 + math.max(v10 - v19 - 0.8 * v13, 0.5 * v13) + 2 * v13 / 2
    end

    local upper = v16.R.upper
    v10 = upper and u1356[upper]
    v11 = v10 and rest(v10)
    local hand = v16.R.hand
    v8 = hand and u1356[hand]
    local v21 = v8 and rest(v8)
    v19 = 68

    if v11 and v21 then
        v12 = v21 - v11
        v19 = math.floor(80 - (math.deg((math.asin((math.clamp(-v12.Y / v12.Magnitude, -1, 1)))))) + 0.5)
    end

    local head = v18.head
    v21 = head and u1356[head]
    v12 = v21 and rest(v21)
    local pelvis = v18.pelvis
    local v22 = pelvis and u1356[pelvis]
    local v23 = v22 and rest(v22)
    v17 = find(
        u1356,
        "L",
        {"eye"},
        {"brow", "lid", "lash", "target"}
    )
    local v24 = find(
        u1356,
        "R",
        {"eye"},
        {"brow", "lid", "lash", "target"}
    )
    v22 = {Auto = true, Name = v2}
    v22.Root = v14 and v14.Name or nil
    v22.Body = v18
    v22.Legs = v15
    v22.Arms = v16
    v22.SoleNormal = {L = Vector3.new(0, 1, 0), R = Vector3.new(0, 1, 0)}
    v22.ArmDown = v19
    v22.AnkleHeight = v6
    v22.Foot = {heel = v7 * 0.55, toe = v7, width = v7 * 0.95}
    v22.LegLength = u0.REF_LEG
    v22.HeadLever = v12 and v23 and (v3 - v23.Y) / v13 or 2.3
    v22.HeadTop = v12 and (v3 - v12.Y) / v13 or 0.9
    local v25 = v11 and new(math.abs(v11.X), v11.Y - v9, 0) / v13
        or Vector3.new(0.5, 1.2999999523162842, 0)
    v22.Shoulder = v25
    v22.Eyes = not (not v17 or not v24)
        and {
            Out = 0.03,
            In = 0.01,
            UpDown = 0.015,
            L = v17.Name,
            R = v24.Name,
        }
        or nil

    return v22, u1432
end

function u0.fits(a1, a2) -- Line: 308; upvalues: u0 (val); types: a1: userdata
    local u109 = u0.bones(a1)

    local function has(a1) -- Line: 310; upvalues: u109 (val)
        local v1 = false

        if a1 ~= nil then
            v1 = u109[a1] ~= nil
        end

        return v1
    end

    local Root = a2.Root
    local v1 = false

    if Root ~= nil then
        v1 = u109[Root] ~= nil
    end

    if v1 and a2.Body then
        local head = a2.Body.head
        v1 = false

        if head ~= nil then
            v1 = u109[head] ~= nil
        end

        if v1 and a2.Legs and a2.Arms then
            local foot, fore, hand, shin, thigh, upper, v2
            local v3 = nil
            local v4 = nil

            for i, j in a2.Legs, v3, v4 do
                thigh = j.thigh
                v2 = false

                if thigh ~= nil then
                    v2 = u109[thigh] ~= nil
                end

                if v2 then
                    shin = j.shin
                    v2 = false

                    if shin ~= nil then
                        v2 = u109[shin] ~= nil
                    end

                    if v2 then
                        foot = j.foot
                        v2 = false

                        if foot ~= nil then
                            v2 = u109[foot] ~= nil
                        end

                        if v2 then
                            continue
                        end
                    end
                end

                return false
            end

            v3 = nil
            v4 = nil

            for k, n in a2.Arms, v3, v4 do
                upper = n.upper
                v2 = false

                if upper ~= nil then
                    v2 = u109[upper] ~= nil
                end

                if v2 then
                    fore = n.fore
                    v2 = false

                    if fore ~= nil then
                        v2 = u109[fore] ~= nil
                    end

                    if v2 then
                        hand = n.hand
                        v2 = false

                        if hand ~= nil then
                            v2 = u109[hand] ~= nil
                        end

                        if v2 then
                            continue
                        end
                    end
                end

                return false
            end

            return true
        end
    end

    return false
end

function u0.build(a1, a2)
    -- Line: 335
    -- upvalues: u0 (val), extentY (val), rest (val), meshes (val)
    -- types: a1: userdata
    local thigh, v1
    local v2 = a1:Clone()
    local v3 = u0.rootPart(v2)

    assert(v3, "no root part with bones in " .. (a1:GetFullName()))
    assert(u0.topBone(v3), "no bones under " .. (v3:GetFullName()))

    local v4 = u0.bones(v2)
    local v5 = extentY(v2, v3)
    local v6 = 0
    local v7 = 0
    local v8 = nil
    local v9 = nil
    local v10 = a2

    for i, j in a2.Legs, v8, v9 do
        thigh = j.thigh and v4[j.thigh]

        if thigh then
            v6 = v6 + rest(thigh).Y
            v7 = v7 + 1
        end
    end

    v4 = u0.legLength(v2, v10.Legs)
    local v11 = v4 and v10.LegLength and v4 / v10.LegLength or 1

    if (math.abs(v11 - 1)) < 0.01 then
        v11 = 1
    end

    v4 = Vector3.new(2, 2, 1) * v11
    v7 = math.max((v7 > 0 and v6 / v7 or v5 + 3 * v11) - v5 - 0.8 * v11, 0.5 * v11)
    v6 = v5 + v7 + v4.Y / 2
    v5 = meshes(v2)
    v9 = nil
    local v12 = nil

    for k, n in v5, v9, v12 do
        for m, i5 in n:GetChildren() do
            if i5:IsA("JointInstance") then
                i5:Destroy()
            end
        end

        n.Anchored = false
        n.CanCollide = false
        n.CanTouch = false
        n.CanQuery = false
        n.Massless = true
    end

    v3.Name = "HumanoidRootPart"
    v3.Size = v4
    v3.Transparency = 1
    v3.CanCollide = false
    v3.CanTouch = true
    v3.CanQuery = true
    v3.Massless = false
    v3.Anchored = false
    v3.CFrame = v3.CFrame * CFrame.new(0, v6, 0)

    for i6, i7 in v3:GetChildren() do
        if i7:IsA("Attachment") then
            v1 = CFrame.new(0, -v6, 0)
            i7.CFrame = v1 * i7.CFrame
        end
    end

    for i8, i9 in v5 do
        v6 = Instance.new("Weld")
        v6.Name = i9.Name .. "Weld"
        v6.Part0 = v3
        v6.Part1 = i9
        v6.C0 = v3.CFrame:ToObjectSpace(i9.CFrame)
        v6.Parent = i9
    end

    v5 = Instance.new("Part")
    v5.Name = "Collider"
    v5.Shape = Enum.PartType.Cylinder
    v5.Size = Vector3.new(v4.Y, 1.4 * v11, 1.4 * v11)
    v5.Transparency = 1
    v5.CanCollide = true
    v5.CanTouch = false
    v5.CanQuery = false
    v5.Massless = true
    v5.CastShadow = false
    v5.Anchored = false
    v5.CFrame = v3.CFrame * CFrame.Angles(0, 0, 1.5707963267948966)

    v5:SetAttribute("StandHeight", 2)

    local Weld = Instance.new("Weld")
    Weld.Name = "ColliderWeld"
    Weld.Part0 = v3
    Weld.Part1 = v5
    Weld.C0 = CFrame.Angles(0, 0, 1.5707963267948966)
    Weld.Parent = v5
    v5.Parent = v3

    for i10, i11 in {"AnimationController", "InitialPoses"} do
        v11 = v2:FindFirstChild(i11)

        if v11 then
            v11:Destroy()
        end
    end

    v5 = Instance.new("Humanoid")
    v5.RigType = Enum.HumanoidRigType.R15
    v5.HipHeight = v7
    v5.RequiresNeck = false
    Instance.new("Animator").Parent = v5
    v5.Parent = v2
    v2.PrimaryPart = v3

    v2:SetAttribute("CharacterIK", true)

    if not v10.Auto and v10.Name then
        v2:SetAttribute("CharacterRig", v10.Name)
    end

    return v2, v7
end

return u0