-- Script path: game:GetService("CorePackages").Packages._Index.Thumbnailing.Thumbnailing.EmoteUtility
-- Decompile time: 56.62 ms

local findAttachmentsRecur, v1, v2
local AnimationClipProvider = game:GetService("AnimationClipProvider")
local InsertService = game:GetService("InsertService")
local RbxAnalyticsService = game:GetService("RbxAnalyticsService")
local v3 = game:DefineFastString("EmoteUtilityFallbackKeyframeSequenceAssetId", "10921261056")
local u26 = game:DefineFastFlag("EmoteUtilityDefaultMoodFromCharacter", false)
local u32 = game:DefineFastFlag("EmoteUtilityUseIdleAnimationFallback", false)
local u38 = game:DefineFastFlag("EmoteUtilityReportPoseAnimationDownloadFailure", false)
local u44 = game:DefineFastFlag("EmoteUtilityRetargetPoses", false)
local u50 = game:DefineFastString("EmoteUtilityCanonicalR15RigUri", "rbxasset://avatar/characterR15.rbxm")
local u56 = game:DefineFastFlag("EmoteUtilityCurveRotationOnlyJoints", false)
local u62 = game:DefineFastFlag("EmoteUtilityMoodOverride", false)
local u63 = {
    FallbackKeyframeSequenceAssetId = v3,
    debugLoadAssetsFromFiles = false,
    mapAssetIdToFileName = nil,
    EmoteUtilitySupportAJU = true,
}
u63.FALLBACK_KEYFRAME_SEQUENCE_ASSET_URL = "http://www.roblox.com/asset/?id=" .. v3
local u70 = {}

local function clearJointBlacklist() -- Line: 94; upvalues: u70 (ref)
    u70 = {}
end

local function blacklistJoint(a1) -- Line: 98; upvalues: u70 (ref); types: a1: userdata
    u70[a1] = true
end

local function jointIsBlacklisted(a1) -- Line: 102; upvalues: u70 (ref); types: a1: userdata
    if not u70[a1] then
        return false
    end

    return true
end

local function getCameraOffset(a1, a2) -- Line: 109; types: a1: number, a2: vector
    local X = a2.X
    local Y = a2.Y
    local Z = a2.Z
    local v1 = math.sqrt(X ^ 2 + Y ^ 2 + Z ^ 2)
    local v2 = 1 / math.tan((math.rad(a1)) / 2)

    return v1 / 2 * v2
end

local function isOnRCC() -- Line: 119
    local success, err = pcall(function() -- Line: 125
        return game.GetService(game, "ThumbnailGenerator") ~= nil
    end)
    return success and err
end

local function getAnalyticsTarget() -- Line: 134
    local success, err = pcall(function() -- Line: 125
        return game.GetService(game, "ThumbnailGenerator") ~= nil
    end)

    if success and err then
        return "RCC"
    end

    return "Client"
end

local function reportCounter(a1, a2)
    -- Line: 143
    -- upvalues: RbxAnalyticsService (val)
    -- types: a1: string, a2: boolean
    local success, err = pcall(function() -- Line: 125
        return game.GetService(game, "ThumbnailGenerator") ~= nil
    end)
    RbxAnalyticsService:ReportCounter((if not success or not err then "Client" else "RCC") .. "_" .. a1 .. "_" .. (if not a2 then "Failure" else "Success"))
end

local function getAnimationAndIsIdle(a1) -- Line: 161; upvalues: u63 (val), RbxAnalyticsService (val)
    local v1, v2
    local v3 = true

    if typeof(a1) ~= "number" then
        v3 = typeof(a1) == "string"
    end

    assert(v3, "getAnimationAndIsIdle expects animationAssetIdOrUrl to be a number or string")

    local v4 = nil

    if typeof(a1) ~= "number" then
        local success, err = pcall(function() -- Line: 180; upvalues: a1 (val)
            return game:GetObjects(a1)[1]
        end)
        v2 = err

        if success and v2 then
            v4 = v2
        end

        v1 = "EmoteUtility_GetObjects"
    else
        local v5, v6 = u63.LoadAsset(a1)
        v2 = v6

        if v5 and v2 then
            v4 = v2:GetChildren()[1]
        end

        v1 = "EmoteUtility_LoadAsset"
    end

    local success_2, err_2 = pcall(function() -- Line: 125
        return game.GetService(game, "ThumbnailGenerator") ~= nil
    end)
    RbxAnalyticsService:ReportCounter((if not success_2 or not err_2 then "Client" else "RCC") .. "_" .. v1 .. "_" .. (if not v3 then "Failure" else "Success"))

    if v3 and v4 then
        assert(v4, "animation is non-nil. Silence type checker.")

        v2 = false

        if v4.ClassName == "Folder" then
            v2 = true
            local Pose = v4:FindFirstChild("Pose", true) or v4:FindFirstChild("pose", true)

            if Pose == nil then
                Pose = v4:FindFirstChild("Idle", true) or v4:FindFirstChild("idle", true)
            end

            v4 = if not Pose then
                v4:FindFirstChildWhichIsA("Animation", true)
            else
                Pose:FindFirstChildWhichIsA("Animation", true)
        end

        return v4, v2
    end

    local success_3, err_3 = pcall(function() -- Line: 125
        return game.GetService(game, "ThumbnailGenerator") ~= nil
    end)
    local v7 = {animationAssetIdOrUrl = a1}

    RbxAnalyticsService:SendEventDeferred(if not success_3 or not err_3 then "Client" else "RCC", "EmoteUtility_getPoseAsset", v1 .. "_Failed", v7)

    return nil, nil
end

local function getAnimationClipByAssetId(a1)
    -- Line: 226
    -- upvalues: u63 (val), AnimationClipProvider (val), RbxAnalyticsService (val)
    -- types: a1: string
    local v1
    local v2 = nil

    if not u63.debugLoadAssetsFromFiles then
        local success, err = pcall(function() -- Line: 243; upvalues: AnimationClipProvider (upval), a1 (val)
            return AnimationClipProvider:GetAnimationClipAsync(a1)
        end)
        v1 = success
        v2 = err
    else
        local v3 = nil

        for i in string.gmatch(a1, ".*id=([0-9]+)") do
            v3 = i
        end

        assert(v3, "assetId should be non-nil")

        local v4 = tonumber(v3)
        assert(v4, "assetIdAsNumber should be non-nil")

        local v5, v6 = u63.LoadAsset(v4)
        local v7 = v6

        if v5 and v7 then
            v2 = v7
        end
    end

    local success_2, err_2 = pcall(function() -- Line: 125
        return game.GetService(game, "ThumbnailGenerator") ~= nil
    end)
    RbxAnalyticsService:ReportCounter((if not success_2 or not err_2 then "Client" else "RCC") .. "_" .. "EmoteUtility_GetAnimationClipAsync" .. "_" .. (if not v1 then "Failure" else "Success"))

    if v1 then
        return v2
    end

    local success_3, err_3 = pcall(function() -- Line: 125
        return game.GetService(game, "ThumbnailGenerator") ~= nil
    end)
    RbxAnalyticsService:SendEventDeferred(
        if not success_3 or not err_3 then "Client" else "RCC",
        "EmoteUtility_GetAnimationClip",
        "EmoteUtility_GetAnimationClip_GetAnimationClipAsyncFailed",
        {keyframeSequenceId = a1}
    )

    return nil
end

local function getControlNames(a1) -- Line: 263; types: a1: userdata
    local v1 = {}

    for i, j in a1:GetDescendants() do
        if j:IsA("NumberPose") and j.Parent and j.Parent:IsA("Folder") then
            v1[j.Name] = true
        end
    end

    return v1
end

