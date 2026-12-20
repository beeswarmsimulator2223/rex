-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.Constants
-- Decompile time: 14.48 ms

local Overlay, v1
local Parent = script.Parent
local Cryo = require(Parent.Parent.Cryo)
local ValidationRulesUtil = require(Parent.util.ValidationRulesUtil)
local ValidationEnums = require(Parent.validationSystem.ValidationEnums)
local getFFlagUGCValidationEyebrowEyelashSupport = require(Parent.flags.getFFlagUGCValidationEyebrowEyelashSupport)
local getFFlagUGCValidateCheckHSROwner = require(Parent.flags.getFFlagUGCValidateCheckHSROwner)
local getFFlagUGCValidateCheckTexturePackOwner = require(Parent.flags.getFFlagUGCValidateCheckTexturePackOwner)
local v2 = game:DefineFastFlag("UGCValidateMakeupDecalUVProperties", false)
local getFFlagUGCValidateMakeupCategoryParity = require(Parent.flags.getFFlagUGCValidateMakeupCategoryParity)
local getFFlagUGCValidateDisallowAeroMeshData = require(Parent.flags.getFFlagUGCValidateDisallowAeroMeshData)
local getFFlagUGCValidateWrapLayerDeformationMapsEmpty = require(Parent.flags.getFFlagUGCValidateWrapLayerDeformationMapsEmpty)
local engineHasWrapLayerDeformationMaps = require(Parent.util.engineHasWrapLayerDeformationMaps)

local function convertArrayToTable(a1) -- Line: 19
    local v1 = {}

    for k, v in pairs(a1) do
        v1[v] = true
    end

    return v1
end

local v3 = {
    MAX_HAT_TRIANGLES = ValidationRulesUtil:getRules().MeshRules.AccessoryMaxTriangles,
    MAX_TEXTURE_SIZE = ValidationRulesUtil:getRules().TextureRules.MaxTextureSize,
}
local v4 = {Enum.Material.Plastic}
local v5 = {}

for k, v in pairs(v4) do
    v5[v] = true
end

v3.MATERIAL_WHITELIST = v5
v3.BANNED_CLASS_NAMES = {"Script", "LocalScript", "ModuleScript", "ParticleEmitter", "Fire", "Smoke", "Sparkles"}
v3.R6_BODY_PARTS = {"Torso", "Left Leg", "Right Leg", "Left Arm", "Right Arm"}
v3.R15_BODY_PARTS = {
    "Head",
    "UpperTorso",
    "LowerTorso",
    "LeftUpperLeg",
    "LeftLowerLeg",
    "LeftFoot",
    "RightUpperLeg",
    "RightLowerLeg",
    "RightFoot",
    "LeftUpperArm",
    "LeftLowerArm",
    "LeftHand",
    "RightUpperArm",
    "RightLowerArm",
    "RightHand",
}
v3.R15_CAGE_PARTS = {
    "Head_OuterCage",
    "UpperTorso_OuterCage",
    "LowerTorso_OuterCage",
    "LeftUpperLeg_OuterCage",
    "LeftLowerLeg_OuterCage",
    "LeftFoot_OuterCage",
    "RightUpperLeg_OuterCage",
    "RightLowerLeg_OuterCage",
    "RightFoot_OuterCage",
    "LeftUpperArm_OuterCage",
    "LeftLowerArm_OuterCage",
    "LeftHand_OuterCage",
    "RightUpperArm_OuterCage",
    "RightLowerArm_OuterCage",
    "RightHand_OuterCage",
}
v3.NAMED_R15_BODY_PARTS = {}

for i, j in v3.R15_BODY_PARTS do
    v3.NAMED_R15_BODY_PARTS[j] = j
end

v3.NAMED_R15_BODY_PARTS.Head = "Head"
local NAMED_R15_BODY_PARTS = v3.NAMED_R15_BODY_PARTS
local v6 = {
    __index = function() -- Line: 108
        error("NAMED_R15_BODY_PARTS key does not exist")
        return nil
    end,
}

