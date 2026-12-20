-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.validationSystem.ValidationEnums
-- Decompile time: 4.57 ms

local u0 = {}

local function createEnumMetatable(a1) -- Line: 8; types: a1: string
    return {
        __metatable = "This metatable is protected",
        __index = function(a1_2, a2) -- Line: 10; upvalues: a1 (val)
            error("Invalid ValidationEnums." .. a1 .. " enum value: " .. tostring(a2))
        end,
        __newindex = function(a1, a2, a3) -- Line: 13
            error("Cannot add new keys to ValidationEnums")
        end,
    }
end

local function finalizeEnumTable(a1) -- Line: 20; upvalues: u0 (val), createEnumMetatable (val); types: a1: string
    if u0[a1] == nil then
        error(a1 .. " enum table is not found")
    end

    for i, j in u0[a1] do
        if typeof(i) ~= "string" then
            error(a1 .. " enum table has non string key " .. tostring(i))
        elseif i ~= j then
            error(a1 .. " enum table has non-matching key and value for key " .. tostring(i))
        end
    end

    local v1 = u0[a1]
    local v2 = createEnumMetatable(a1)

    setmetatable(v1, v2)
end

u0.ValidationModule = {
    ExpectedRootSchema = "ExpectedRootSchema",
    SingleInstanceSelected = "SingleInstanceSelected",
    SerializedAssetSizeBounded = "SerializedAssetSizeBounded",
    NoExtraTags = "NoExtraTags",
    AttributesAllowed = "AttributesAllowed",
    MaterialsAllowed = "MaterialsAllowed",
    PropertyRequirementsValid = "PropertyRequirementsValid",
    ArchivableRequired = "ArchivableRequired",
    PropertiesSensible = "PropertiesSensible",
    InstanceTreeMatchesSchema = "InstanceTreeMatchesSchema",
    DescendantIdsAllowed = "DescendantIdsAllowed",
    DescendantIdsPublished = "DescendantIdsPublished",
    ScaleTypeValid = "ScaleTypeValid",
    CollisionFidelityCorrect = "CollisionFidelityCorrect",
    AttachmentBoundsValid = "AttachmentBoundsValid",
    AttachmentOrientationsValid = "AttachmentOrientationsValid",
    HSRAssetStructureValid = "HSRAssetStructureValid",
    HSRMeshIdsMatch = "HSRMeshIdsMatch",
    ThumbnailConfigValid = "ThumbnailConfigValid",
    DescendantIdsNotMissing = "DescendantIdsNotMissing",
    ContentNotEditable = "ContentNotEditable",
    NoFACSOverrideData = "NoFACSOverrideData",
    FacsHeadConsistency = "FacsHeadConsistency",
    DynamicHeadFacsPresent = "DynamicHeadFacsPresent",
    DynamicHeadControlsActive = "DynamicHeadControlsActive",
    FacsJointBoundsValid = "FacsJointBoundsValid",
    FacsJointCountBounded = "FacsJointCountBounded",
    HrdBonesFollowSchema = "HrdBonesFollowSchema",
    HrdPropertiesSensible = "HrdPropertiesSensible",
    TposeAdjustmentSensible = "TposeAdjustmentSensible",
    BoneCFramesInBounds = "BoneCFramesInBounds",
    JointRotationAttachmentsLimited = "JointRotationAttachmentsLimited",
    MoveableAttachmentsExist = "MoveableAttachmentsExist",
    FacsNotDrivingSchema = "FacsNotDrivingSchema",
    BodySkinnedToSchema = "BodySkinnedToSchema",
    RigidSkinnedToSchema = "RigidSkinnedToSchema",
    LCSkinnedToSchema = "LCSkinnedToSchema",
    TextureSizeBounded = "TextureSizeBounded",
    SurfaceAppearanceTexturesBounded = "SurfaceAppearanceTexturesBounded",
    AssetOpacityValid = "AssetOpacityValid",
    SurfaceAppearanceOpacityValid = "SurfaceAppearanceOpacityValid",
    MeshBoundsValid = "MeshBoundsValid",
    TriangleCountBounded = "TriangleCountBounded",
    SurfaceAreaBounded = "SurfaceAreaBounded",
    VertexDensityBounded = "VertexDensityBounded",
    TriangleAreaValid = "TriangleAreaValid",
    SurfaceAppearancePresent = "SurfaceAppearancePresent",
    TexturePackConsistent = "TexturePackConsistent",
    VertexColorsOpaque = "VertexColorsOpaque",
    NoCoplanarTriangles = "NoCoplanarTriangles",
    PoseCorrect = "PoseCorrect",
    LegsSeparated = "LegsSeparated",
    BoundingBoxAccurate = "BoundingBoxAccurate",
    BodyBlockingTestsPass = "BodyBlockingTestsPass",
    CageUVCountValid = "CageUVCountValid",
    CageUVValuesCorrect = "CageUVValuesCorrect",
    CageUVAreaValid = "CageUVAreaValid",
    CageUVNoDuplicates = "CageUVNoDuplicates",
    CageModifiedAreaValid = "CageModifiedAreaValid",
    AssetBoundsValid = "AssetBoundsValid",
    BodyMeshSizesConsistent = "BodyMeshSizesConsistent",
    ExtentsWithinParent = "ExtentsWithinParent",
    IndividualMeshPartBoundsValid = "IndividualMeshPartBoundsValid",
    MeshSizePropertyCorrect = "MeshSizePropertyCorrect",
    NoMeshBelowFeet = "NoMeshBelowFeet",
    LCDeformationWithinBounds = "LCDeformationWithinBounds",
    VerticesNotCoincident = "VerticesNotCoincident",
    CageMeshDistanceBounded = "CageMeshDistanceBounded",
    BodyPartCageDistanceValid = "BodyPartCageDistanceValid",
    LCWithinRenderBounds = "LCWithinRenderBounds",
    WrapTextureValid = "WrapTextureValid",
    MakeupDecalValid = "MakeupDecalValid",
    LeaderSkinnedVertsNearCageIslands = "LeaderSkinnedVertsNearCageIslands",
    CurveAnimDataAvailable = "CurveAnimDataAvailable",
    CurveAnimHierarchyCorrect = "CurveAnimHierarchyCorrect",
    CurveAnimRigDataPresent = "CurveAnimRigDataPresent",
    CurveAnimMarkerCurvesLimited = "CurveAnimMarkerCurvesLimited",
    CurveAnimNoScripts = "CurveAnimNoScripts",
    CurveAnimAllowedTypes = "CurveAnimAllowedTypes",
    CurveAnimNumericalDataValid = "CurveAnimNumericalDataValid",
    CurveAnimTagsValid = "CurveAnimTagsValid",
    EmoteAnimationAttributesAccurate = "EmoteAnimationAttributesAccurate",
    CurveAnimJointsManipulated = "CurveAnimJointsManipulated",
    CurveAnimFrameDataSensible = "CurveAnimFrameDataSensible",
    CurveAnimJointsAnimated = "CurveAnimJointsAnimated",
    CurveAnimPositionBounded = "CurveAnimPositionBounded",
    CurveAnimLengthBounded = "CurveAnimLengthBounded",
    CurveAnimBoundsValid = "CurveAnimBoundsValid",
    CurveAnimSpeedBounded = "CurveAnimSpeedBounded",
    CurveAnimRotationBounded = "CurveAnimRotationBounded",
    CurveAnimJointRotationLimited = "CurveAnimJointRotationLimited",
    AnimationWeightPositive = "AnimationWeightPositive",
    AnimationPackNoDuplicateIds = "AnimationPackNoDuplicateIds",
    CurveAnimBonesAllowed = "CurveAnimBonesAllowed",
    CurveAnimBonesRotationOnly = "CurveAnimBonesRotationOnly",
    CurveAnimBonesHaveValidNames = "CurveAnimBonesHaveValidNames",
    CurveAnimBonesHaveValidParents = "CurveAnimBonesHaveValidParents",
    CurveAnimPartsRotateOnlyIfBones = "CurveAnimPartsRotateOnlyIfBones",
    CurveAnimBoneHierarchyValid = "CurveAnimBoneHierarchyValid",
    CurveAnimLoopingRequired = "CurveAnimLoopingRequired",
    CurveAnimStrictSchema = "CurveAnimStrictSchema",
    EmissiveMapAllowed = "EmissiveMapAllowed",
    EmissiveAreaChecks = "EmissiveAreaChecks",
}
u0.SharedDataMember = {
    jobId = "jobId",
    entrypointInput = "entrypointInput",
    rootInstance = "rootInstance",
    uploadCategory = "uploadCategory",
    uploadEnum = "uploadEnum",
    consumerConfig = "consumerConfig",
    aqsFetchMetrics = "aqsFetchMetrics",
    r15LegacyDuplicateRoot = "r15LegacyDuplicateRoot",
    aqsSummaryData = "aqsSummaryData",
    renderMeshesData = "renderMeshesData",
    innerCagesData = "innerCagesData",
    outerCagesData = "outerCagesData",
    meshTextures = "meshTextures",
    curveAnimations = "curveAnimations",
    curveAnimComputedFrames = "curveAnimComputedFrames",
    contentIds = "contentIds",
    hsrAssets = "hsrAssets",
    curveAnimBoneData = "curveAnimBoneData",
    fullBodyPartsMetrics = "fullBodyPartsMetrics",
}