local function getThumbnailKeyframeFromAnimationOrUrl(a1, a2, a3)
    -- Line: 273
    -- upvalues: getAnimationClipByAssetId (val), u63 (val)
    -- types: a2: number, a3: number?
    local v1
    local v2 = a3
    local v3 = nil

    if typeof(a1) ~= "string" then
        v2 = u63.GetNumberValueWithDefault(a1, "ThumbnailKeyframe", a3)
        v3 = u63.GetNumberValueWithDefault(a1, "ThumbnailTime", nil)
        v1 = u63.GetAnimationClip(a1)
    else
        v1 = getAnimationClipByAssetId(a1)
    end

    if not v1 then
        return nil
    end

    local AnimationRigData = v1:FindFirstChildOfClass("AnimationRigData")

    if v1:IsA("KeyframeSequence") then
        return (u63.GetThumbnailKeyframe(v2, v1, a2)), AnimationRigData
    end

    if v1:IsA("CurveAnimation") then
        return (u63.GetThumbnailKeyframeFromCurve(v3, v1, a2)), AnimationRigData
    end

    error("Unsupported Animation type:" .. v1.ClassName)

    return nil
end

local function trySetProperty(a1, a2, a3) -- Line: 309; types: a1: userdata, a2: string
    pcall(function() -- Line: 310; upvalues: a1 (val), a2 (val), a3 (val)
        a1[a2] = a3
    end)
end

local function applyControlsFolder(a1, a2, a3, a4)
    -- Line: 318
    -- upvalues: u62 (val)
    -- types: a1: userdata, a2: userdata?, a3: userdata, a4: table?
    if not a2 then
        return
    end

    assert(a2, "parentPose is non-nil. Silence type checker.")

    local v1 = a1:FindFirstChild(a2.Name)

    if not v1 then
        return
    end

    local u15 = v1:FindFirstChild(a3.Name)

    if not u15 then
        return
    end

    local v2 = a4

    for i, j in a3:GetChildren() do
        if j:IsA("NumberPose") then
            if not u62 or not v2 or not v2[j.Name] then
                local Name = j.Name
                local Value = j.Value

                pcall(function() -- Line: 310; upvalues: u15 (val), Name (val), Value (val)
                    u15[Name] = Value
                end)
            end
        end
    end
end

local function applyKeyframeControls(a1, a2, a3)
    -- Line: 356
    -- upvalues: applyControlsFolder (val), u62 (val)
    -- types: a1: userdata, a2: userdata?, a3: table?
    local recurApplyControls

    function recurApplyControls(a1_2, a2)
        -- Line: 357
        -- upvalues: applyControlsFolder (upval), a1 (val), u62 (upval), a3 (val), recurApplyControls (val)
        -- types: a1_2: userdata?, a2: userdata
        if a2:IsA("Folder") then
            applyControlsFolder(a1, a1_2, a2, if not u62 then nil else a3)
            return
        end

        for i, j in a2:GetChildren() do
            recurApplyControls(a2, j)
        end
    end

    if a2 then
        for i, j in a2:GetPoses() do
            recurApplyControls(nil, j)
        end
    end
end

local function applyKeyframeInner(a1, a2, a3)
    -- Line: 379
    -- upvalues: u63 (val), u70 (ref), applyControlsFolder (val), u62 (val)
    -- types: a1: userdata, a2: userdata?, a3: table?
    local recurApplyPoses

    function recurApplyPoses(a1_2, a2)
        -- Line: 380
        -- upvalues: a1 (val), u63 (upval), u70 (upval), applyControlsFolder (upval), u62 (upval), a3 (val)
        -- upvalues: recurApplyPoses (val)
        -- types: a1_2: userdata?, a2: userdata
        if a1_2 and a2:IsA("Pose") then
            local v1 = a1:FindFirstChild(a1_2.Name)
            local v2 = a1:FindFirstChild(a2.Name)
            local v3 = u63.GetJointBetween(v1, v2)

            if v3 and not (if u70[v3] then true else false) then
                assert(v3, "joint is non-nil. Silence type checker.")

                v3.Transform = a2.CFrame
                u70[v3] = true
            end
        end

        if a2:IsA("Folder") then
            applyControlsFolder(a1, a1_2, a2, if not u62 then nil else a3)
            return
        end

        for i, j in a2:GetChildren() do
            recurApplyPoses(a2, j)
        end
    end

    if a2 then
        for k, v in pairs(a2:GetPoses()) do
            if not v:IsA("Folder") then
                for i, j in v:GetChildren() do
                    recurApplyPoses(v, j)
                end
            elseif not u62 then
            end
        end
    end
end

local function getRotatedKeyframe(a1, a2) -- Line: 422; types: a1: userdata, a2: number?
    if a2 and a2 ~= 0 then
        assert(a2, "rotationDegrees is non-nil. Silence type checker.")

        local v1 = a1:Clone()
        local v2 = v1:GetPoses()[1]

        if v2 then
            local v3 = v2:GetSubPoses()[1]

            if v3 then
                v3.CFrame = v3.CFrame * CFrame.Angles(0, math.rad(a2), 0)
            end
        end

        return v1
    end

    return a1
end

local function getRotationCFrame(a1, a2) -- Line: 443; types: a1: userdata, a2: number
    if a1:IsA("EulerRotationCurve") then
        return a1:GetRotationAtTime(a2)
    end

    if a1:IsA("RotationCurve") then
        return a1:GetValueAtTime(a2)
    end

    error("Unsupported rotation type:" .. a1.ClassName)

    return nil
end

function findAttachmentsRecur(a1, a2)
    -- Line: 454
    -- upvalues: findAttachmentsRecur (val)
    -- types: a1: userdata, a2: table
    for k, v in pairs(a1:GetChildren()) do
        if v:IsA("Attachment") then
            a2[v.Name] = v
        elseif not v:IsA("Tool") and not v:IsA("Accoutrement") then
            findAttachmentsRecur(v, a2)
        end
    end
end

local function findAttachmentsInTool(a1) -- Line: 465; upvalues: findAttachmentsRecur (val); types: a1: userdata
    local v1 = {}
    findAttachmentsRecur(a1, v1)

    return v1
end

local function findAttachmentsInCharacter(a1)
    -- Line: 471
    -- upvalues: findAttachmentsRecur (val)
    -- types: a1: userdata
    local v1 = {}
    findAttachmentsRecur(a1, v1)

    return v1
end

local function weldAttachments(a1, a2) -- Line: 477; types: a1: userdata, a2: userdata
    local Weld = Instance.new("Weld")
    Weld.Part0 = a1.Parent
    Weld.Part1 = a2.Parent
    Weld.C0 = a1.CFrame
    Weld.C1 = a2.CFrame
    Weld.Parent = a1.Parent

    return Weld
end

local function attachToolToCharacter(a1, a2, a3)
    -- Line: 487
    -- upvalues: findAttachmentsRecur (val)
    -- types: a1: userdata, a2: userdata, a3: userdata
    local Weld, v1
    local v2 = {}

    findAttachmentsRecur(a1, v2)

    local v3 = {}
    findAttachmentsRecur(a3, v3)

    local v4 = false

    for k, v in pairs(v3) do
        v1 = v2[v.Name]

        if v1 then
            v4 = true
            Weld = Instance.new("Weld")
            Weld.Part0 = v1.Parent
            Weld.Part1 = v.Parent
            Weld.C0 = v1.CFrame
            Weld.C1 = v.CFrame
            Weld.Parent = v1.Parent
        end
    end

    if v4 then
        a3.Parent = a1
        return
    end

    a3.Parent = nil
    local Handle = a3:FindFirstChild("Handle")
    local Grip = a3.Grip

    if Handle and Grip then
        local RightGripAttachment = v2.RightGripAttachment

        if RightGripAttachment then
            Handle.CFrame = RightGripAttachment.Parent.CFrame * RightGripAttachment.CFrame
                * Grip:Inverse()
        end
    end

    a2:EquipTool(a3)