setmetatable(NAMED_R15_BODY_PARTS, v6)

v3.R15_STANDARD_JOINT_NAMES = {
    Root = true,
    HumanoidRootNode = true,
    DynamicHead = true,
    Head = true,
    UpperTorso = true,
    LowerTorso = true,
    LeftUpperLeg = true,
    LeftLowerLeg = true,
    LeftFoot = true,
    RightUpperLeg = true,
    RightLowerLeg = true,
    RightFoot = true,
    LeftUpperArm = true,
    LeftLowerArm = true,
    LeftHand = true,
    RightUpperArm = true,
    RightLowerArm = true,
    RightHand = true,
}
v3.ALLOWED_SKINNING_TRANSFER_JOINT_NAMES = {RBX_Leader = true, RBX_Follower = true}

for k2, n in v3.R15_BODY_PARTS do
    v3.R15_STANDARD_JOINT_NAMES[n] = true
end

v3.UGC_BODY_PARTS = {
    "Head",
    "UpperTorso",
    "LowerTorso",
    "LeftUpperLeg",
    "LeftLowerLeg",
    "LeftHand",
    "RightUpperArm",
    "RightLowerArm",
    "RightHand",
    "LeftUpperArm",
    "LeftLowerArm",
    "LeftFoot",
    "RightUpperLeg",
    "RightLowerLeg",
    "RightFoot",
    "EyebrowAccessory",
    "EyelashAccessory",
    "HairAccessory",
}
v3.UGC_BODY_PART_NAMES_TO_ASSET_TYPE = {
    Head = Enum.AssetType.DynamicHead,
    UpperTorso = Enum.AssetType.Torso,
    LowerTorso = Enum.AssetType.Torso,
    LeftUpperArm = Enum.AssetType.LeftArm,
    LeftLowerArm = Enum.AssetType.LeftArm,
    LeftHand = Enum.AssetType.LeftArm,
    RightUpperArm = Enum.AssetType.RightArm,
    RightLowerArm = Enum.AssetType.RightArm,
    RightHand = Enum.AssetType.RightArm,
    LeftUpperLeg = Enum.AssetType.LeftLeg,
    LeftLowerLeg = Enum.AssetType.LeftLeg,
    LeftFoot = Enum.AssetType.LeftLeg,
    RightUpperLeg = Enum.AssetType.RightLeg,
    RightLowerLeg = Enum.AssetType.RightLeg,
    RightFoot = Enum.AssetType.RightLeg,
    EyebrowAccessory = Enum.AssetType.EyebrowAccessory,
    EyelashAccessory = Enum.AssetType.EyelashAccessory,
    HairAccessory = Enum.AssetType.HairAccessory,
}
v3.UGC_SHOE_NAMES_TO_ASSET_TYPE = {
    LeftShoeAccessory = Enum.AssetType.LeftShoeAccessory,
    RightShoeAccessory = Enum.AssetType.RightShoeAccessory,
}
v5 = {}
v5[Enum.BundleType.BodyParts] = v3.UGC_BODY_PART_NAMES_TO_ASSET_TYPE
v5[Enum.BundleType.BodyParts] = v3.UGC_SHOE_NAMES_TO_ASSET_TYPE
v3.BUNDLE_TO_ASSET_MAPPING = v5
v3.ASSET_TYPES_THAT_SKIP_FOLDER = {
    Enum.AssetType.DynamicHead,
    Enum.AssetType.EyebrowAccessory,
    Enum.AssetType.EyelashAccessory,
    Enum.AssetType.HairAccessory,
}
v3.FOLDER_NAMES = {R6 = "R6", R15ArtistIntent = "R15ArtistIntent", R15Fixed = "R15Fixed"}
v3.EXTRA_BANNED_NAMES = {"Head", "HumanoidRootPart", "Humanoid"}

