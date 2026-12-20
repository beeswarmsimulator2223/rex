-- Script path: game:GetService("ReplicatedStorage").CharacterIK.Setup
-- Decompile time: 40.88 ms

local v1 = {}
local ChangeHistoryService = game:GetService("ChangeHistoryService")
local ServerStorage = game:GetService("ServerStorage")
local Rig = require(script.Parent.Rig)
local Auto = require(script.Parent.Auto)

local function record(a1, a2) -- Line: 33; upvalues: ChangeHistoryService (val)
    local v1 = ChangeHistoryService:TryBeginRecording(a1)
    local success, err = pcall(a2)

    if v1 then
        ChangeHistoryService:FinishRecording(v1, success and Enum.FinishRecordingOperation.Commit or Enum.FinishRecordingOperation.Cancel)
    end

    if not success then
        error(err, 0)
    end

    return err
end

local function stamp(a1) -- Line: 45
    return a1 .. "_" .. os.date("!%Y%m%d_%H%M%S")
end

local function folder() -- Line: 49; upvalues: ServerStorage (val)
    local IKCharacters = ServerStorage:FindFirstChild("IKCharacters")

    if not IKCharacters then
        IKCharacters = Instance.new("Folder")
        IKCharacters.Name = "IKCharacters"
        IKCharacters.Parent = ServerStorage
    end

    return IKCharacters
end

local function keep(a1, a2) -- Line: 59; upvalues: ServerStorage (val)
    local IKCharacters = ServerStorage:FindFirstChild("IKCharacters")

    if not IKCharacters then
        IKCharacters = Instance.new("Folder")
        IKCharacters.Name = "IKCharacters"
        IKCharacters.Parent = ServerStorage
    end

    local v1 = IKCharacters:FindFirstChild(a2)

    if v1 then
        v1.Name = a2 .. "_" .. os.date("!%Y%m%d_%H%M%S")
        v1.Parent = ServerStorage
    end

    a1.Name = a2
    a1.Parent = IKCharacters

    return v1
end

function v1.add(a1, a2)
    -- Line: 71
    -- upvalues: record (val), Rig (val), Auto (val), ServerStorage (val)
    -- types: a1: userdata, a2: string?
    return (record(
        "CharacterIK: add character",
        function() -- Line: 72; upvalues: a2 (ref), a1 (val), Rig (upval), Auto (upval), ServerStorage (upval)
            a2 = a2 or a1.Name
            local v1 = Rig.get(a1)
            local v2, v3 = Auto.build(a1, v1)
            local v4 = a2
            local IKCharacters = ServerStorage:FindFirstChild("IKCharacters")

            if not IKCharacters then
                IKCharacters = Instance.new("Folder")
                IKCharacters.Name = "IKCharacters"
                IKCharacters.Parent = ServerStorage
            end

            local v5 = IKCharacters:FindFirstChild(v4)

            if v5 then
                v5.Name = v4 .. "_" .. os.date("!%Y%m%d_%H%M%S")
                v5.Parent = ServerStorage
            end

            v2.Name = v4
            v2.Parent = IKCharacters
            local _print = print
            local format = string.format
            local Name_2 = v1.Name
            local v6 = if not v1.Auto then "" else ", worked out from its bones"
            local v7 = v5 and " - the old one is ServerStorage." .. v5.Name or ""

            _print(format("[CharacterIK] ServerStorage.IKCharacters.%s added (profile %s%s, hip height %.2f)%s", a2, Name_2, v6, v3, v7))

            return v2
        end
    ))
end

function v1.character(a1)
    -- Line: 83
    -- upvalues: record (val), Rig (val), Auto (val), ServerStorage (val)
    -- types: a1: userdata
    return (record(
        "CharacterIK: set up StarterCharacter",
        function() -- Line: 84; upvalues: Rig (upval), a1 (val), Auto (upval), ServerStorage (upval)
            local v1 = Rig.get(a1)
            local v2, v3 = Auto.build(a1, v1)
            v2.Name = "StarterCharacter"
            local StarterPlayer = game:GetService("StarterPlayer")
            local StarterCharacter = StarterPlayer:FindFirstChild("StarterCharacter")

            if StarterCharacter then
                StarterCharacter.Name = "StarterCharacter" .. "_" .. os.date("!%Y%m%d_%H%M%S")
                StarterCharacter.Parent = ServerStorage
            end

            v2.Parent = StarterPlayer
            print(string.format("[CharacterIK] StarterCharacter set up from %s (profile %s, hip height %.2f)%s", a1:GetFullName(), v1.Name, v3, StarterCharacter and " - the old one is ServerStorage." .. StarterCharacter.Name or ""))

            return v2
        end
    ))