end

local function getToolBodyLayersInPriorityOrder(a1) -- Line: 519; types: a1: table
    local u1 = {}

    local function addLayer(a1, a2) -- Line: 521; upvalues: u1 (val); types: a1: userdata?, a2: userdata?
        if a1 then
            table.insert(
                u1,
                {keyframe = a1, sourceRig = a2}
            )
        end
    end

    if a1.suggestedKeyframeFromTool then
        local suggestedKeyframeFromTool = a1.suggestedKeyframeFromTool
        local suggestedToolSourceRig = a1.suggestedToolSourceRig

        if suggestedKeyframeFromTool then
            table.insert(
                u1,
                {keyframe = suggestedKeyframeFromTool, sourceRig = suggestedToolSourceRig}
            )
        end

        local poseKeyframe = a1.poseKeyframe
        local poseSourceRig = a1.poseSourceRig

        if not poseKeyframe then
            return u1
        end

        table.insert(
            u1,
            {keyframe = poseKeyframe, sourceRig = poseSourceRig}
        )

        return u1
    end

    local defaultToolKeyframe = a1.defaultToolKeyframe
    local defaultToolSourceRig = a1.defaultToolSourceRig

    if defaultToolKeyframe then
        table.insert(
            u1,
            {keyframe = defaultToolKeyframe, sourceRig = defaultToolSourceRig}
        )
    end

    if a1.originalAnimationAssetId ~= nil then
        local poseKeyframe_2 = a1.poseKeyframe
        local poseSourceRig_2 = a1.poseSourceRig

        if poseKeyframe_2 then
            table.insert(
                u1,
                {keyframe = poseKeyframe_2, sourceRig = poseSourceRig_2}
            )
        end
    end

    return u1
end

local function applyR15KeyframeWithTool(a1, a2, a3, a4)
    -- Line: 554
    -- upvalues: getToolBodyLayersInPriorityOrder (val), applyKeyframeInner (val), attachToolToCharacter (val)
    -- types: a1: userdata, a2: userdata, a3: userdata, a4: table
    for i, j in getToolBodyLayersInPriorityOrder(a4) do
        applyKeyframeInner(a1, j.keyframe)
    end

    attachToolToCharacter(a1, a2, a3)
end

local function rotationBetween(a1, a2) -- Line: 582; types: a1: vector, a2: vector
    local v1 = a1:Cross(a2)

    if v1.Magnitude < 1e-06 then
        return CFrame.new()
    end

    return CFrame.fromAxisAngle(v1.Unit, (math.atan2(v1.Magnitude, (a1:Dot(a2)))))
end

local function asAnimatableJoint(a1) -- Line: 591; types: a1: userdata?
    if a1 and a1:IsA("Motor6D") then
        return a1
    end

    if a1 and a1:IsA("AnimationConstraint") and a1.Attachment0 and a1.Attachment1 then
        return a1
    end

    return nil
end

local function findJointInPart(a1, a2, a3) -- Line: 604; types: a1: userdata, a2: string, a3: string
    local v1 = a1:FindFirstChild(a2)
    local v2 = v1 and v1:FindFirstChild(a3)

    if v2 and v2:IsA("Motor6D") then
        return v2
    end

    if v2 and v2:IsA("AnimationConstraint") and v2.Attachment0 and v2.Attachment1 then
        return v2
    end

    return nil
end

local function findBodyJoint(a1, a2) -- Line: 614; types: a1: userdata, a2: string
    local v1

    for i, j in a1:GetChildren() do
        if j:IsA("BasePart") then
            v1 = j:FindFirstChild(a2, true)

            if v1 then
                if not v1:IsA("Bone")
                    and not (if not v1 then
                        if not v1 then
                            nil
                        else
                            if not v1:IsA("AnimationConstraint") then
                                nil
                            else
                                if not v1.Attachment0 then
                                    nil
                                else
                                    if not v1.Attachment1 then nil else v1
                    else
                        if not v1:IsA("Motor6D") then
                            if not v1 then
                                nil
                            else
                                if not v1:IsA("AnimationConstraint") then
                                    nil
                                else
                                    if not v1.Attachment0 then
                                        nil
                                    else
                                        if not v1.Attachment1 then nil else v1
                        else
                            v1) then
                    continue
                end

                return v1
            end
        end
    end

    return nil
end

local function getJointLocalFrames(a1) -- Line: 628; types: a1: userdata
    if a1:IsA("Motor6D") then
        return a1.C0, a1.C1
    end

    local function inPart(a1) -- Line: 633; types: a1: userdata
        local CFrame_2 = a1.CFrame
        local Parent = a1.Parent

        while Parent do
            if not Parent:IsA("Bone") then
                break
            end

            CFrame_2 = Parent.CFrame * CFrame_2
            Parent = Parent.Parent
        end

        return CFrame_2
    end

    return (inPart(a1.Attachment0)), (inPart(a1.Attachment1))
end

local function getArmRestGeometry(a1, a2) -- Line: 658; types: a1: userdata, a2: string
    local v1 = a2 .. "UpperArm"
    local v2 = a2 .. "Shoulder"
    local v3 = a1:FindFirstChild(v1)
    local v4 = v3 and v3:FindFirstChild(v2)
    local v5 = if not v4 then
        if not v4 then
            nil
        else
            if not v4:IsA("AnimationConstraint") then
                nil
            else
                if not v4.Attachment0 then nil else if not v4.Attachment1 then nil else v4
    else
        if not v4:IsA("Motor6D") then
            if not v4 then
                nil
            else
                if not v4:IsA("AnimationConstraint") then
                    nil
                else
                    if not v4.Attachment0 then nil else if not v4.Attachment1 then nil else v4
        else
            v4
    v2 = a2 .. "LowerArm"
    v3 = a2 .. "Elbow"
    v4 = a1:FindFirstChild(v2)
    local v6 = v4 and v4:FindFirstChild(v3)
    v1 = if not v6 then
        if not v6 then
            nil
        else
            if not v6:IsA("AnimationConstraint") then
                nil
            else
                if not v6.Attachment0 then nil else if not v6.Attachment1 then nil else v6
    else
        if not v6:IsA("Motor6D") then
            if not v6 then
                nil
            else
                if not v6:IsA("AnimationConstraint") then
                    nil
                else
                    if not v6.Attachment0 then nil else if not v6.Attachment1 then nil else v6
        else
            v6
    v3 = a2 .. "Hand"
    v4 = a2 .. "Wrist"
    v6 = a1:FindFirstChild(v3)
    local v7 = v6 and v6:FindFirstChild(v4)
    v2 = if not v7 then
        if not v7 then
            nil
        else
            if not v7:IsA("AnimationConstraint") then
                nil
            else
                if not v7.Attachment0 then nil else if not v7.Attachment1 then nil else v7
    else
        if not v7:IsA("Motor6D") then
            if not v7 then
                nil
            else
                if not v7:IsA("AnimationConstraint") then
                    nil
                else
                    if not v7.Attachment0 then nil else if not v7.Attachment1 then nil else v7
        else
            v7

    if v5 and v1 and v2 then
        local C0, C0_2, C0_3, C1, C1_2

        if not v5:IsA("Motor6D") then
            local function inPart(a1) -- Line: 633; types: a1: userdata
                local CFrame_2 = a1.CFrame
                local Parent = a1.Parent

                while Parent do
                    if not Parent:IsA("Bone") then
                        break
                    end

                    CFrame_2 = Parent.CFrame * CFrame_2
                    Parent = Parent.Parent
                end

                return CFrame_2
            end

            C0 = inPart(v5.Attachment0)
            C1 = inPart(v5.Attachment1)
        else
            C0 = v5.C0
            C1 = v5.C1
        end

        if not v1:IsA("Motor6D") then
            local function inPart_2(a1) -- Line: 633; types: a1: userdata
                local CFrame_2 = a1.CFrame
                local Parent = a1.Parent

                while Parent do
                    if not Parent:IsA("Bone") then
                        break
                    end

                    CFrame_2 = Parent.CFrame * CFrame_2
                    Parent = Parent.Parent
                end

                return CFrame_2
            end

            C0_2 = inPart_2(v1.Attachment0)
            C1_2 = inPart_2(v1.Attachment1)
        else
            C0_2 = v1.C0
            C1_2 = v1.C1
        end

        if not v2:IsA("Motor6D") then
            local function inPart_3(a1) -- Line: 633; types: a1: userdata
                local CFrame_2 = a1.CFrame
                local Parent = a1.Parent

                while Parent do
                    if not Parent:IsA("Bone") then
                        break
                    end

                    CFrame_2 = Parent.CFrame * CFrame_2
                    Parent = Parent.Parent
                end

                return CFrame_2
            end

            C0_3 = inPart_3(v2.Attachment0)

            inPart_3(v2.Attachment1)
        else
            C0_3 = v2.C0
            local C1_3 = v2.C1
        end

        local v8 = C0 * C1:Inverse()
        local v9 = v8 * C0_2
        local v10 = v9 * C1_2:Inverse()
        local v11 = v10 * C0_3

        return {
            shoulderFrame = C0,
            elbowFrame = v9,
            upperDirection = (v9.Position - v8.Position).Unit,
            lowerDirection = (v11.Position - v10.Position).Unit,
        }
    end

    return nil