for i2, m in ipairs({"Body Colors", "Shirt Graphic", "Shirt", "Pants", "Health", "Animate"}) do
    table.insert(v3.EXTRA_BANNED_NAMES, m)
end

v3.BANNED_NAMES = {}
v6 = {v3.R6_BODY_PARTS, v3.R15_BODY_PARTS, v3.EXTRA_BANNED_NAMES}
local v7 = nil
local v8 = nil

for i5, i6 in v6, v7, v8 do
    for i7, i8 in i6 do
        v3.BANNED_NAMES[i8] = true
    end
end

v3.ASSET_STATUS = {UNKNOWN = "Unknown", REVIEW_PENDING = "ReviewPending", MODERATED = "Moderated"}
v3.MAKEUP_INFO = ValidationRulesUtil:getMakeupRules()
v3.ASSET_TYPE_INFO = {}

ValidationRulesUtil:getAccessoryRules(v3.ASSET_TYPE_INFO)

v3.FULL_BODY_BOUNDS = ValidationRulesUtil:getFullBodyRulesBounds()
v3.AvatarPartScaleTypes = {Classic = true, ProportionsSlender = true, ProportionsNormal = true}

ValidationRulesUtil:getBodyPartRules(v3.ASSET_TYPE_INFO)

v3.BODYPART_TO_PARENT = {
    Head = nil,
    LowerTorso = nil,
    UpperTorso = "LowerTorso",
    LeftUpperArm = nil,
    LeftLowerArm = "LeftUpperArm",
    LeftHand = "LeftLowerArm",
    LeftUpperLeg = nil,
    LeftLowerLeg = "LeftUpperLeg",
    RightUpperArm = nil,
    RightLowerArm = "RightUpperArm",
    RightHand = "RightLowerArm",
    RightUpperLeg = nil,
    RightLowerLeg = "RightUpperLeg",
}
v3.BODYPART_TO_PARENT.RightFoot = "RightLowerLeg"
v3.BODYPART_TO_PARENT.LeftFoot = "LeftLowerLeg"
v3.RenderVsWrapMeshMaxDiff = ValidationRulesUtil:getRules().MeshRules.CageMeshMaxDistanceFromRenderMesh
v3.COMPARISON_METHODS = {
    SMALLER = "<",
    SMALLER_EQ = "<=",
    FUZZY_EQ = "=",
    EXACT_EQ = "==",
    GREATER_EQ = ">=",
    GREATER = ">",
    FOUND_IN = "one of the following:",
}
local COMPARISON_METHODS = v3.COMPARISON_METHODS
v8 = {
    __index = function(a1, a2) -- Line: 301
        return error("Invalid COMPARISON_METHOD " .. tostring(a2))
    end,
}

setmetatable(COMPARISON_METHODS, v8)

v3.INCLUSION_METHODS = {RUN_ON_ALL = "RUN_ON_ALL", INCLUSION_LIST = "INCLUSION_LIST", EXCLUSION_LIST = "EXCLUSION_LIST"}
local INCLUSION_METHODS = v3.INCLUSION_METHODS
v8 = {
    __index = function(a1, a2) -- Line: 316
        return error("Invalid INCLUSION_METHOD " .. tostring(a2))
    end,
}

setmetatable(INCLUSION_METHODS, v8)