finalizeEnumTable("SharedDataMember")

u0.ValidationConfig = {
    categories = "categories",
    fflag = "fflag",
    shadowFlag = "shadowFlag",
    prereqTests = "prereqTests",
    requiredData = "requiredData",
    conditionalData = "conditionalData",
    knownAqsUserErrors = "knownAqsUserErrors",
    expectedFailures = "expectedFailures",
    run = "run",
}
finalizeEnumTable("ValidationConfig")

u0.AssetQualityFetchStatus = {
    assetQualityFetchNA = "assetQualityFetchNA",
    assetQualityFetchInProgress = "assetQualityFetchInProgress",
    assetQualityFetchSuccess = "assetQualityFetchSuccess",
    assetQualityFetchFailure = "assetQualityFetchFailure",
}
finalizeEnumTable("AssetQualityFetchStatus")

u0.ConsumerEnv = {Studio = "Studio", Backend = "Backend", IEC = "IEC"}
finalizeEnumTable("ConsumerEnv")

u0.ValidationEnv = {Studio = "Studio", Backend = "Backend", IEC = "IEC"}
finalizeEnumTable("ValidationEnv")

u0.Status = {
    CANNOT_START = "CANNOT_START",
    TIMEOUT = "TIMEOUT",
    ERROR = "ERROR",
    FAIL = "FAIL",
    PASS = "PASS",
    IN_PROGRESS = "IN_PROGRESS",
}
finalizeEnumTable("Status")

