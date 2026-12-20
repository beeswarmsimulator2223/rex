-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.util.buildEmoteKeyframeSequenceFromCurveAnim
-- Decompile time: 7.68 ms

local buildPoseAtTime
local Parent_2 = script.Parent.Parent
local CurveAnimationHierarchyUtils = require(Parent_2.util.CurveAnimationHierarchyUtils)

local function hasFloatCurveKeys(a1) -- Line: 33; types: a1: userdata
    for i, j in a1:GetChildren() do
        if j:IsA("FloatCurve") and #j:GetKeys() > 0 then
            return true
        end
    end

    return false
end

local function rotationCurveHasKeys(a1) -- Line: 42; upvalues: hasFloatCurveKeys (val); types: a1: userdata
    if a1:IsA("EulerRotationCurve") then
        return (hasFloatCurveKeys(a1))
    end

    if a1:IsA("RotationCurve") then
        return 0 < (a1:GetNumberOfKeys())
    end

    return false
end

local function folderHasTracks(a1) -- Line: 51; upvalues: hasFloatCurveKeys (val); types: a1: userdata
    local v1
    local Position = a1:FindFirstChild("Position")
    local Rotation = a1:FindFirstChild("Rotation")

    if Position ~= nil and Position:IsA("Vector3Curve") then
        v1 = hasFloatCurveKeys(Position)

        if v1 then
            return v1
        end
    end

    v1 = false

    if Rotation ~= nil then
        if Rotation:IsA("EulerRotationCurve") then
            return (hasFloatCurveKeys(Rotation))
        end

        if Rotation:IsA("RotationCurve") then
            return 0 < (Rotation:GetNumberOfKeys())
        end

        v1 = false
    end

    return v1
end

local function subtreeHasTracks(a1) -- Line: 61; upvalues: folderHasTracks (val); types: a1: userdata
    if folderHasTracks(a1) then
        return true
    end

    for i, j in a1:GetDescendants() do
        if j:IsA("Folder") and folderHasTracks(j) then
            return true
        end
    end

    return false
end

local function getFolderRoot(a1) -- Line: 73; types: a1: userdata
    for i, j in a1:GetChildren() do
        if j:IsA("Folder") then
            return j
        end
    end

    return nil
end

local function getAnimLength(a1) -- Line: 82; types: a1: userdata
    local KeyAtIndex, NumberOfKeys
    local Time = 0

    for i, j in a1:GetDescendants() do
        if j:IsA("FloatCurve") then
            for k, n in j:GetKeys() do
                if Time < n.Time then
                    Time = n.Time
                end
            end
        elseif j:IsA("RotationCurve") then
            NumberOfKeys = j:GetNumberOfKeys()

            if NumberOfKeys > 0 then
                KeyAtIndex = j:GetKeyAtIndex(NumberOfKeys)

                if Time < KeyAtIndex.Time then
                    Time = KeyAtIndex.Time
                end
            end
        end
    end

    return Time
end

local function samplePosition(a1, a2) -- Line: 104; types: a1: userdata, a2: number
    local Position = a1:FindFirstChild("Position")

    if Position and Position:IsA("Vector3Curve") then
        local X = Position:FindFirstChild("X")
        local Y = Position:FindFirstChild("Y")
        local Z = Position:FindFirstChild("Z")

        return (Vector3.new(if not X then 0 else if not X:IsA("FloatCurve") then 0 else X:GetValueAtTime(a2), if not Y then 0 else if not Y:IsA("FloatCurve") then 0 else Y:GetValueAtTime(a2), if not Z then 0 else if not Z:IsA("FloatCurve") then 0 else Z:GetValueAtTime(a2)))
    end

    return (Vector3.new(0, 0, 0))
end

local function sampleRotation(a1, a2) -- Line: 119; types: a1: userdata, a2: number
    local Rotation = a1:FindFirstChild("Rotation")

    if not Rotation then
        return CFrame.new()
    end

    if Rotation:IsA("EulerRotationCurve") or Rotation:IsA("RotationCurve") then
        return Rotation:GetRotationAtTime(a2)
    end

    return CFrame.new()