end

local function ensureRigDescription(a1)
    -- Line: 688
    -- upvalues: findBodyJoint (val), getArmRestGeometry (val), rotationBetween (val)
    -- types: a1: userdata
    local v1, v2

    if a1:FindFirstChildWhichIsA("HumanoidRigDescription", true) then
        return false
    end

    local HumanoidRigDescription = Instance.new("HumanoidRigDescription")
    local JointNames = HumanoidRigDescription:GetJointNames()

    for i, j in Enum.RigLabel:GetEnumItems() do
        if table.find(JointNames, j.Name) then
            v1 = findBodyJoint(a1, j.Name)

            if v1 then
                HumanoidRigDescription:SetJoint(j, v1)
            end
        end
    end

    for k, n in {
        {
            name = "Right",
            outward = Vector3.new(1, 0, 0),
            shoulder = Enum.RigLabel.RightShoulder,
            elbow = Enum.RigLabel.RightElbow,
        },
        {
            name = "Left",
            outward = Vector3.new(-1, -0, -0),
            shoulder = Enum.RigLabel.LeftShoulder,
            elbow = Enum.RigLabel.LeftElbow,
        },
    } do
        v2 = getArmRestGeometry(a1, n.name)

        if v2 then
            HumanoidRigDescription:SetTposeAdjustment(n.shoulder, (rotationBetween(v2.shoulderFrame:VectorToObjectSpace(v2.upperDirection), (v2.shoulderFrame:VectorToObjectSpace(n.outward)))))
            HumanoidRigDescription:SetTposeAdjustment(n.elbow, (rotationBetween(v2.elbowFrame:VectorToObjectSpace(v2.lowerDirection), (v2.elbowFrame:VectorToObjectSpace(v2.upperDirection)))))
        end
    end

    HumanoidRigDescription.Parent = a1

    return true
end

local function restsArmsDown(a1) -- Line: 751; upvalues: getArmRestGeometry (val); types: a1: userdata
    local v1

    for i, j in {"Right", "Left"} do
        v1 = getArmRestGeometry(a1, j)

        if v1
            and 30
                < (math.deg((math.acos((math.clamp(v1.upperDirection:Dot((Vector3.new(-0, -1, -0))), -1, 1)))))) then
            return false
        end
    end

    return true
end

u63.RestsArmsDown = restsArmsDown
u63.EnsureRigDescription = ensureRigDescription
local u103 = nil

local function loadCanonicalR15Rig()
    -- Line: 776
    -- upvalues: u103 (ref), u50 (val), ensureRigDescription (val), RbxAnalyticsService (val)
    if u103 then
        return
    end

    local success, err = pcall(function() -- Line: 780; upvalues: u50 (upval)
        return game:GetObjects(u50)[1]
    end)
    local v1 = nil

    if success and err and err:IsA("Model") then
        ensureRigDescription(err)

        local AnimationRigData = Instance.new("AnimationRigData")

        if AnimationRigData:LoadFromModel(err) then
            v1 = AnimationRigData
        end
    end

    local success_2, err_2 = pcall(function() -- Line: 125
        return game.GetService(game, "ThumbnailGenerator") ~= nil
    end)
    RbxAnalyticsService:ReportCounter((if not success_2 or not err_2 then "Client" else "RCC") .. "_" .. "EmoteUtility_GetCanonicalR15Rig" .. "_" .. (if not (v1 ~= nil) then "Failure" else "Success"))

    u103 = v1
end

local u105 = {
    Enum.AnimationPriority.Action4,
    Enum.AnimationPriority.Action3,
    Enum.AnimationPriority.Action2,
    Enum.AnimationPriority.Action,
    Enum.AnimationPriority.Movement,
    Enum.AnimationPriority.Idle,
}
local u115 = setmetatable(
    {},
    {__mode = "k"}
)

local function stopRetargetedTracks(a1) -- Line: 807; upvalues: u115 (val); types: a1: userdata
    local v1 = u115[a1]

    if not v1 then
        return
    end

    for i, j in v1 do
        j:Stop(0)
        j:Destroy()
    end

    u115[a1] = nil
end