v6 = getFFlagUGCValidateWrapLayerDeformationMapsEmpty() and engineHasWrapLayerDeformationMaps()
v7 = {
    Instance = {Archivable = true},
    Attachment = {Visible = false},
    Decal = {
        Transparency = 0,
        Color3 = Color3.new(1, 1, 1),
        UVOffset = if not v2 then nil else Vector2.new(0, 0),
        UVScale = if not v2 then nil else Vector2.new(1, 1),
    },
    SpecialMesh = {
        Offset = Vector3.new(0, 0, 0),
        VertexColor = Vector3.new(1, 1, 1),
        MeshType = Enum.MeshType.FileMesh,
    },
}
v8 = {
    Anchored = false,
    CollisionGroupId = 0,
    CustomPhysicalProperties = Cryo.None,
    Elasticity = 0.5,
    Friction = 0.3,
    LocalTransparencyModifier = 0,
    Massless = false,
    Reflectance = 0,
    RootPriority = 0,
    RotVelocity = Vector3.new(0, 0, 0),
    Velocity = Vector3.new(0, 0, 0),
    BackParamA = -0.5,
    BackParamB = 0.5,
    BackSurfaceInput = Enum.InputType.NoInput,
    BottomParamA = -0.5,
    BottomParamB = 0.5,
    BottomSurfaceInput = Enum.InputType.NoInput,
    FrontParamA = -0.5,
    FrontParamB = 0.5,
    FrontSurfaceInput = Enum.InputType.NoInput,
    LeftParamA = -0.5,
    LeftParamB = 0.5,
    LeftSurfaceInput = Enum.InputType.NoInput,
    RightParamA = -0.5,
    RightParamB = 0.5,
    RightSurfaceInput = Enum.InputType.NoInput,
    TopParamA = -0.5,
    TopParamB = 0.5,
    TopSurfaceInput = Enum.InputType.NoInput,
    BackSurface = Enum.SurfaceType.Smooth,
}
local v9 = {}
v9[v3.COMPARISON_METHODS.FOUND_IN] = {Enum.SurfaceType.Smooth, Enum.SurfaceType.Inlet}
v8.BottomSurface = v9
v8.FrontSurface = Enum.SurfaceType.Smooth
v8.LeftSurface = Enum.SurfaceType.Smooth
v8.RightSurface = Enum.SurfaceType.Smooth
v9 = {}
v9[v3.COMPARISON_METHODS.FOUND_IN] = {Enum.SurfaceType.Smooth, Enum.SurfaceType.Studs}
v8.TopSurface = v9
v8.Transparency = {[v3.COMPARISON_METHODS.EXACT_EQ] = 0}
v9 = {}
v9[v3.COMPARISON_METHODS.FUZZY_EQ] = BrickColor.new("Medium stone grey").Color
local EXCLUSION_LIST = v3.INCLUSION_METHODS.EXCLUSION_LIST
local v10 = {
    Enum.AssetType.DynamicHead,
    Enum.AssetType.Torso,
    Enum.AssetType.LeftArm,
    Enum.AssetType.RightArm,
    Enum.AssetType.LeftLeg,
    Enum.AssetType.RightLeg,
}
v9[EXCLUSION_LIST] = v10
v8.Color = v9
v7.BasePart = v8
v7.Part = {Shape = Enum.PartType.Block}
v7.MeshPart = {
    FluidFidelity = if not getFFlagUGCValidateDisallowAeroMeshData() then nil else Enum.FluidFidelity.Automatic,
}
v8 = {}

if not getFFlagUGCValidationEyebrowEyelashSupport() then
    Overlay = Enum.AlphaMode.Overlay
else
    Overlay = {}
    v1 = {}
    v1[v3.COMPARISON_METHODS.FOUND_IN] = {Enum.AlphaMode.Overlay, Enum.AlphaMode.Transparency}
    v1[v3.INCLUSION_METHODS.INCLUSION_LIST] = {Enum.AssetType.EyelashAccessory, Enum.AssetType.EyebrowAccessory}
    v10 = {}
    v10[v3.COMPARISON_METHODS.EXACT_EQ] = Enum.AlphaMode.Overlay
    v10[v3.INCLUSION_METHODS.EXCLUSION_LIST] = {Enum.AssetType.EyelashAccessory, Enum.AssetType.EyebrowAccessory}
    Overlay[1] = v1
    Overlay[2] = v10
end