end

function v1.store(a1, a2) -- Line: 101; upvalues: record (val), ServerStorage (val); types: a1: userdata, a2: string
    return (record(
        "CharacterIK: store character",
        function() -- Line: 102; upvalues: a1 (val), a2 (val), ServerStorage (upval)
            assert(a1 and a1:FindFirstChildOfClass("Humanoid"), "that isn't a set-up character")

            local v1 = false

            if type(a2) == "string" then
                v1 = a2 ~= ""
            end

            assert(v1, "give it a name")

            v1 = a1:Clone()
            local v2 = a2
            local IKCharacters = ServerStorage:FindFirstChild("IKCharacters")

            if not IKCharacters then
                IKCharacters = Instance.new("Folder")
                IKCharacters.Name = "IKCharacters"
                IKCharacters.Parent = ServerStorage
            end

            local v3 = IKCharacters:FindFirstChild(v2)

            if v3 then
                v3.Name = v2 .. "_" .. os.date("!%Y%m%d_%H%M%S")
                v3.Parent = ServerStorage
            end

            v1.Name = v2
            v1.Parent = IKCharacters

            print("[CharacterIK] ServerStorage.IKCharacters." .. a2 .. " stored" .. (v3 and " (the old one: ServerStorage." .. v3.Name .. ")" or ""))
        end
    ))
end

function v1.refresh(a1, a2)
    -- Line: 110
    -- upvalues: record (val), Auto (val), ServerStorage (val)
    -- types: a1: userdata, a2: userdata?
    return (record(
        "CharacterIK: refresh character",
        function() -- Line: 111; upvalues: a2 (ref), Auto (upval), a1 (val), ServerStorage (upval)
            local v1
            a2 = a2 or (game:GetService("StarterPlayer")):FindFirstChild("StarterCharacter")

            assert(a2, "no StarterCharacter to refresh")

            local HumanoidRootPart = a2:FindFirstChild("HumanoidRootPart")
            local v2 = Auto.rootPart(a1)

            assert(HumanoidRootPart and v2, "need the character's HumanoidRootPart and the import's root part")

            local v3 = a2:Clone()
            v3.Name = a2.Name .. "_" .. os.date("!%Y%m%d_%H%M%S")
            v3.Parent = ServerStorage
            local v4 = Auto.topBone(v2)
            local v5 = Auto.topBone(HumanoidRootPart)

            assert(v4 and v5 and v4.Name == v5.Name, "the import's skeleton doesn't start with the same bone as the character's")

            local v6 = HumanoidRootPart.CFrame * v5.CFrame
                * (v2.CFrame * v4.CFrame):Inverse()

            for i, j in HumanoidRootPart:GetChildren() do
                if j:IsA("Bone") then
                    j:Destroy()
                end
            end

            for k, n in v2:GetChildren() do
                if n:IsA("Bone") then
                    v5 = n:Clone()
                    v5.CFrame = HumanoidRootPart.CFrame:ToObjectSpace(v6 * v2.CFrame * n.CFrame)
                    v5.Parent = HumanoidRootPart
                end
            end

            v4 = {}

            for m, i5 in a1:GetChildren() do
                if i5:IsA("MeshPart") then
                    v2 = a2:FindFirstChild(i5.Name)
                    v1 = i5:Clone()

                    for i6, i7 in v1:GetChildren() do
                        if i7:IsA("JointInstance") then
                            i7:Destroy()
                        end
                    end

                    v1.CFrame = v6 * i5.CFrame
                    v1.Anchored = false
                    v1.CanCollide = false
                    v1.CanTouch = false
                    v1.CanQuery = false
                    v1.Massless = true

                    if v2 and v2:IsA("BasePart") then
                        v1.CastShadow = v2.CastShadow
                        v2:Destroy()
                    end

                    v2 = Instance.new("Weld")
                    v2.Name = v1.Name .. "Weld"
                    v2.Part0 = HumanoidRootPart
                    v2.Part1 = v1
                    v2.C0 = HumanoidRootPart.CFrame:ToObjectSpace(v1.CFrame)
                    v2.Parent = v1
                    v1.Parent = a2

                    table.insert(v4, v1.Name)
                end
            end

            print("[CharacterIK] " .. (a2:GetFullName()) .. " refreshed from " .. (a1:GetFullName()) .. ": " .. (table.concat(v4, ", ")) .. " - the old one is ServerStorage." .. v3.Name)

            return a2
        end
    ))
