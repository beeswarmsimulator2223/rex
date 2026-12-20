-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Common.RagdollRigging
-- Decompile time: 20.92 ms

local RunService = game:GetService("RunService")
local EngineFeature = game:GetEngineFeature("AvatarJointUpgradeFeature")
local v1 = {}
local v2 = {
    UpperAngle = 10,
    TwistLowerAngle = -10,
    TwistUpperAngle = 10,
    StrengthTorque = 400,
    ReferenceMass = 0.43671694397926,
}
local v3 = {
    UpperAngle = 20,
    TwistLowerAngle = 5,
    TwistUpperAngle = 120,
    StrengthTorque = 1200,
    ReferenceMass = 0.70196455717087,
}
local v4 = {
    UpperAngle = 30,
    TwistLowerAngle = -10,
    TwistUpperAngle = 10,
    StrengthTorque = 400,
    ReferenceMass = 0.69132566452026,
}
local v5 = {
    UpperAngle = 5,
    TwistLowerAngle = -120,
    TwistUpperAngle = -5,
    StrengthTorque = 2000,
    ReferenceMass = 0.65389388799667,
}
local v6 = {
    UpperAngle = 110,
    TwistLowerAngle = -85,
    TwistUpperAngle = 85,
    FrictionTorque = 600,
    StrengthTorque = 4000,
    ReferenceMass = 0.90918225049973,
}
local v7 = {
    UpperAngle = 40,
    TwistLowerAngle = -5,
    TwistUpperAngle = 80,
    FrictionTorque = 600,
    StrengthTorque = 4000,
    ReferenceMass = 1.9175016880035,
}
local v8 = {UpperAngle = 110, TwistLowerAngle = -85, TwistUpperAngle = 85}
local v9 = {UpperAngle = 40, TwistLowerAngle = -5, TwistUpperAngle = 80}
local v10 = Vector3.new()
local u24 = {}
local v11 = {
    "UpperTorso",
    "RightShoulderRagdollAttachment",
    CFrame.fromMatrix(v10, Vector3.new(1, 0, 0), (Vector3.new(0, 1, 0))),
    "RightShoulderRigAttachment",
}
local v12 = {
    "RightUpperArm",
    "RightShoulderRagdollAttachment",
    CFrame.fromMatrix(v10, Vector3.new(0, -1, 0), (Vector3.new(1, 0, 0))),
    "RightShoulderRigAttachment",
}
local v13 = {
    "UpperTorso",
    "LeftShoulderRagdollAttachment",
    CFrame.fromMatrix(v10, Vector3.new(-1, 0, 0), (Vector3.new(0, 1, 0))),
    "LeftShoulderRigAttachment",
}
local v14 = {
    "LeftUpperArm",
    "LeftShoulderRagdollAttachment",
    CFrame.fromMatrix(v10, Vector3.new(0, -1, 0), (Vector3.new(-1, 0, 0))),
    "LeftShoulderRigAttachment",
}
u24[1] = v11
u24[2] = v12
u24[3] = v13
u24[4] = v14
local u61 = {
    {
        "UpperTorso",
        "Head",
        "NeckRigAttachment",
        {
            UpperAngle = 45,
            TwistLowerAngle = -40,
            TwistUpperAngle = 40,
            FrictionTorque = 400,
            StrengthTorque = 400,
            ReferenceMass = 1.0249234437943,
        },
    },
    {
        "LowerTorso",
        "UpperTorso",
        "WaistRigAttachment",
        {
            UpperAngle = 20,
            TwistLowerAngle = -40,
            TwistUpperAngle = 20,
            FrictionTorque = 750,
            StrengthTorque = 5000,
            ReferenceMass = 2.861558675766,
        },
    },
    {"UpperTorso", "LeftUpperArm", "LeftShoulderRagdollAttachment", v6},
    {"LeftUpperArm", "LeftLowerArm", "LeftElbowRigAttachment", v3},
    {"LeftLowerArm", "LeftHand", "LeftWristRigAttachment", v4},
    {"UpperTorso", "RightUpperArm", "RightShoulderRagdollAttachment", v6},
    {"RightUpperArm", "RightLowerArm", "RightElbowRigAttachment", v3},
    {"RightLowerArm", "RightHand", "RightWristRigAttachment", v4},
    {"LowerTorso", "LeftUpperLeg", "LeftHipRigAttachment", v7},
    {"LeftUpperLeg", "LeftLowerLeg", "LeftKneeRigAttachment", v5},
    {"LeftLowerLeg", "LeftFoot", "LeftAnkleRigAttachment", v2},
    {"LowerTorso", "RightUpperLeg", "RightHipRigAttachment", v7},
    {"RightUpperLeg", "RightLowerLeg", "RightKneeRigAttachment", v5},
    {"RightLowerLeg", "RightFoot", "RightAnkleRigAttachment", v2},
}
local u132 = {
    {"LowerTorso", "LeftUpperArm"},
    {"LeftUpperArm", "LeftHand"},
    {"LowerTorso", "RightUpperArm"},
    {"RightUpperArm", "RightHand"},
    {"LeftUpperLeg", "RightUpperLeg"},
    {"UpperTorso", "RightUpperLeg"},
    {"RightUpperLeg", "RightFoot"},
    {"UpperTorso", "LeftUpperLeg"},
    {"LeftUpperLeg", "LeftFoot"},
    {"UpperTorso", "LeftLowerLeg"},
    {"UpperTorso", "RightLowerLeg"},
    {"LowerTorso", "LeftLowerLeg"},
    {"LowerTorso", "RightLowerLeg"},
    {"UpperTorso", "LeftLowerArm"},
    {"UpperTorso", "RightLowerArm"},
    {"Head", "LeftUpperArm"},
    {"Head", "RightUpperArm"},
}
local u184 = {
    {"Waist", "UpperTorso"},
    {"Neck", "Head"},
    {"LeftShoulder", "LeftUpperArm"},
    {"LeftElbow", "LeftLowerArm"},
    {"LeftWrist", "LeftHand"},
    {"RightShoulder", "RightUpperArm"},
    {"RightElbow", "RightLowerArm"},
    {"RightWrist", "RightHand"},
    {"LeftHip", "LeftUpperLeg"},
    {"LeftKnee", "LeftLowerLeg"},
    {"LeftAnkle", "LeftFoot"},
    {"RightHip", "RightUpperLeg"},
    {"RightKnee", "RightLowerLeg"},
    {"RightAnkle", "RightFoot"},
}
local u227 = {}
local v15 = {"Head", "NeckAttachment", CFrame.new(0, -0.5, 0)}
local v16 = {
    "Torso",
    "RightShoulderRagdollAttachment",
    CFrame.fromMatrix(Vector3.new(1, 0.5, 0), Vector3.new(1, 0, 0), (Vector3.new(0, 1, 0))),
}
local v17 = {
    "Right Arm",
    "RightShoulderRagdollAttachment",
    CFrame.fromMatrix(Vector3.new(-0.5, 0.5, 0), Vector3.new(0, -1, 0), (Vector3.new(1, 0, 0))),
}
local v18 = {
    "Torso",
    "LeftShoulderRagdollAttachment",
    CFrame.fromMatrix(Vector3.new(-1, 0.5, 0), Vector3.new(-1, 0, 0), (Vector3.new(0, 1, 0))),
}
local v19 = {
    "Left Arm",
    "LeftShoulderRagdollAttachment",
    CFrame.fromMatrix(Vector3.new(0.5, 0.5, 0), Vector3.new(0, -1, 0), (Vector3.new(-1, 0, 0))),
}
local v20 = {"Torso", "RightHipAttachment", CFrame.new(0.5, -1, 0)}
local v21 = {"Right Leg", "RightHipAttachment", CFrame.new(0, 1, 0)}
local v22 = {"Torso", "LeftHipAttachment", CFrame.new(-0.5, -1, 0)}
local v23 = {"Left Leg", "LeftHipAttachment", CFrame.new(0, 1, 0)}
u227[1] = v15
u227[2] = v16
u227[3] = v17
u227[4] = v18
u227[5] = v19
u227[6] = v20
u227[7] = v21
u227[8] = v22
u227[9] = v23
local u300 = {
    {"Torso", "Head", "NeckAttachment", {UpperAngle = 30, TwistLowerAngle = -40, TwistUpperAngle = 40}},
    {"Torso", "Left Leg", "LeftHipAttachment", v9},
    {"Torso", "Right Leg", "RightHipAttachment", v9},
    {"Torso", "Left Arm", "LeftShoulderRagdollAttachment", v8},
    {"Torso", "Right Arm", "RightShoulderRagdollAttachment", v8},
}
local u326 = {{"Left Leg", "Right Leg"}, {"Head", "Right Arm"}, {"Head", "Left Arm"}}
local u336 = {
    {"Neck", "Torso"},
    {"Left Shoulder", "Torso"},
    {"Right Shoulder", "Torso"},
    {"Left Hip", "Torso"},
    {"Right Hip", "Torso"},
}

