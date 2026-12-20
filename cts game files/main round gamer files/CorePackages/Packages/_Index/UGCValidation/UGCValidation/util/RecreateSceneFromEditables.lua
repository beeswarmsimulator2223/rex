-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.util.RecreateSceneFromEditables
-- Decompile time: 7.72 ms

local addBonesFromPoses
local Parent = script.Parent.Parent

require(Parent.util.Types)

local AssetService = game:GetService("AssetService")
local ValidationEnums = require(Parent.validationSystem.ValidationEnums)
local R15plusUtils = require(Parent.util.R15plusUtils)
local RigBuilder = require(Parent.util.RigBuilder)
local buildEmoteKeyframeSequenceFromCurveAnim = require(Parent.util.buildEmoteKeyframeSequenceFromCurveAnim)
local getEngineFeatureEngineUGCValidateEmoteAnimationExport = require(Parent.flags.getEngineFeatureEngineUGCValidateEmoteAnimationExport)
local v1 = {
    requiredData = {
        ValidationEnums.SharedDataMember.renderMeshesData,
        ValidationEnums.SharedDataMember.innerCagesData,
        ValidationEnums.SharedDataMember.outerCagesData,
        ValidationEnums.SharedDataMember.meshTextures,
    },
}

local function createCagePart(a1, a2, a3, a4)
    -- Line: 26
    -- upvalues: AssetService (val)
    -- types: a1: userdata, a4: string
    local v1 = AssetService:CreateMeshPartAsync((Content.fromObject(a3.editable)))
    v1.Name = ("%*_%*"):format(a1, a4)
    v1.Size = v1.Size * a2.scale
    v1.CFrame = a1.CFrame
        * ((CFrame.new(a3.origin.Position * a2.scale)) * a3.origin.Rotation)

    return v1
end

local function copyMeshPart(a1, a2, a3)
    -- Line: 40
    -- upvalues: AssetService (val), R15plusUtils (val)
    -- types: a1: userdata
    local SurfaceAppearance
    local v1 = AssetService:CreateMeshPartAsync((Content.fromObject(a2.editable)))

    if not a3 or a3.isPBR then
        if a3 and a3.isPBR then
            SurfaceAppearance = Instance.new("SurfaceAppearance")

            if a3.ColorMap then
                SurfaceAppearance.ColorMapContent = Content.fromObject(a3.ColorMap.editable)
            end

            if a3.MetalnessMap then
                SurfaceAppearance.MetalnessMapContent = Content.fromObject(a3.MetalnessMap.editable)
            end

            if a3.NormalMap then
                SurfaceAppearance.NormalMapContent = Content.fromObject(a3.NormalMap.editable)
            end

            if a3.RoughnessMap then
                SurfaceAppearance.RoughnessMapContent = Content.fromObject(a3.RoughnessMap.editable)
            end

            if a3.EmissiveMask then
                SurfaceAppearance.EmissiveMaskContent = Content.fromObject(a3.EmissiveMask.editable)
            end

            SurfaceAppearance.Parent = v1
        end
    elseif a3.Texture then
        v1.TextureContent = Content.fromObject(a3.Texture.editable)
    elseif a3 and a3.isPBR then
        SurfaceAppearance = Instance.new("SurfaceAppearance")

        if a3.ColorMap then
            SurfaceAppearance.ColorMapContent = Content.fromObject(a3.ColorMap.editable)
        end

        if a3.MetalnessMap then
            SurfaceAppearance.MetalnessMapContent = Content.fromObject(a3.MetalnessMap.editable)
        end

        if a3.NormalMap then
            SurfaceAppearance.NormalMapContent = Content.fromObject(a3.NormalMap.editable)
        end

        if a3.RoughnessMap then
            SurfaceAppearance.RoughnessMapContent = Content.fromObject(a3.RoughnessMap.editable)
        end

        if a3.EmissiveMask then
            SurfaceAppearance.EmissiveMaskContent = Content.fromObject(a3.EmissiveMask.editable)
        end

        SurfaceAppearance.Parent = v1
    end

    v1.Name = a1.Name
    v1.Size = a1.Size
    v1.CFrame = a1.CFrame

    for i, j in a1:GetChildren() do
        if j:IsA("Attachment") or j:IsA("FaceControls") then
            if not R15plusUtils.checkFlagEnabledForAllowHrd() or not j:IsA("Bone") then
                j:Clone().Parent = v1
            end
        end
    end

    if R15plusUtils.checkFlagEnabledForAllowHrd() then
        local Attachment, WorldCFrame, v2
        local v3 = R15plusUtils.getNameWhitelistOfClassInSchema(R15plusUtils.getAvatarBoneSchema(a1.Name), "Attachment")
        local v4 = nil
        local v5 = nil

        for k, n in v3, v4, v5 do
            if n and v1:FindFirstChild(k) == nil then
                v2 = a1:FindFirstChild(k, true)
                WorldCFrame = if v2 == nil then v1.CFrame else v2.WorldCFrame
                Attachment = Instance.new("Attachment")
                Attachment.Name = k
                Attachment.Parent = v1
                Attachment.WorldCFrame = WorldCFrame
            end
        end
    end

    return v1