end

local function luau(a1, a2, a3) -- Line: 168
    local foot, fore, format_10, format_8, format_9, hand, shin, shoulder, thigh, toe_2, upper, v1, v2, v3

    local function q(a1) -- Line: 169
        return a1 and string.format("%q", a1) or "nil"
    end

    local function v(a1) -- Line: 172
        return string.format("V3(%.4f, %.4f, %.4f)", a1.X, a1.Y, a1.Z)
    end

    local v4 = {}
    local v5 = "-- Rig profile "
        .. a2 .. ": worked out by CharacterIK from " .. a3 .. " - tune it by hand here."
    local v6 = "\tName = " .. (a2 and string.format("%q", a2) or "nil") .. ","
    local Root = a1.Root
    local v7 = "\tRoot = " .. (Root and string.format("%q", Root) or "nil") .. ","
    v4[1] = v5
    v4[2] = "-- (Every field is explained in Rigs/Goat; anything left out comes from Rig.DEFAULTS.)"
    v4[3] = "local V3 = Vector3.new"
    v4[4] = ""
    v4[5] = "return {"
    v4[6] = v6
    v4[7] = v7
    v4[8] = "\tBody = {"
    v5 = {"pelvis", "spine1", "spine2", "chest", "upperChest", "neck", "head"}
    local v8 = nil
    local v9 = nil

    for i, j in v5, v8, v9 do
        if a1.Body[j] then
            format_10 = string.format
            v1 = a1.Body[j]

            table.insert(v4, (format_10("\t\t%s = %s,", j, v1 and string.format("%q", v1) or "nil")))
        end
    end

    table.insert(v4, "\t},")
    table.insert(v4, "\tLegs = {")

    v5 = {"L", "R"}
    v8 = nil
    v9 = nil

    for k, n in v5, v8, v9 do
        v6 = a1.Legs[n]
        format_9 = string.format
        thigh = v6.thigh
        v1 = thigh and string.format("%q", thigh) or "nil"
        shin = v6.shin
        v2 = shin and string.format("%q", shin) or "nil"
        foot = v6.foot
        v3 = foot and string.format("%q", foot) or "nil"
        toe_2 = v6.toe

        table.insert(v4, (format_9("\t\t%s = { thigh = %s, shin = %s, foot = %s, toe = %s },", n, v1, v2, v3, toe_2 and string.format("%q", toe_2) or "nil")))
    end

    table.insert(v4, "\t},")
    table.insert(v4, "\tArms = {")

    v5 = {"L", "R"}
    v8 = nil
    v9 = nil

    for m, i5 in v5, v8, v9 do
        v6 = a1.Arms[i5]
        format_8 = string.format
        shoulder = v6.shoulder
        v1 = shoulder and string.format("%q", shoulder) or "nil"
        upper = v6.upper
        v2 = upper and string.format("%q", upper) or "nil"
        fore = v6.fore
        v3 = fore and string.format("%q", fore) or "nil"
        hand = v6.hand

        table.insert(v4, (format_8("\t\t%s = { shoulder = %s, upper = %s, fore = %s, hand = %s },", i5, v1, v2, v3, hand and string.format("%q", hand) or "nil")))
    end

    table.insert(v4, "\t},")
    table.insert(v4, "\tSoleNormal = { L = V3(0, 1, 0), R = V3(0, 1, 0) }, -- (soles modelled tilted? their up normals here)")
    table.insert(v4, (string.format("\tArmDown = %d, -- (deg past the rest pose to bring the arms down to the sides)", a1.ArmDown)))
    table.insert(v4, (string.format("\tAnkleHeight = %.3f, -- (ankle above the lowest point of the meshes)", a1.AnkleHeight)))
    table.insert(v4, (string.format("\tFoot = { heel = %.3f, toe = %.3f, width = %.3f }, -- (estimated from the toe bone)", a1.Foot.heel, a1.Foot.toe, a1.Foot.width)))
    table.insert(v4, (string.format("\tHeadLever = %.2f,", a1.HeadLever)))
    table.insert(v4, (string.format("\tHeadTop = %.2f,", a1.HeadTop)))

    local Shoulder = a1.Shoulder
    table.insert(v4, "\tShoulder = " .. (string.format("V3(%.4f, %.4f, %.4f)", Shoulder.X, Shoulder.Y, Shoulder.Z)) .. ",")

    if a1.Eyes then
        local format_7 = string.format
        local L = a1.Eyes.L
        local R = a1.Eyes.R

        table.insert(v4, (format_7("\tEyes = { L = %s, R = %s, Out = 0.03, In = 0.01, UpDown = 0.015 }, -- (slide box: from the rig's eye limits)", L and string.format("%q", L) or "nil", R and string.format("%q", R) or "nil")))
    end

    table.insert(v4, "}")

    return (table.concat(v4, "\n")) .. "\n"