local function indexParts(a1) -- Line: 238
    local name
    local v1 = {}

    for i, v in ipairs(a1:GetChildren()) do
        if v:IsA("BasePart") then
            name = v.name

            if not v1[name] then
                v1[name] = v
            end
        end
    end

    return v1
end

local function createRigJoints(a1, a2, a3) -- Line: 252
    local AnimationConstraint_2, Motor6D, RagdollBallSocket, ReferenceMass, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10

    if a3 then
        local AnimationConstraint = Instance.new("AnimationConstraint")
        AnimationConstraint.Name = "Root"
        AnimationConstraint.Attachment0 = a1.HumanoidRootPart.RootRigAttachment
        AnimationConstraint.Attachment1 = a1.LowerTorso.RootRigAttachment
        AnimationConstraint.IsKinematic = true

        a1.LowerTorso.Root:Destroy()

        AnimationConstraint.Parent = a1.LowerTorso
    end

    local v11, v12 = a1, a3

    for i, v in ipairs(a2) do
        v9, v10, v1, v2 = unpack(v)
        v3 = v11[v9]
        v4 = v11[v10]

        if v3 and v4 then
            v5 = v3:FindFirstChild(v1)
            v6 = v4:FindFirstChild(v1)

            if v5 and v6 and v5:IsA("Attachment") and v6:IsA("Attachment") then
                RagdollBallSocket = v4:FindFirstChild("RagdollBallSocket")

                if not RagdollBallSocket then
                    RagdollBallSocket = Instance.new("BallSocketConstraint")
                    RagdollBallSocket.Name = "RagdollBallSocket"
                end

                RagdollBallSocket.Attachment0 = v5
                RagdollBallSocket.Attachment1 = v6
                RagdollBallSocket.LimitsEnabled = true
                RagdollBallSocket.UpperAngle = v2.UpperAngle
                RagdollBallSocket.TwistLimitsEnabled = true
                RagdollBallSocket.TwistLowerAngle = v2.TwistLowerAngle
                RagdollBallSocket.TwistUpperAngle = v2.TwistUpperAngle
                v7 = workspace.Gravity / 196.2

                if v12 then
                    v7 = math.max(v7, 0.2)
                end

                ReferenceMass = v2.ReferenceMass
                v8 = ReferenceMass and v4:GetMass() / ReferenceMass or 1
                RagdollBallSocket.MaxFrictionTorque = (v2.FrictionTorque or 500) * v8 * v7

                if v12 then
                    RagdollBallSocket.MaxFrictionTorque = RagdollBallSocket.MaxFrictionTorque / 100
                end

                RagdollBallSocket.Parent = v4

                if v12 then
                    Motor6D = v4:FindFirstChildWhichIsA("Motor6D")
                    assert(Motor6D)

                    AnimationConstraint_2 = Instance.new("AnimationConstraint")
                    AnimationConstraint_2.Name = Motor6D.Name
                    AnimationConstraint_2.Attachment0 = Motor6D.Part0:FindFirstChild(Motor6D.Name .. "RigAttachment")
                    AnimationConstraint_2.Attachment1 = Motor6D.Part1:FindFirstChild(Motor6D.Name .. "RigAttachment")
                    AnimationConstraint_2.IsKinematic = true
                    AnimationConstraint_2.MaxTorque = (v2.StrengthTorque or 500) * v8 * v7
                    AnimationConstraint_2.MaxForce = 0
                    AnimationConstraint_2.Parent = Motor6D.parent

                    Motor6D:Destroy()
                end
            end
        end
    end