end

function addBonesFromPoses(a1, a2, a3)
    -- Line: 120
    -- upvalues: addBonesFromPoses (val)
    -- types: a1: userdata, a2: userdata, a3: userdata
    local Bone, Name, v1
    local v2, v3 = a3, a2

    for i, j in a1:GetChildren() do
        if j:IsA("Pose") then
            Name = j.Name
            v1 = v2:FindFirstChild(Name)

            if not v1 or not v1:IsA("BasePart") then
                Bone = Instance.new("Bone")
                Bone.Name = Name
                Bone.Parent = v3

                addBonesFromPoses(j, Bone, v2)
            else
                addBonesFromPoses(j, v1, v2)
            end
        end
    end
end

local function createEmoteExportScene(a1)
    -- Line: 137
    -- upvalues: RigBuilder (val), buildEmoteKeyframeSequenceFromCurveAnim (val), addBonesFromPoses (val)
    local v1 = RigBuilder.createDefaultCharacter(false)
    local v2 = nil

    if a1.curveAnimations and #a1.curveAnimations > 0 then
        v2 = buildEmoteKeyframeSequenceFromCurveAnim(a1.curveAnimations[1])
    end

    if not v2 then
        error("Emote export requires a curve animation, but none was available")
    end

    v2.Parent = v1
    local Children = v2:GetChildren()
    local HumanoidRootPart = v1:FindFirstChild("HumanoidRootPart")

    if #Children > 0 and HumanoidRootPart and HumanoidRootPart:IsA("BasePart") then
        addBonesFromPoses(Children[1], HumanoidRootPart, v1)
    end

    v1:PivotTo((CFrame.new()))

    return v1
end

function v1.createModelForGltfExport(a1)
    -- Line: 167
    -- upvalues: getEngineFeatureEngineUGCValidateEmoteAnimationExport (val), ValidationEnums (val)
    -- upvalues: createEmoteExportScene (val), copyMeshPart (val), createCagePart (val)
    local Name, v1, v2, v3, v4, v5

    if getEngineFeatureEngineUGCValidateEmoteAnimationExport()
        and a1.uploadCategory == ValidationEnums.UploadCategory.EMOTE_ANIMATION then
        return (createEmoteExportScene(a1))
    end

    local Model = Instance.new("Model")
    local Descendants = a1.rootInstance:GetDescendants()

    table.insert(Descendants, a1.rootInstance)

    local v6 = nil
    local v7 = nil
    local v8 = a1

    for i, j in Descendants, v6, v7 do
        if j:IsA("MeshPart") then
            Name = j.Name
            v5 = v8.renderMeshesData[Name]

            if not v5 then
                error("Missing editable data")
            end

            v1 = v8.meshTextures[Name]
            v2 = copyMeshPart(j, v5, v1)
            v2.Parent = Model
            v3 = v8.outerCagesData[Name]

            if v3 then
                createCagePart(v2, v5, v3, "OuterCage").Parent = Model
            end

            v4 = v8.innerCagesData[Name]

            if v4 then
                createCagePart(v2, v5, v4, "InnerCage").Parent = Model
            end

            if v8.uploadCategory == ValidationEnums.UploadCategory.FULL_BODY then
                v2.Name = ("%*_Geo"):format(Name)
            end
        end
    end

    Model:PivotTo((CFrame.new()))

    return Model
end

return v1