end

function buildPoseAtTime(a1, a2, a3)
    -- Line: 134
    -- upvalues: samplePosition (val), sampleRotation (val), CurveAnimationHierarchyUtils (val), subtreeHasTracks (val)
    -- upvalues: buildPoseAtTime (val)
    -- types: a1: userdata, a2: number, a3: table
    local Name, Pose_2, v1
    local Pose = Instance.new("Pose")
    Pose.Name = a1.Name
    Pose.Weight = 1
    local v2 = samplePosition(a1, a2)
    Pose.CFrame = sampleRotation(a1, a2) + v2
    local v3 = {}
    local v4, v5, v6 = a1, a3, a2

    for i, j in a1:GetChildren() do
        if j:IsA("Folder") and not v5[j.Name] then
            v1 = CurveAnimationHierarchyUtils.isBodyPartFolderNameValid(j.Name)
                or j.Name == CurveAnimationHierarchyUtils.humanoidRootPartName

            if v1 or subtreeHasTracks(j) then
                v5[j.Name] = true
                buildPoseAtTime(j, v6, v5).Parent = Pose
                v3[j.Name] = true
            end
        end
    end

    for k, n in CurveAnimationHierarchyUtils.calculateAcceptableChildBodyPartFolders(v4.Name) do
        Name = n.Name

        if Name and not v3[Name] and not v5[Name] then
            v5[Name] = true
            Pose_2 = Instance.new("Pose")
            Pose_2.Name = Name
            Pose_2.CFrame = CFrame.new()
            Pose_2.Weight = 1
            Pose_2.Parent = Pose
            v3[Name] = true
        end
    end

    return Pose
end

return function(a1, a2)
    -- Line: 179
    -- upvalues: getAnimLength (val), buildPoseAtTime (val)
    -- types: a1: userdata, a2: number?
    local Keyframe, KeyframeSequence, v1, v2, v3, v4, v5
    local v6 = a2 or 0.041666666666666664

    for i, j in a1:GetChildren() do
        if j:IsA("Folder") then
            if not j then
                warn("[buildEmoteKeyframeSequenceFromCurveAnim]: no folder root found in CurveAnimation")
                return Instance.new("KeyframeSequence")
            end

            v2 = getAnimLength(v1)

            if v2 <= 0 then
                warn("[buildEmoteKeyframeSequenceFromCurveAnim]: animation has no keyframes")
                return Instance.new("KeyframeSequence")
            end

            KeyframeSequence = Instance.new("KeyframeSequence")
            KeyframeSequence.Name = "EmoteAnimation"
            v3 = 0

            while v3 <= v2 + v6 * 0.5 do
                v4 = math.min(v3, v2)
                Keyframe = Instance.new("Keyframe")
                Keyframe.Time = v4
                v5 = {[v1.Name] = true}
                buildPoseAtTime(v1, v4, v5).Parent = Keyframe
                Keyframe.Parent = KeyframeSequence
                v3 = v3 + v6
            end

            return KeyframeSequence
        end
    end

    if true then
        warn("[buildEmoteKeyframeSequenceFromCurveAnim]: no folder root found in CurveAnimation")
        return Instance.new("KeyframeSequence")
    end

    v2 = getAnimLength(v1)

    if v2 <= 0 then
        warn("[buildEmoteKeyframeSequenceFromCurveAnim]: animation has no keyframes")
        return Instance.new("KeyframeSequence")
    end

    KeyframeSequence = Instance.new("KeyframeSequence")
    KeyframeSequence.Name = "EmoteAnimation"
    v3 = 0

    while v3 <= v2 + v6 * 0.5 do
        v4 = math.min(v3, v2)
        Keyframe = Instance.new("Keyframe")
        Keyframe.Time = v4
        v5 = {[v1.Name] = true}
        buildPoseAtTime(v1, v4, v5).Parent = Keyframe
        Keyframe.Parent = KeyframeSequence
        v3 = v3 + v6
    end

    return KeyframeSequence
end