end

local function createAdditionalAttachments(a1, a2) -- Line: 320
    local v1, v2, v3, v4, v5, v6, v7

    for i, v in ipairs(a2) do
        v5, v6, v7, v1 = unpack(v)
        v2 = a1[v5]

        if v2 then
            v3 = v2:FindFirstChild(v6)

            if not v3 or v3:IsA("Attachment") then
                if v1 then
                    v4 = v2:FindFirstChild(v1)

                    if v4 and v4:IsA("Attachment") then
                        v7 = v4.CFrame * v7
                    end
                end

                if v3 then
                    v3.CFrame = v7
                else
                    v3 = Instance.new("Attachment")
                    v3.Name = v6
                    v3.CFrame = v7
                    v3.Parent = v2
                end
            end
        end
    end
end

local function createNoCollides(a1, a2) -- Line: 348
    local Part0, v1, v2, v3, v4, v5, v6
    local v7 = {}
    local v8 = a1

    for i, v in ipairs(a2) do
        v5, v6 = unpack(v)
        v1 = v8[v5]
        v2 = v8[v6]

        if v1 and v2 then
            v3 = v7[v2]

            if not v3 then
                v7[v2] = {}
            end

            v3[v1] = true
        end
    end

    local v9 = {}

    for k, i2 in pairs(v7) do
        v6 = {}

        for i3, j in ipairs(k:GetChildren()) do
            if j:IsA("NoCollisionConstraint") and j.Name == "RagdollNoCollision" then
                Part0 = j.Part0

                if j.Part1 ~= k or not i2[Part0] then
                    table.insert(v6, j)
                else
                    i2[Part0] = nil
                end
            end
        end

        v9[k] = v6
    end

    for k2, k3 in pairs(v7) do
        v6 = v9[k2]

        for k4, n in pairs(k3) do
            v4 = table.remove(v6) or Instance.new("NoCollisionConstraint")
            v4.Name = "RagdollNoCollision"
            v4.Part0 = k4
            v4.Part1 = k2
            v4.Parent = k2
        end
    end