local function applyKeyframesRetargeted(a1, a2, a3)
    -- Line: 826
    -- upvalues: u103 (ref), ensureRigDescription (val), stopRetargetedTracks (val), u115 (val)
    -- upvalues: AnimationClipProvider (val), u105 (val)
    -- types: a1: userdata, a2: userdata, a3: table
    local Animation, KeyframeSequence, sourceRig, v1, v2
    local v3 = {}
    local v4 = nil
    local v5 = nil
    local v6 = a1

    for i, j in a3, v4, v5 do
        sourceRig = j.sourceRig or u103

        if not sourceRig then
            return false
        end

        v3[i] = sourceRig
    end

    for k, n in v6:GetDescendants() do
        if n:IsA("AnimationConstraint") then
            n.Enabled = true
        end
    end

    local Animator = v7:FindFirstChildOfClass("Animator")

    if ensureRigDescription(v6) and Animator then
        Animator:Destroy()

        Animator = nil
    end

    if not Animator then
        local Animator_2 = Instance.new("Animator")
        Animator_2.Parent = v7
        Animator = Animator_2
    end

    assert(Animator, "animator is non-nil. Silence type checker.")
    stopRetargetedTracks(v6)

    v4 = {}
    u115[v6] = v4
    v5 = 1
    local v8 = nil
    local v9 = nil

    for m, i5 in v10, v8, v9 do
        KeyframeSequence = Instance.new("KeyframeSequence")

        for i6, i7 in {0, 1} do
            v2 = i5.keyframe:Clone()
            v2.Time = i7
            v2.Parent = KeyframeSequence
        end

        v3[m]:Clone().Parent = KeyframeSequence
        Animation = Instance.new("Animation")
        Animation.AnimationId = AnimationClipProvider:RegisterActiveAnimationClip(KeyframeSequence)
        v1 = Animator:LoadAnimation(Animation)
        v1.Priority = u105[math.min(v5, #u105)]

        v1:Play(0)
        table.insert(v4, v1)

        v5 = v5 + 1
    end

    Animator:StepAnimations(0.03333333333333333)

    return true
end

local function getMainThumbnailKeyframe(a1, a2, a3, a4)
    -- Line: 903
    -- upvalues: getAnimationAndIsIdle (val), u63 (val), getThumbnailKeyframeFromAnimationOrUrl (val), u32 (val)
    -- types: a1: userdata, a3: boolean, a4: boolean?
    local v1, v2
    local v3 = nil
    local v4 = nil
    local v5 = false
    local AnimationId = nil

    if a2 then
        local v6
        AnimationId = a2
        local v7, v8 = getAnimationAndIsIdle(a2)

        if v7 == nil then
            return nil, v5, AnimationId
        end

        assert(v7, "animation is non-nil. Silence type checker.")

        if not v8 then
            v5 = true
        end

        v1 = 0

        if a3 then
            v1 = u63.GetNumberValueWithDefault(v7, "ThumbnailCharacterRotation", 0)
        end

        v2, v6 = getThumbnailKeyframeFromAnimationOrUrl(v7, v1)

        return v2, v5, AnimationId, v6
    end

    if a4 then
        local FALLBACK_KEYFRAME_SEQUENCE_ASSET_URL = u63.FALLBACK_KEYFRAME_SEQUENCE_ASSET_URL
        local Animate = a1:FindFirstChild("Animate")

        if Animate then
            local Pose = Animate:FindFirstChild("Pose") or Animate:FindFirstChild("pose")

            if not Pose and u32 then
                Pose = Animate:FindFirstChild("Idle") or Animate:FindFirstChild("idle")
            end

            local Animation = if not Pose then nil else Pose:FindFirstChildOfClass("Animation")

            if Animation then
                FALLBACK_KEYFRAME_SEQUENCE_ASSET_URL = Animation
            end
        end

        v1, v2 = getThumbnailKeyframeFromAnimationOrUrl(FALLBACK_KEYFRAME_SEQUENCE_ASSET_URL, 0, 1)
        v3 = v1
        v4 = v2
        AnimationId = if typeof(FALLBACK_KEYFRAME_SEQUENCE_ASSET_URL) ~= "string" then
            FALLBACK_KEYFRAME_SEQUENCE_ASSET_URL.AnimationId
        else
            FALLBACK_KEYFRAME_SEQUENCE_ASSET_URL
    end

    return v3, v5, AnimationId, v4
end

local function getMoodThumbnailKeyframe(a1)
    -- Line: 972
    -- upvalues: getAnimationAndIsIdle (val), getThumbnailKeyframeFromAnimationOrUrl (val)
    if not a1 then
        return nil
    end

    assert(a1, "moodAssetId is non-nil. Silence type checker.")

    local v1 = getAnimationAndIsIdle(a1)

    if v1 == nil then
        return nil
    end

    assert(v1, "animation is non-nil. Silence type checker.")

    return getThumbnailKeyframeFromAnimationOrUrl(v1, 0)
end

local function getToolKeyframes(a1, a2) -- Line: 1005; upvalues: u63 (val); types: a1: userdata, a2: boolean
    local v1 = nil
    local v2 = nil
    local v3 = nil
    local v4 = nil
    local Tool = a1:FindFirstChildOfClass("Tool")

    if not Tool then
        return nil, nil
    end

    assert(Tool, "tool is non-nil. Silence type checker.")

    local v5 = false

    if not a2 then
        v1 = Tool:FindFirstChild("ThumbnailPose")

        if v1 and v1:IsA("Keyframe") then
            v5 = true
            v3 = v1:FindFirstChildOfClass("AnimationRigData")
        end
    end

    if not v5 then
        v1 = nil
        local Animate = a1:FindFirstChild("Animate")

        if not Animate then
            return nil, nil
        end

        assert(Animate, "animateScript is non-nil. Silence type checker.")

        local toolnone = Animate:FindFirstChild("toolnone")

        if not toolnone then
            return nil, nil
        end

        assert(toolnone, "toolNoneStringValue is non-nil. Silence type checker.")

        local ToolNoneAnim = toolnone:FindFirstChild("ToolNoneAnim")

        if ToolNoneAnim then
            local v6 = u63.GetAnimationClip(ToolNoneAnim)

            if not v6 then
                return nil, nil
            end

            assert(v6, "toolAnimationClip is non-nil. Silence type checker.")
            assert(v6:IsA("KeyframeSequence"), "ToolNoneAnim must be a KeyframeSequence")

            v2 = u63.GetThumbnailKeyframe(nil, v6, 0)
            v4 = v6:FindFirstChildOfClass("AnimationRigData")

            if not Tool:IsDescendantOf(a1) then
                return nil, nil
            end
        end
    end

    return v1, v2, v3, v4
end

local function getAttachmentCFrame(a1) -- Line: 1072; upvalues: u44 (val); types: a1: userdata
    local CFrame_2 = a1.CFrame
    local Parent = a1.Parent

    while Parent do
        if not Parent:IsA("Bone") then
            break
        end

        CFrame_2 = if not u44 then
            Parent.CFrame * CFrame_2
        else
            Parent.CFrame * Parent.Transform * CFrame_2
        Parent = Parent.Parent
    end

    return CFrame_2
end

local function getJointParts(a1) -- Line: 1087; types: a1: userdata
    if a1:IsA("JointInstance") then
        return a1.Part0, a1.Part1
    end

    if not a1:IsA("Constraint") then
        return nil, nil
    end

    local Attachment0 = a1.Attachment0
    local Attachment1 = a1.Attachment1

    return Attachment0 and Attachment0:FindFirstAncestorWhichIsA("BasePart"),
        Attachment1 and Attachment1:FindFirstAncestorWhichIsA("BasePart")
end

local function applyCFrame(a1, a2, a3, a4)
    -- Line: 1100
    -- upvalues: getAttachmentCFrame (val)
    -- types: a1: userdata, a2: userdata, a3: userdata, a4: userdata
    if a3:IsA("AnimationConstraint") then
        a2.CFrame = a1.CFrame * getAttachmentCFrame(a3.Attachment0) * a4
            * getAttachmentCFrame(a3.Attachment1):Inverse()
        return
    end

    if a3:IsA("Motor6D") then
        local C0 = a3.C0
        local C1 = a3.C1
        a2.Anchored = true
        a2.CFrame = a1.CFrame * C0 * a4 * C1:Inverse()
    end
end

local function getJointPose(a1) -- Line: 1113; types: a1: userdata
    if a1:IsA("AnimationConstraint") then
        return a1.Transform
    end

    if not a1:IsA("Motor6D") then
        error("Unsupported joint type:" .. a1.ClassName)
        return CFrame.new()
    end

    local Transform = a1.Transform

    if a1.CurrentAngle ~= 0 then
        Transform = Transform * CFrame.Angles(0, 0, a1.CurrentAngle)
    end

    return Transform
end

function u63.ForceAnimationToStep(a1)
    -- Line: 1133
    -- upvalues: getJointParts (val), getJointPose (val), applyCFrame (val)
    -- types: a1: userdata
    local joint, v1, v2, v3
    local v4 = {(a1:FindFirstChild("HumanoidRootPart"))}
    local v5 = {}
    local v6 = {}

    while #v4 > 0 do
        v3 = table.remove(v4, 1)

        if not v5[v3] then
            v5[v3] = true

            for i, j in v3:GetJoints() do
                if j:IsA("Motor6D") or j:IsA("AnimationConstraint") then
                    v1, v2 = getJointParts(j)

                    if v1 == v3 and v2 and not v5[v2] then
                        table.insert(
                            v6,
                            {part0 = v3, part1 = v2, joint = j}
                        )

                        table.insert(v4, v2)
                    end
                end
            end
        end
    end

    for k, n in a1:GetDescendants() do
        if n:IsA("AnimationConstraint") then
            n.Enabled = false
        end
    end

    local v7 = nil
    local v8 = nil

    for m, i5 in v6, v7, v8 do
        joint = i5.joint

        if joint:IsA("Motor6D") or joint:IsA("AnimationConstraint") then
            v1 = getJointPose(joint)
            applyCFrame(i5.part0, i5.part1, joint, v1)
        end
    end
end

function u63.LoadAsset(a1) -- Line: 1179; upvalues: u63 (val), InsertService (val); types: a1: number
    local success, err = pcall(function() -- Line: 1180; upvalues: u63 (upval), a1 (val), InsertService (upval)
        if u63.debugLoadAssetsFromFiles and u63.mapAssetIdToFileName then
            local v1 = "rbxasset://" .. u63.mapAssetIdToFileName(a1)
            return InsertService:LoadLocalAsset(v1)
        end

        return InsertService:LoadAsset(a1)
    end)
    return success, err
end

function u63.SetDebugLoadAssetsFromFiles(a1, a2)
    -- Line: 1201
    -- upvalues: u63 (val)
    -- types: a1: boolean, a2: function
    u63.debugLoadAssetsFromFiles = a1
    u63.mapAssetIdToFileName = a2
end

function u63.GetJointBetween(a1, a2) -- Line: 1209; types: a1: userdata?, a2: userdata?
    if a1 and a2 then
        assert(a1, "part0 is non-nil. Silence type checker.")
        assert(a2, "part1 is non-nil. Silence type checker.")

        local v1 = a1

        for i, j in a2:GetChildren() do
            if j:IsA("Motor6D") and j.Part0 == v1 then
                return j
            end

            if j:IsA("AnimationConstraint") and j.Part0 == v1 then
                return j
            end
        end

        return nil
    end

    return nil
end

u63.GetMotor6DBetween = u63.GetJointBetween

function u63.PoseKeyframeHasFaceAnimation(a1) -- Line: 1233; types: a1: userdata?
    local recurHasFaceAnimation

    if not a1 then
        return false
    end

    assert(a1, "poseKeyframe is non-nil. Silence type checker.")

    function recurHasFaceAnimation(a1) -- Line: 1239; upvalues: recurHasFaceAnimation (val); types: a1: userdata
        if a1:IsA("Folder") then
            return true
        end

        for i, j in a1:GetChildren() do
            if recurHasFaceAnimation(j) then
                return true
            end
        end

        return false
    end

    for k, v in pairs(a1:GetPoses()) do
        if recurHasFaceAnimation(v) then
            return true
        end
    end

    return false
end

function u63.ApplyKeyframe(a1, a2)
    -- Line: 1264
    -- upvalues: u70 (ref), applyKeyframeInner (val), u63 (val)
    -- types: a1: userdata, a2: userdata?
    u70 = {}
    applyKeyframeInner(a1, a2)

    u70 = {}
    local success, err = pcall(function() -- Line: 125
        return game.GetService(game, "ThumbnailGenerator") ~= nil
    end)

    if success and err then
        u63.ForceAnimationToStep(a1)
    end
end

function u63.GetNumberValueWithDefault(a1, a2, a3) -- Line: 1273; types: a1: userdata, a2: string, a3: number?
    local Value = a3
    local v1 = a1:FindFirstChild(a2)

    if v1 and v1:IsA("NumberValue") then
        Value = v1.Value
    end

    return Value
end

function u63.GetAnimationClip(a1) -- Line: 1286; upvalues: getAnimationClipByAssetId (val); types: a1: userdata
    if a1:IsA("KeyframeSequence") or a1:IsA("CurveAnimation") then
        return a1
    end

    if a1:IsA("Animation") then
        return (getAnimationClipByAssetId(a1.AnimationId))
    end

    error("Cannot get AnimationClip from type:" .. a1.ClassName)

    return nil
end

function u63.GetThumbnailKeyframe(a1, a2, a3)
    -- Line: 1302
    -- upvalues: getRotatedKeyframe (val)
    -- types: a1: number?, a2: userdata, a3: number
    local Keyframes = a2:GetKeyframes()
    return (getRotatedKeyframe(if not a1 or not (a1 > 0) or not (a1 <= #Keyframes) then Keyframes[math.ceil(#Keyframes / 2)] else Keyframes[a1], a3))
end

function u63.GetCurveAnimationTimeLength(a1) -- Line: 1320; types: a1: userdata
    local Length
    local v1 = 0

    for i, j in a1:GetDescendants() do
        if j:IsA("FloatCurve") and j.Length ~= 0 then
            Length = j.Length
            v1 = math.max(v1, (j:GetKeyAtIndex(Length)).Time)
        end
    end

    return v1
end

function u63.GetThumbnailKeyframeFromCurve(a1, a2, a3)
    -- Line: 1338
    -- upvalues: u63 (val), u56 (val), getRotationCFrame (val), getRotatedKeyframe (val)
    -- types: a1: number?, a2: userdata, a3: number
    local recurGenerateKeyframe
    local v1 = u63.GetCurveAnimationTimeLength(a2)

    if not a1 or a1 < 0 or v1 < a1 then
        a1 = v1 / 2
    end

    assert(a1, "thumbnailTime should be non-nil. Silence type checker")

    local u15 = {Position = true, Rotation = true}

    local function hasSubFolders(a1) -- Line: 1356
        for i, j in a1:GetChildren() do
            if j:IsA("Folder") then
                return true
            end
        end

        return false
    end

    function recurGenerateKeyframe(a1_2, a2)
        -- Line: 1365
        -- upvalues: u56 (upval), getRotationCFrame (upval), a1 (ref), u15 (val), recurGenerateKeyframe (val)
        -- types: a1_2: userdata, a2: userdata
        local NumberPose, ValueAtTime_2, v1
        local v2 = nil
        local Position = a2:FindFirstChild("Position")
        local Rotation = a2:FindFirstChild("Rotation")

        if not (if not u56 then Position and Rotation else Position or Rotation) then
            local Folder, Pose_2

            for i, j in a2:GetChildren() do
                if j:IsA("Folder") then
                    v1 = true

                    if not v1 then
                        Folder = Instance.new("Folder")
                        Folder.Name = a2.Name
                        Folder.Parent = a1_2
                        v2 = Folder
                    else
                        v1 = CFrame.new()
                        Pose_2 = Instance.new("Pose")
                        Pose_2.CFrame = v1
                        Pose_2.Name = a2.Name
                        Pose_2.Parent = a1_2
                        v2 = Pose_2
                    end

                    for k, n in a2:GetChildren() do
                        if not n:IsA("FloatCurve") then
                            if n:IsA("Folder") then
                                recurGenerateKeyframe(v2, n)
                            end
                        elseif not u15[n] then
                            NumberPose = Instance.new("NumberPose")
                            NumberPose.Name = n.Name
                            ValueAtTime_2 = n:GetValueAtTime(a1) or 0

                            assert(ValueAtTime_2, "valueAtTime should be non-nil. Silence type checker.")

                            NumberPose.Value = ValueAtTime_2
                            NumberPose.Parent = v2
                        elseif n:IsA("Folder") then
                            recurGenerateKeyframe(v2, n)
                        end
                    end

                    return
                end
            end

            v1 = false

            if not v1 then
                Folder = Instance.new("Folder")
                Folder.Name = a2.Name
                Folder.Parent = a1_2
                v2 = Folder
            else
                v1 = CFrame.new()
                Pose_2 = Instance.new("Pose")
                Pose_2.CFrame = v1
                Pose_2.Name = a2.Name
                Pose_2.Parent = a1_2
                v2 = Pose_2
            end
        else
            v1 = if not Rotation then CFrame.new() else getRotationCFrame(Rotation, a1)

            if not v1 and u56 then
                v1 = CFrame.new()
            end

            if v1 then
                if Position then
                    v1 = v1 + Vector3.new((table.unpack((Position:GetValueAtTime(a1)))))
                end

                local Pose = Instance.new("Pose")
                Pose.CFrame = v1
                Pose.Name = a2.Name
                Pose.Parent = a1_2
                v2 = Pose
            end
        end

        for m, i5 in a2:GetChildren() do
            if not i5:IsA("FloatCurve") then
                if i5:IsA("Folder") then
                    recurGenerateKeyframe(v2, i5)
                end
            elseif not u15[i5] then
                NumberPose = Instance.new("NumberPose")
                NumberPose.Name = i5.Name
                ValueAtTime_2 = i5:GetValueAtTime(a1) or 0

                assert(ValueAtTime_2, "valueAtTime should be non-nil. Silence type checker.")

                NumberPose.Value = ValueAtTime_2
                NumberPose.Parent = v2
            elseif i5:IsA("Folder") then
                recurGenerateKeyframe(v2, i5)
            end
        end
    end

    local Keyframe = Instance.new("Keyframe")
    Keyframe.Name = a2.Name
    Keyframe.Time = a1

    for i, j in a2:GetChildren() do
        if j:IsA("Folder") then
            recurGenerateKeyframe(Keyframe, j)
        end
    end

    return (getRotatedKeyframe(Keyframe, a3))
end

function u63.ClearPlayerCharacterFace(a1) -- Line: 1443; types: a1: userdata
    local FaceControls = a1:FindFirstChildWhichIsA("FaceControls", true)

    if FaceControls then
        local Parent = FaceControls.Parent
        local Children = FaceControls:GetChildren()
        local FaceControls_2 = Instance.new("FaceControls")
        FaceControls_2.Parent = Parent

        for i, j in Children do
            j.Parent = FaceControls_2
        end

        FaceControls:Destroy()
    end
end

function u63.AdjustArmOnR6ForTool(a1) -- Line: 1460; types: a1: userdata
    local Tool = a1:FindFirstChildOfClass("Tool")
    local Torso = a1:FindFirstChild("Torso")

    if Torso then
        local v1 = Torso:FindFirstChild("Right Shoulder")

        if v1 then
            if Tool then
                v1.CurrentAngle = 1.5707963267948966
                v1.DesiredAngle = 1.5707963267948966

                return
            end

            v1.CurrentAngle = 0
            v1.DesiredAngle = 0
        end
    end
end

function u63.SetPlayerCharacterFace(a1, a2)
    -- Line: 1482
    -- upvalues: getAnimationAndIsIdle (val), getThumbnailKeyframeFromAnimationOrUrl (val), u63 (val)
    -- types: a1: userdata
    if not a2 or a2 == "" or a2 == 0 then
        return
    end

    local v1 = true

    if typeof(a2) ~= "number" then
        v1 = typeof(a2) == "string"
    end

    assert(v1, "EmoteUtility.SetPlayerCharacterFace expects animationAssetIdOrUrl to be a number or string")

    if not a1:FindFirstChildOfClass("Humanoid") then
        return
    end

    if a2 then
        assert(a2, "moodAssetId is non-nil. Silence type checker.")

        local v2 = getAnimationAndIsIdle(a2)

        if v2 ~= nil then
            assert(v2, "animation is non-nil. Silence type checker.")

            v1 = getThumbnailKeyframeFromAnimationOrUrl(v2, 0)
        else
            v1 = nil
        end
    else
        v1 = nil
    end

    if not v1 then
        return
    end

    u63.ClearPlayerCharacterFace(a1)
    u63.ApplyKeyframe(a1, v1)
end

function u63.SetPlayerCharacterNeutralPose(a1) -- Line: 1523; upvalues: u63 (val), u44 (val); types: a1: userdata
    local recurResetJoint
    local Humanoid = a1:FindFirstChildOfClass("Humanoid")

    if not Humanoid then
        return
    end

    assert(Humanoid, "humanoid should be non-nil. Silence type checker.")
    Humanoid:BuildRigFromAttachments()

    if Humanoid.RigType ~= Enum.HumanoidRigType.R15 then
        return
    end

    u63.ClearPlayerCharacterFace(a1)

    function recurResetJoint(a1) -- Line: 1538; upvalues: u44 (upval), recurResetJoint (val); types: a1: userdata
        if a1:IsA("Motor6D") or a1:IsA("AnimationConstraint") or u44 and a1:IsA("Bone") then
            a1.Transform = CFrame.new()
        end

        for i, j in (a1:GetChildren()) do
            recurResetJoint(j)
        end
    end

    recurResetJoint(a1)
end

function u63.FindDefaultMoodAnimationId(a1) -- Line: 1557; types: a1: userdata
    local Animate = a1:FindFirstChild("Animate")

    if not Animate then
        return nil
    end

    local mood = Animate:FindFirstChild("mood")

    if not mood then
        return nil
    end

    local Animation = mood:FindFirstChildOfClass("Animation")

    if Animation and Animation.AnimationId ~= "" then
        return Animation.AnimationId
    end

    return nil
end

local function loadKeyframesForPoseR15(a1, a2, a3, a4, a5)
    -- Line: 1576
    -- upvalues: u44 (val), loadCanonicalR15Rig (val), getMainThumbnailKeyframe (val), getToolKeyframes (val), u26 (val)
    -- upvalues: u62 (val), getControlNames (val), u63 (val), getAnimationAndIsIdle (val)
    -- upvalues: getThumbnailKeyframeFromAnimationOrUrl (val), getAnimationClipByAssetId (val)
    -- types: a1: userdata, a2: number?, a3: number?, a4: boolean?, a5: boolean?
    local v1, v2, v3, v4
    local v5 = {originalAnimationAssetId = a2}

    if u44 then
        local success, err = pcall(function() -- Line: 125
            return game.GetService(game, "ThumbnailGenerator") ~= nil
        end)

        if success and err then
            loadCanonicalR15Rig()
        end
    end

    local v6, v7, v8, v9 = getMainThumbnailKeyframe(a1, a2, not a4, not a5)
    local v10 = nil
    local v11 = nil
    local v12 = nil
    local v13 = nil

    if not a5 and v6 then
        v1, v2, v3, v4 = getToolKeyframes(a1, v7)
        v10 = v1
        v11 = v2
        v12 = v3
        v13 = v4
    end

    v1 = nil
    v2 = nil
    v3 = false

    if u26 or a3 and a3 ~= 0 then
        if u62 then
            v3 = true
            v5.moodSkippedControls = if not v7 then nil else if not v6 then nil else getControlNames(v6)
        elseif a2 == nil or not u63.PoseKeyframeHasFaceAnimation(v6) then
            v3 = true
        end
    end

    if v3 then
        local v14, v15, v16, v17

        if not u26 then
            if a3 then
                assert(a3, "moodAssetId is non-nil. Silence type checker.")

                v15 = getAnimationAndIsIdle(a3)

                if v15 ~= nil then
                    assert(v15, "animation is non-nil. Silence type checker.")

                    v16, v17 = getThumbnailKeyframeFromAnimationOrUrl(v15, 0)
                    v4 = v16
                    v14 = v17
                else
                    v4 = nil
                    v14 = nil
                end
            else
                v4 = nil
                v14 = nil
            end

            v1 = v4
            v2 = v14
        else
            if a3 and a3 ~= 0 then
                if a3 then
                    assert(a3, "moodAssetId is non-nil. Silence type checker.")

                    v15 = getAnimationAndIsIdle(a3)

                    if v15 ~= nil then
                        assert(v15, "animation is non-nil. Silence type checker.")

                        v16, v17 = getThumbnailKeyframeFromAnimationOrUrl(v15, 0)
                        v4 = v16
                        v14 = v17
                    else
                        v4 = nil
                        v14 = nil
                    end
                else
                    v4 = nil
                    v14 = nil
                end

                v1 = v4
                v2 = v14
            end

            if not v1 then
                v4 = u63.FindDefaultMoodAnimationId(a1)

                if v4 then
                    v14 = getAnimationClipByAssetId(v4)

                    if v14 and v14:IsA("KeyframeSequence") then
                        v1 = u63.GetThumbnailKeyframe(nil, v14, 0)
                        v2 = v14:FindFirstChildOfClass("AnimationRigData")
                    end
                end
            end
        end
    end

    v5.poseKeyframe = v6
    v5.moodKeyframe = v1
    v5.defaultToolKeyframe = v11
    v5.suggestedKeyframeFromTool = v10
    v5.finalAnimationAssetIdOrUrl = v8
    v5.poseSourceRig = v9
    v5.moodSourceRig = v2
    v5.defaultToolSourceRig = v13
    v5.suggestedToolSourceRig = v12

    return v5
end

function u63.LoadKeyframesForPose(a1, a2, a3, a4, a5)
    -- Line: 1695
    -- upvalues: loadKeyframesForPoseR15 (val)
    -- types: a1: userdata, a2: number?, a3: number?, a4: boolean?, a5: boolean?
    assert(a1, "character should be non-nil")

    if a2 ~= nil then
        assert(typeof(a2) == "number", "EmoteUtility.LoadKeyframesForPose expects animationAssetId to be a number or nil")
        assert(a2 > 0, "EmoteUtility.LoadKeyframesForPose expects animationAssetId to be a real asset ID (positive number)")
    end

    if a3 ~= nil then
        assert(typeof(a3) == "number", "EmoteUtility.LoadKeyframesForPose expects moodAssetId to be a number or nil")
    end

    local Humanoid = a1:FindFirstChildOfClass("Humanoid")

    if not Humanoid then
        return nil
    end

    assert(Humanoid, "humanoid should be non-nil. Silence type checker.")

    if Humanoid.RigType == Enum.HumanoidRigType.R15 then
        return (loadKeyframesForPoseR15(a1, a2, a3, a4, a5))
    end

    return {originalAnimationAssetId = a2}
end

function u63.ApplyKeyframesForPose(a1, a2)
    -- Line: 1743
    -- upvalues: u63 (val), u70 (ref), u44 (val), restsArmsDown (val), getToolBodyLayersInPriorityOrder (val)
    -- upvalues: applyKeyframesRetargeted (val), attachToolToCharacter (val), applyR15KeyframeWithTool (val)
    -- upvalues: applyKeyframeInner (val), applyKeyframeControls (val)
    -- types: a1: userdata, a2: table?
    assert(a1, "character should be non-nil")

    if not a2 then
        return
    end

    assert(a2, "keyframesForPose should be non-nil. Silence type checker.")

    local Humanoid = a1:FindFirstChildOfClass("Humanoid")

    if not Humanoid then
        return
    end

    assert(Humanoid, "humanoid should be non-nil. Silence type checker.")
    u63.SetPlayerCharacterNeutralPose(a1)

    u70 = {}
    local Tool = a1:FindFirstChildOfClass("Tool")
    local v1 = u44

    if v1 then
        v1 = false

        if Humanoid.RigType == Enum.HumanoidRigType.R15 then
            local success, err = pcall(function() -- Line: 125
                return game.GetService(game, "ThumbnailGenerator") ~= nil
            end)
            v1 = success and err

            if v1 then
                v1 = not restsArmsDown(a1)

                if not v1 then
                    v1 = false

                    if Tool ~= nil then
                        v1 = false

                        if a2.suggestedKeyframeFromTool ~= nil then
                            v1 = a2.suggestedToolSourceRig ~= nil
                        end
                    end
                end
            end
        end
    end

    if v1 then
        local v2 = if not Tool then {} else getToolBodyLayersInPriorityOrder(a2)

        if not Tool and a2.poseKeyframe then
            table.insert(
                v2,
                {keyframe = a2.poseKeyframe, sourceRig = a2.poseSourceRig}
            )
        end

        if a2.moodKeyframe then
            table.insert(
                v2,
                {keyframe = a2.moodKeyframe, sourceRig = a2.moodSourceRig}
            )
        end

        if (applyKeyframesRetargeted(a1, Humanoid, v2)) and Tool then
            attachToolToCharacter(a1, Humanoid, Tool)
        end
    end

    if Humanoid.RigType ~= Enum.HumanoidRigType.R15 or false then
        if Humanoid.RigType ~= Enum.HumanoidRigType.R15 then
            u63.AdjustArmOnR6ForTool(a1)
        end
    elseif not Tool then
        applyKeyframeInner(a1, a2.poseKeyframe)
    else
        applyR15KeyframeWithTool(a1, Humanoid, Tool, a2)
    end

    if Humanoid.RigType == Enum.HumanoidRigType.R15 then
        local v3

        if not v3 then
            applyKeyframeInner(a1, a2.moodKeyframe, a2.moodSkippedControls)
        else
            applyKeyframeControls(a1, a2.moodKeyframe, a2.moodSkippedControls)
        end
    end

    u70 = {}
    local success_2, err_2 = pcall(function() -- Line: 125
        return game.GetService(game, "ThumbnailGenerator") ~= nil
    end)

    if success_2 and err_2 then
        u63.ForceAnimationToStep(a1)
    end
end

function u63.SetPlayerCharacterPoseWithMoodFallback(a1, a2, a3, a4, a5)
    -- Line: 1844
    -- upvalues: u63 (val), u38 (val)
    -- types: a1: userdata, a2: number?, a3: number?, a4: boolean?, a5: boolean?
    local Humanoid = a1:FindFirstChildOfClass("Humanoid")

    if not Humanoid then
        return
    end

    assert(Humanoid, "humanoid should be non-nil.  Silence type checker.")

    local v1 = u63.LoadKeyframesForPose(a1, a2, a3, a4, a5)
    u63.ApplyKeyframesForPose(a1, v1)

    if u38 and v1 then
        if Humanoid.RigType == Enum.HumanoidRigType.R15
            and a2 ~= nil
            and v1.poseKeyframe == nil then
            return "Failed to download requested pose animation"
        end

        return nil
    end

    return nil
end

function u63.ThumbnailZoomExtents(a1, a2, a3, a4, a5)
    -- Line: 1877
    -- types: a1: userdata, a2: number, a3: number, a4: number, a5: number
    local ModelCFrame = a1:GetModelCFrame()
    local LookVector = ModelCFrame.LookVector
    local HumanoidRootPart = a1:FindFirstChild("HumanoidRootPart")

    if HumanoidRootPart then
        LookVector = HumanoidRootPart.CFrame.LookVector
    end

    local v1 = CFrame.new(ModelCFrame.Position + LookVector * 5, ModelCFrame.Position)
    local v2 = ModelCFrame.Position + Vector3.new(a3, -a4, 0)
    local ExtentsSize = a1:GetExtentsSize()
    local X = ExtentsSize.X
    local Y = ExtentsSize.Y
    local Z = ExtentsSize.Z
    local v3 = math.sqrt(X ^ 2 + Y ^ 2 + Z ^ 2)
    local v4 = 1 / math.tan((math.rad(a2)) / 2)
    local v5 = v3 / 2 * v4 * (1 / a5)

    return v1 - v1.Position + v2 + LookVector * v5
end

return u63