u0.AssetQualityCheck = {
    Measure_Dynamic_Head = "Measure_Dynamic_Head",
    Measure_Cage_Distance_Head = "Measure_Cage_Distance_Head",
    Measure_Cage_Mesh_Distance = "Measure_Cage_Mesh_Distance",
    Measure_Cage_Mesh_Distance_Avatar = "Measure_Cage_Mesh_Distance_Avatar",
    Measure_Cage_UV = "Measure_Cage_UV",
    Measure_Cage_UV_Avatar = "Measure_Cage_UV_Avatar",
    Measure_Cage_Relevancy = "Measure_Cage_Relevancy",
    Measure_Mesh_Outside_OuterCage = "Measure_Mesh_Outside_OuterCage",
    Measure_Degen_Triangles = "Measure_Degen_Triangles",
    Measure_Mesh_Manifold = "Measure_Mesh_Manifold",
    Measure_Mesh_Watertight = "Measure_Mesh_Watertight",
    Measure_Triangle_Intersection = "Measure_Triangle_Intersection",
    Measure_UV_Bound = "Measure_UV_Bound",
    Measure_Vertex_Similarity = "Measure_Vertex_Similarity",
    Measure_Joint_Number = "Measure_Joint_Number",
    Measure_Texture_Complexity = "Measure_Texture_Complexity",
    Measure_Texture_Resolution = "Measure_Texture_Resolution",
    Measure_Mesh_Island_Volume = "Measure_Mesh_Island_Volume",
    Measure_Mesh_Island_ML = "Measure_Mesh_Island_ML",
    Measure_Animation_Duration = "Measure_Animation_Duration",
    Measure_Cage_Part_Placement = "Measure_Cage_Part_Placement",
    Measure_Dynamic_Head_ML_Hybrid = "Measure_Dynamic_Head_ML_Hybrid",
}
finalizeEnumTable("AssetQualityCheck")
finalizeEnumTable("ValidationModule")

u0.UploadCategory = {
    TORSO_AND_LIMBS = "TORSO_AND_LIMBS",
    DYNAMIC_HEAD = "DYNAMIC_HEAD",
    LAYERED_CLOTHING = "LAYERED_CLOTHING",
    EYEBROW_EYELASH = "EYEBROW_EYELASH",
    RIGID_ACCESSORY = "RIGID_ACCESSORY",
    EMOTE_ANIMATION = "EMOTE_ANIMATION",
    MAKEUP = "MAKEUP",
    FULL_BODY = "FULL_BODY",
    BOTH_SHOES = "BOTH_SHOES",
    ANIMATION_PACK = "ANIMATION_PACK",
    ANIMATION = "ANIMATION",
}
finalizeEnumTable("UploadCategory")

return u0