end

local function isAttachmetInPart(a1, a2) -- Line: 407
    local v1

    if not a1 then
        v1 = false
    else
        v1 = true

        if a1.Parent ~= a2 then
            v1 = false
        end
    end

    return v1
end

local function checkValidAttachment(a1, a2, a3, a4) -- Line: 411
    local v1

    if not a3 then
        v1 = false
    else
        v1 = true

        if a3.Parent ~= a1 then
            v1 = false
        end
    end

    if v1 then
        if not a4 then
            v1 = false
        else
            v1 = true

            if a4.Parent ~= a2 then
                v1 = false
            end
        end

        if v1 then
            return true
        end
    end

    if not a3 then
        v1 = false
    else
        v1 = true

        if a3.Parent ~= a2 then
            v1 = false
        end
    end

    if v1 then
        if not a4 then
            v1 = false
        else
            v1 = true

            if a4.Parent ~= a1 then
                v1 = false
            end
        end

        if v1 then
            return true
        end
    end

    return false
end

local function hasValidConstraint(a1, a2) -- Line: 423
    local Attachment0, Attachment1, v1, v2
    local v3, v4 = a1, a2

    for i, v in ipairs(a2:GetChildren()) do
        if v:IsA("BallSocketConstraint") then
            Attachment0 = v.Attachment0
            Attachment1 = v.Attachment1

            if not Attachment0 then
                v1 = false
            else
                v1 = true

                if Attachment0.Parent ~= v3 then
                    v1 = false
                end
            end

            if not v1 then
                if not Attachment0 then
                    v1 = false
                else
                    v1 = true

                    if Attachment0.Parent ~= v4 then
                        v1 = false
                    end
                end

                if not v1 then
                    v2 = false
                else
                    if not Attachment1 then
                        v1 = false
                    else
                        v1 = true

                        if Attachment1.Parent ~= v3 then
                            v1 = false
                        end
                    end

                    v2 = not not v1
                end
            else
                if not Attachment1 then
                    v1 = false
                else
                    v1 = true

                    if Attachment1.Parent ~= v4 then
                        v1 = false
                    end
                end

                if not v1 then
                    if not Attachment0 then
                        v1 = false
                    else
                        v1 = true

                        if Attachment0.Parent ~= v4 then
                            v1 = false
                        end
                    end

                    if not v1 then
                        v2 = false
                    else
                        if not Attachment1 then
                            v1 = false
                        else
                            v1 = true

                            if Attachment1.Parent ~= v3 then
                                v1 = false
                            end
                        end

                        v2 = not not v1
                    end
                else
                    v2 = true
                end
            end

            if v2 then
                return true
            end
        end
    end

    return false
