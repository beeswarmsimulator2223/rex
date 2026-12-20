-- Script path: game:GetService("CorePackages").Packages._Index.Thumbnailing.Thumbnailing.CameraPresetsUtility
-- Decompile time: 6.18 ms

local CameraUtility = require(script.Parent.CameraUtility)
local CFrameUtility = require(script.Parent.CFrameUtility)
local CharacterUtility = require(script.Parent.CharacterUtility)
local MannequinUtility = require(script.Parent.MannequinUtility)
local u25 = game:DefineFastInt("CameraPresetHeadshotExtentScaleHundredths", 130)
local u26 = {}
u26.GOLDEN_RATIO = game:DefineFastInt("AvatarGoldenRatio", 618) / 1000
u26.UPVECTOR_ORENTATION_TRESHOLD = game:DefineFastInt("UpVectorOrentationThreshold1", -60) / 100
u26.AVATAR_ROTATION_DEGREE = game:DefineFastInt("LookAvatarRotationDegree1", 23)

local function getTorsoOrUpperTorso(a1) -- Line: 18
    return a1:FindFirstChild("Torso") or a1:FindFirstChild("UpperTorso")
end

local function getMannequinBodyParts(a1, a2)
    -- Line: 22
    -- upvalues: MannequinUtility (val)
    -- types: a1: userdata, a2: userdata
    local v1 = {}

    if a2.RigType == Enum.HumanoidRigType.R6 then
        for k, n in MannequinUtility.CharacterPartNames.R6 do
            if k ~= "CharacterMesh" and k ~= "HumanoidRootPart" then
                table.insert(v1, (a1:FindFirstChild(k)))
            end
        end

        return v1
    end

    if a2.RigType == Enum.HumanoidRigType.R15 then
        for i, j in MannequinUtility.CharacterPartNames.R15 do
            if i ~= "HumanoidRootPart" then
                table.insert(v1, (a1:FindFirstChild(i)))
            end
        end
    end

    return v1
end

function u26.GetCharacterTorsoCFrame(a1) -- Line: 43; types: a1: userdata
    local Torso = a1:FindFirstChild("Torso") or a1:FindFirstChild("UpperTorso")
    return Torso.CFrame
end

function u26.GetFullBodyCameraCFrame(a1, a2, a3, a4, a5)
    -- Line: 61
    -- upvalues: u26 (val), getMannequinBodyParts (val), CharacterUtility (val), CameraUtility (val)
    -- types: a1: userdata, a2: function?, a3: boolean?, a4: number?, a5: userdata?
    local v1
    local v2 = a5 or u26.GetCharacterTorsoCFrame(a1)
    local LookVector = v2.LookVector

    if type(a2) == "function" then
        a2()
    end

    local Humanoid = a1:FindFirstChildOfClass("Humanoid")

    if not Humanoid then
        return
    end

    local v3 = getMannequinBodyParts(a1, Humanoid)
    local Torso = a1:FindFirstChild("Torso") or a1:FindFirstChild("UpperTorso")
    local CFrame_2 = Torso.CFrame
    local UpVector = CFrame_2.UpVector
    local v4, v5, v6 = a1:FindFirstChild("Head").CFrame:ToEulerAnglesXYZ()
    local v7 = v4
    local v8 = v5
    local v9 = v6

    if a3 then
        a1:PivotTo(v2 * (CFrame.Angles(0, math.rad(u26.AVATAR_ROTATION_DEGREE * -1), 0)))
    end

    v4, v5 = CharacterUtility.CalculateBodyPartsExtents(CFrame_2, v3)
    v6 = math.tan((math.rad((a4 or 56) / 2)))
    local v10 = v4:Lerp(v5, u26.GOLDEN_RATIO)
    local v11 = v4:Lerp(v5, 0.5)
    local v12 = Vector3.new(v11.X, v10.Y, v11.Z)
    local v13 = CFrame_2:PointToWorldSpace(v12)
    local v14 = CFrame_2 - CFrame_2.Position + v13

    if not a3 then
        v1 = CFrame.fromEulerAnglesXYZ(v7, v8, v9)
        v14 = v1 - v1.Position + v13
    end

    v1 = math.max(v12.X - v4.X, v12.Y - v4.Y)
    local v15 = math.max(v5.X - v12.X, v5.Y - v12.Y)
    local v16 = v1 * CameraUtility.DefaultBodyMarginScale / v6
    local v17 = v15 * CameraUtility.DefaultBodyMarginScale / v6
    local v18 = v16
    local v19 = UpVector.Y < u26.UPVECTOR_ORENTATION_TRESHOLD
    local v20 = UpVector.X < u26.UPVECTOR_ORENTATION_TRESHOLD

    if v19 or v20 then
        v18 = math.max(v16, v17)
    end

    return CameraUtility.GetCameraCFrame(v14, v18 * CameraUtility.DistanceScaleForFullBody * LookVector)
end

u26.GetCameraCFrame_ForAvatarR15Action_LookAtGoldenRatioOfTheHumanoid = u26.GetFullBodyCameraCFrame

function u26.GetHeadshotCameraCFrame(a1, a2, a3, a4)
    -- Line: 163
    -- upvalues: u26 (val), CFrameUtility (val), CharacterUtility (val), CameraUtility (val), u25 (val)
    -- types: a1: userdata, a2: function?, a3: boolean?, a4: number?
    if type(a2) == "function" then
        a2()
    end

    if a3 then
        a1:PivotTo((u26.GetCharacterTorsoCFrame(a1)) * (CFrame.Angles(0, math.rad(u26.AVATAR_ROTATION_DEGREE * -1), 0)))
    end

    local Head = a1:FindFirstChild("Head")

    if not Head then
        error("Character is missing a Head, cannot apply upper body camera preset.")
    end

    local CFrame_2 = Head.CFrame
    local FaceFrontAttachment = Head:FindFirstChild("FaceFrontAttachment")

    if FaceFrontAttachment then
        CFrame_2 = FaceFrontAttachment.WorldCFrame
    end

    local v1 = CFrameUtility.CalculateTargetCFrame(CFrame_2)
    local v2, v3 = CharacterUtility.CalculateHeadExtents(a1, v1)

    CameraUtility.SetupCamera(
        CameraUtility.CreateThumbnailCamera(),
        {
            extentScale = u25 / 100,
            maxExtent = v3,
            minExtent = v2,
            optCameraXRot = CameraUtility.XRotForCloseup,
            optFieldOfView = a4 or 30,
            targetCFrame = v1,
        }
    )
end

return u26