v8.AlphaMode = Overlay
v8.EmissiveStrength = {
    [v3.COMPARISON_METHODS.GREATER_EQ] = 0,
    [v3.COMPARISON_METHODS.SMALLER_EQ] = 40,
}
v7.SurfaceAppearance = v8
v8 = {Enabled = true}
v9 = {PositionMagnitude = {[v3.COMPARISON_METHODS.SMALLER_EQ] = 10}}
v1 = {}
v1[v3.COMPARISON_METHODS.EXACT_EQ] = (Vector3.new(0, 0, 0))
v9.Orientation = v1
v8.CageOrigin = v9
v9 = {PositionMagnitude = {[v3.COMPARISON_METHODS.SMALLER_EQ] = 10}}
v1 = {}
v1[v3.COMPARISON_METHODS.EXACT_EQ] = (Vector3.new(0, 0, 0))
v9.Orientation = v1
v8.ReferenceOrigin = v9
v8.ImportOrigin = {PositionMagnitude = {[v3.COMPARISON_METHODS.SMALLER_EQ] = 8}}
v9 = {}
v1 = {}
v1[v3.COMPARISON_METHODS.EXACT_EQ] = (Vector3.new(0, 0, 0))
v9.Position = v1
v1 = {}
v1[v3.COMPARISON_METHODS.EXACT_EQ] = (Vector3.new(0, 0, 0))
v9.Orientation = v1
v8.BindOffset = v9
v8.RotateScaleDeformationMap = if not v6 then nil else Content.none
v8.ScaleOnlyDeformationMap = if not v6 then nil else Content.none
v7.WrapLayer = v8
v8 = {}
v9 = {PositionMagnitude = {[v3.COMPARISON_METHODS.SMALLER_EQ] = 10}}
v1 = {}
v1[v3.COMPARISON_METHODS.EXACT_EQ] = (Vector3.new(0, 0, 0))
v9.Orientation = v1
v8.CageOrigin = v9
v8.ImportOrigin = {PositionMagnitude = {[v3.COMPARISON_METHODS.SMALLER_EQ] = 8}}
v7.WrapTarget = v8
v3.PROPERTIES = v7
v3.CONTENT_ID_FIELDS = {
    SpecialMesh = {"MeshId", "TextureId"},
    MeshPart = {"MeshId", "TextureID"},
    SurfaceAppearance = {"ColorMap", "MetalnessMap", "NormalMap", "RoughnessMap"},
    Decal = {"ColorMap", "MetalnessMap", "NormalMap", "RoughnessMap"},
    WrapLayer = {"CageMeshId", "ReferenceMeshId"},
    WrapTarget = {"CageMeshId"},
    Animation = {"AnimationId"},
}
v3.CONTENT_FIELDS_WITHOUT_CONTENTID = {SurfaceAppearance = {"EmissiveMaskContent"}}

if getFFlagUGCValidateCheckTexturePackOwner() then
    table.insert(v3.CONTENT_ID_FIELDS.SurfaceAppearance, "TexturePack")
end

if getFFlagUGCValidateCheckHSROwner() then
    table.insert(v3.CONTENT_ID_FIELDS.WrapLayer, "HSRAssetId")
end