end

local function hasRagdollJoint(a1)
    -- Line: 438
    -- upvalues: EngineFeature (val), hasValidConstraint (val)
    -- types: a1: userdata
    if EngineFeature and not a1:IsA("Motor6D") and not a1:IsA("AnimationConstraint") then
        return false
    end

    local Part0 = nil
    local Part1 = nil

    if a1:IsA("Motor6D") then
        Part0 = a1.Part0
        Part1 = a1.Part1
    elseif EngineFeature and a1:IsA("AnimationConstraint") then
        local Attachment0 = a1.Attachment0
        local Attachment1 = a1.Attachment1
        Part0 = Attachment0 and Attachment0.Parent
        Part1 = Attachment1 and Attachment1.Parent
    end

    if Part0 and Part1 then
        if hasValidConstraint(Part0, Part1) or hasValidConstraint(Part1, Part0) then
            return true
        end

        return false
    end

    return false
end

local function disableMotorSet(a1, a2) -- Line: 470; upvalues: EngineFeature (val), hasRagdollJoint (val)
    local v1, v2
    local v3 = {}

    for i, v in ipairs(a2) do
        v1 = a1:FindFirstChild(v[2])

        if v1 then
            v2 = v1:FindFirstChild(v[1])

            if v2 then
                if EngineFeature then
                    if hasRagdollJoint(v2) then
                        table.insert(v3, v2)

                        v2.Enabled = false
                    end
                elseif v2:IsA("Motor6D") and hasRagdollJoint(v2) then
                    table.insert(v3, v2)

                    v2.Enabled = false
                end
            end
        end
    end

    return v3
end

function v1.createRagdollJoints(a1, a2, a3)
    -- Line: 486
    -- upvalues: indexParts (val), createAdditionalAttachments (val), u227 (val), createRigJoints (val), u300 (val)
    -- upvalues: createNoCollides (val), u326 (val), u24 (val), u61 (val), u132 (val)
    local v1 = indexParts(a1)

    if a2 == Enum.HumanoidRigType.R6 then
        createAdditionalAttachments(v1, u227)
        createRigJoints(v1, u300, false)
        createNoCollides(v1, u326)

        return
    end

    if a2 ~= Enum.HumanoidRigType.R15 then
        error("unknown rig type", 2)
        return
    end

    createAdditionalAttachments(v1, u24)
    createRigJoints(v1, u61, a3)
    createNoCollides(v1, u132)