end

function v1.profile(a1, a2)
    -- Line: 217
    -- upvalues: Auto (val), luau (val), record (val)
    -- types: a1: userdata, a2: string
    local v1 = false

    if type(a2) == "string" then
        v1 = a2 ~= ""
    end

    assert(v1, "give the profile a name")

    local v2, u19 = Auto.draft(a1, a2)
    local u26 = luau(v2, a2, a1:GetFullName())

    return (record(
        "CharacterIK: write rig profile",
        function() -- Line: 221; upvalues: a2 (val), u26 (val), u19 (val)
            local Rigs = script.Parent:FindFirstChild("Rigs")
            local v1 = Rigs:FindFirstChild(a2)

            if v1 then
                v1.Name = a2 .. "_old"
            end

            v1 = Instance.new("ModuleScript")
            v1.Name = a2
            v1.Source = u26
            v1.Parent = Rigs

            print("[CharacterIK] wrote Rigs." .. a2 .. ":\n" .. u26)

            if #u19 > 0 then
                warn("[CharacterIK] check: " .. table.concat(u19, "; "))
            end

            return v1
        end
    ))
end

function v1.check(a1) -- Line: 239; upvalues: Rig (val), Auto (val); types: a1: userdata?
    local foot, fore, hand, shin, thigh, toe, upper
    local v1 = a1 or (game:GetService("StarterPlayer")):FindFirstChild("StarterCharacter")

    assert(v1, "nothing to check")

    local v2 = Rig.get(v1)
    local u192 = Auto.bones(v1)
    local u194 = {}

    local function want(a1) -- Line: 245; upvalues: u192 (val), u194 (val)
        if a1 and not u192[a1] then
            table.insert(u194, a1)
        end
    end

    local Root = v2.Root

    if Root and not u192[Root] then
        table.insert(u194, Root)
    end

    for i, j in v2.Body do
        if j and not u192[j] then
            table.insert(u194, j)
        end
    end

    local v3 = nil
    local v4 = nil

    for k, n in v2.Legs, v3, v4 do
        thigh = n.thigh

        if thigh and not u192[thigh] then
            table.insert(u194, thigh)
        end

        shin = n.shin

        if shin and not u192[shin] then
            table.insert(u194, shin)
        end

        foot = n.foot

        if foot and not u192[foot] then
            table.insert(u194, foot)
        end

        toe = n.toe

        if toe and not u192[toe] then
            table.insert(u194, toe)
        end
    end

    v3 = nil
    v4 = nil

    for m, i5 in v2.Arms, v3, v4 do
        upper = i5.upper

        if upper and not u192[upper] then
            table.insert(u194, upper)
        end

        fore = i5.fore

        if fore and not u192[fore] then
            table.insert(u194, fore)
        end

        hand = i5.hand

        if hand and not u192[hand] then
            table.insert(u194, hand)
        end
    end

    local v5 = Rig.facePoses(v1, v2)
    local format = string.format
    local v6 = if not v5 then "none" else "found"

    print(format("[CharacterIK] %s: profile %s%s; %s; face poses %s", v1:GetFullName(), v2.Name, if not v2.Auto then "" else " (worked out from its bones)", if #u194 ~= 0 then "missing " .. table.concat(u194, ", ") else "every bone found", v6))

    return #u194 == 0, u194
end

return v1