v3.CONTENT_ID_REQUIRED_FIELDS = {
    SpecialMesh = {MeshId = true, TextureId = true},
    MeshPart = {MeshId = true},
    WrapTarget = {CageMeshId = true},
    Animation = {AnimationId = true},
}
v3.CONTENT_ID_EDITABLE_PROPERTY = {
    MeshPart = {MeshId = "MeshContent", TextureID = "TextureContent"},
    WrapTarget = {CageMeshId = "CageMeshContent"},
    WrapLayer = {CageMeshId = "CageMeshContent", ReferenceMeshId = "ReferenceMeshContent"},
    SurfaceAppearance = {
        ColorMap = "ColorMapContent",
        MetalnessMap = "MetalnessMapContent",
        NormalMap = "NormalMapContent",
        RoughnessMap = "RoughnessMapContent",
    },
}
v3.CONTENT_TYPED_PROPERTIES_BY_CLASS = {
    MeshPart = {"MeshContent", "TextureContent"},
    WrapTarget = {"CageMeshContent"},
    WrapLayer = {"CageMeshContent", "ReferenceMeshContent"},
    SurfaceAppearance = {
        "ColorMapContent",
        "MetalnessMapContent",
        "NormalMapContent",
        "RoughnessMapContent",
        "EmissiveMaskContent",
    },
    Decal = {"ColorMapContent", "MetalnessMapContent", "NormalMapContent", "RoughnessMapContent"},
    WrapTextureTransfer = {"ReferenceCageMeshContent"},
}
v3.MESH_CONTENT_ID_FIELDS = {
    SpecialMesh = {"MeshId"},
    MeshPart = {"MeshId"},
    WrapTarget = {"CageMeshId"},
    WrapLayer = {"CageMeshId", "ReferenceMeshId"},
}
v3.TEXTURE_CONTENT_ID_FIELDS = {
    SpecialMesh = {"TextureId"},
    MeshPart = {"TextureID"},
    SurfaceAppearance = {"ColorMap", "MetalnessMap", "NormalMap", "RoughnessMap"},
    Decal = {"ColorMap", "MetalnessMap", "NormalMap", "RoughnessMap"},
}
v3.ASSET_RENDER_MESH_MAX_TRIANGLES = {
    DynamicHead = ValidationRulesUtil:getBodyPartMaxTrianglesRule(Enum.AssetType.DynamicHead),
    LeftArm = ValidationRulesUtil:getBodyPartMaxTrianglesRule(Enum.AssetType.LeftArm),
    RightArm = ValidationRulesUtil:getBodyPartMaxTrianglesRule(Enum.AssetType.RightArm),
    Torso = ValidationRulesUtil:getBodyPartMaxTrianglesRule(Enum.AssetType.Torso),
    LeftLeg = ValidationRulesUtil:getBodyPartMaxTrianglesRule(Enum.AssetType.LeftLeg),
    RightLeg = ValidationRulesUtil:getBodyPartMaxTrianglesRule(Enum.AssetType.RightLeg),
}
v3.WRAP_TARGET_CAGE_MESH_UV_COUNTS = {
    Head = 343,
    LeftUpperArm = 77,
    LeftLowerArm = 77,
    LeftHand = 86,
    RightUpperArm = 77,
    RightLowerArm = 77,
    RightHand = 86,
    UpperTorso = 257,
    LowerTorso = 105,
    LeftUpperLeg = 88,
    LeftLowerLeg = 88,
    LeftFoot = 86,
    RightUpperLeg = 88,
    RightLowerLeg = 88,
    RightFoot = 86,
}
v3.PACKAGE_CONTENT_ID_FIELDS = Cryo.Dictionary.join(
    v3.CONTENT_ID_FIELDS,
    {
        Sound = {"SoundId"},
        Decal = {"Texture"},
        VideoFrame = {"Video"},
        PackageLink = {"PackageId"},
        CharacterMesh = {"baseTextureAssetId", "overlayTextureAssetId", "meshAssetId"},
        Tool = {"TextureId"},
        Sky = {"SkyUp", "SkyLf", "SkyRt", "SkyBk", "SkyFt", "SkyDn", "Sun", "Moon"},
        Trail = {"texture"},
        Beam = {"texture"},
        ShirtGraphic = {"Graphic"},
        Shirt = {"ShirtTemplate"},
        Pants = {"PantsTemplate"},
        AdGui = {"FallbackImage"},
    }
)
v3.ExperienceAuthHeaderKey = "RBX-ExperienceAuthorization"
v3.ContentType = "Content-Type"
v3.ApplicationJson = "application/json"
v3.GUIDAttributeName = "RBXGUID"
v3.GUIDAttributeMaxLength = 100
v3.EmoteIsUGCAttributeName = "RBXisUGCEmote"
v3.EmoteMaxPartTranslationAttributeName = "RBXmaxPartTranslation"
v3.AlternateMeshIdAttributeName = "RBX_ALT_MESH_ID"
v3.MESH_CONTENT_TYPE = {RENDER_MESH = "RenderMesh", OUTER_CAGE = "OuterCage", INNER_CAGE = "InnerCage"}
v3.MESH_CONTENT_TYPE_TO_FIELD_NAME = {
    [v3.MESH_CONTENT_TYPE.RENDER_MESH] = "MeshId",
    [v3.MESH_CONTENT_TYPE.OUTER_CAGE] = "CageMeshId",
    [v3.MESH_CONTENT_TYPE.INNER_CAGE] = "ReferenceMeshId",
}
v3.ANIMATION_ASSET_INFO = {
    [Enum.AssetType.ClimbAnimation] = {modelName = "ClimbAnimation", stringValueNames = {"climb"}},
    [Enum.AssetType.FallAnimation] = {modelName = "FallAnimation", stringValueNames = {"fall"}},
    [Enum.AssetType.IdleAnimation] = {modelName = "IdleAnimation", stringValueNames = {"idle"}},
    [Enum.AssetType.JumpAnimation] = {modelName = "JumpAnimation", stringValueNames = {"jump"}},
    [Enum.AssetType.RunAnimation] = {modelName = "RunAnimation", stringValueNames = {"run"}},
    [Enum.AssetType.SwimAnimation] = {modelName = "SwimAnimation", stringValueNames = {"swim", "swimidle"}},
    [Enum.AssetType.WalkAnimation] = {modelName = "WalkAnimation", stringValueNames = {"walk"}},
}
v3.AllAssetUploadCategories = {
    ValidationEnums.UploadCategory.TORSO_AND_LIMBS,
    ValidationEnums.UploadCategory.DYNAMIC_HEAD,
    ValidationEnums.UploadCategory.LAYERED_CLOTHING,
    ValidationEnums.UploadCategory.EYEBROW_EYELASH,
    ValidationEnums.UploadCategory.RIGID_ACCESSORY,
    ValidationEnums.UploadCategory.EMOTE_ANIMATION,
}