end

function v1.disableMotors(a1, a2) -- Line: 501; upvalues: disableMotorSet (val), u336 (val), u184 (val)
    local v1 = nil

    if a2 == Enum.HumanoidRigType.R6 then
        v1 = disableMotorSet(a1, u336)
    elseif a2 ~= Enum.HumanoidRigType.R15 then
        error("unknown rig type", 2)
    else
        v1 = disableMotorSet(a1, u184)
    end

    local PrimaryPart = a1.PrimaryPart or a1:FindFirstChild("HumanoidRootPart")

    if PrimaryPart and PrimaryPart:IsA("BasePart") then
        PrimaryPart.CanCollide = false
    end

    local Head = a1:FindFirstChild("Head")

    if Head and Head:IsA("BasePart") then
        Head.CanCollide = true
    end

    return v1
end

function v1.disableParticleEmittersAndFadeOut(a1, a2) -- Line: 530; upvalues: RunService (val)
    local v1

    if RunService:IsServer() then
        error("disableParticleEmittersAndFadeOut should not be called on the server.", 2)
    end

    local v2 = {}
    local v3 = a2

    for k, v in pairs((a1:GetDescendants())) do
        if v:IsA("BasePart") or v:IsA("Decal") then
            v2[v] = v.Transparency
        elseif v:IsA("ParticleEmitter") then
            v.Enabled = false
        end
    end

    local v4 = 0

    while v4 < v3 do
        v4 = v4 + RunService.Heartbeat:Wait()
        v1 = math.min(v4 / v3, 1)

        for k2, i in pairs(v2) do
            k2.Transparency = (1 - v1) * i + v1
        end
    end
end

function v1.easeNongraphicJointFriction(a1, a2) -- Line: 558; upvalues: RunService (val)
    local MaxFrictionTorque, Name, v1, v2, v3, v4, v5, v6
    local v7 = {}
    local v8 = a2

    for k, v in pairs((a1:GetDescendants())) do
        if v:IsA("BallSocketConstraint") and v.Name == "RagdollBallSocket" then
            v.MaxFrictionTorque = v.MaxFrictionTorque * 100
            MaxFrictionTorque = v.MaxFrictionTorque
            Name = v.Parent.Name
            v1 = if Name == "UpperTorso" then 0.5 else if Name ~= "Head" then 0.05 else 0.5
            v2 = {v, MaxFrictionTorque, MaxFrictionTorque * v1}
            v7[v] = v2
        end
    end

    local v9 = 0

    while v9 < v8 do
        _, v5 = RunService.Stepped:Wait()
        v9 = v9 + v5
        v6 = math.min(v9 / v8, 1)

        for k2, i in pairs(v7) do
            v2, v3, v4 = unpack(i)
            v2.MaxFrictionTorque = (1 - v6) * v3 + v6 * v4
        end
    end
end

function v1.easeJointFriction_OLD(a1, a2) -- Line: 587; upvalues: RunService (val)
    local MaxFrictionTorque, Name, v1, v2, v3, v4, v5, v6
    local v7 = {}
    local v8 = a2

    for k, v in pairs((a1:GetDescendants())) do
        if v:IsA("BallSocketConstraint") and v.Name == "RagdollBallSocket" then
            MaxFrictionTorque = v.MaxFrictionTorque
            Name = v.Parent.Name
            v1 = if Name == "UpperTorso" then 0.5 else if Name ~= "Head" then 0.05 else 0.5
            v2 = {v, MaxFrictionTorque, MaxFrictionTorque * v1}
            v7[v] = v2
        end
    end

    local v9 = 0

    while v9 < v8 do
        _, v5 = RunService.Stepped:Wait()
        v9 = v9 + v5
        v6 = math.min(v9 / v8, 1)

        for k2, i in pairs(v7) do
            v2, v3, v4 = unpack(i)
            v2.MaxFrictionTorque = (1 - v6) * v3 + v6 * v4
        end
    end
end

return v1