table.insert(v3.AllAssetUploadCategories, ValidationEnums.UploadCategory.ANIMATION)

v3.AllAssetUploadCategoriesIncludingMakeup = {}

for i9, i10 in v3.AllAssetUploadCategories do
    table.insert(v3.AllAssetUploadCategoriesIncludingMakeup, i10)
end

table.insert(v3.AllAssetUploadCategoriesIncludingMakeup, ValidationEnums.UploadCategory.MAKEUP)

if getFFlagUGCValidateMakeupCategoryParity() then
    table.insert(v3.AllAssetUploadCategories, ValidationEnums.UploadCategory.MAKEUP)
end

v3.AllBundleUploadCategories = {
    ValidationEnums.UploadCategory.FULL_BODY,
    ValidationEnums.UploadCategory.BOTH_SHOES,
}
table.insert(v3.AllBundleUploadCategories, ValidationEnums.UploadCategory.ANIMATION_PACK)

v3.AllUploadCategories = {}

for i11, i12 in ValidationEnums.UploadCategory do
    table.insert(v3.AllUploadCategories, i12)
end

v3.AssetUploadsWithFolderStructure = {
    [Enum.AssetType.Torso] = true,
    [Enum.AssetType.LeftArm] = true,
    [Enum.AssetType.RightArm] = true,
    [Enum.AssetType.LeftLeg] = true,
    [Enum.AssetType.RightLeg] = true,
}
v3.SkinningTransferRequiredTypes = {
    [Enum.AssetType.EyebrowAccessory] = true,
    [Enum.AssetType.EyelashAccessory] = true,
}

return v3