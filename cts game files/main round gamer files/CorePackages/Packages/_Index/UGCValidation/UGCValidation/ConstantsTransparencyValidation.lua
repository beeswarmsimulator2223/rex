-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.ConstantsTransparencyValidation
-- Decompile time: 3.18 ms

local Parent = script.Parent
local getFIntUGCValidationHeadThreshold = require(Parent.flags.getFIntUGCValidationHeadThreshold)
local getFIntUGCValidationTorsoThresholdFront = require(Parent.flags.getFIntUGCValidationTorsoThresholdFront)
local getFIntUGCValidationTorsoThresholdBack = require(Parent.flags.getFIntUGCValidationTorsoThresholdBack)
local getFIntUGCValidationTorsoThresholdSide = require(Parent.flags.getFIntUGCValidationTorsoThresholdSide)
local getFIntUGCValidationTorsoThresholdTopBottom = require(Parent.flags.getFIntUGCValidationTorsoThresholdTopBottom)
local getFIntUGCValidationArmThresholdFront = require(Parent.flags.getFIntUGCValidationArmThresholdFront)
local getFIntUGCValidationArmThresholdBack = require(Parent.flags.getFIntUGCValidationArmThresholdBack)
local getFIntUGCValidationArmThresholdSide = require(Parent.flags.getFIntUGCValidationArmThresholdSide)
local getFIntUGCValidationArmThresholdTopBottom = require(Parent.flags.getFIntUGCValidationArmThresholdTopBottom)
local getFIntUGCValidationLegThresholdFront = require(Parent.flags.getFIntUGCValidationLegThresholdFront)
local getFIntUGCValidationLegThresholdBack = require(Parent.flags.getFIntUGCValidationLegThresholdBack)
local getFIntUGCValidationLegThresholdSide = require(Parent.flags.getFIntUGCValidationLegThresholdSide)
local getFIntUGCValidationLegThresholdTopBottom = require(Parent.flags.getFIntUGCValidationLegThresholdTopBottom)
local v1 = {
    CAMERA_ANGLES = {
        Front = "Front",
        Back = "Back",
        Left = "Left",
        Right = "Right",
        Top = "Top",
        Bottom = "Bottom",
    },
    ASSET_TRANSPARENCY_THRESHOLDS = {},
}
local ASSET_TRANSPARENCY_THRESHOLDS = v1.ASSET_TRANSPARENCY_THRESHOLDS
local DynamicHead = Enum.AssetType.DynamicHead
local v2 = {}
v2[v1.CAMERA_ANGLES.Front] = getFIntUGCValidationHeadThreshold() / 100
v2[v1.CAMERA_ANGLES.Back] = getFIntUGCValidationHeadThreshold() / 100
v2[v1.CAMERA_ANGLES.Left] = getFIntUGCValidationHeadThreshold() / 100
v2[v1.CAMERA_ANGLES.Right] = getFIntUGCValidationHeadThreshold() / 100
v2[v1.CAMERA_ANGLES.Top] = getFIntUGCValidationHeadThreshold() / 100
v2[v1.CAMERA_ANGLES.Bottom] = getFIntUGCValidationHeadThreshold() / 100
ASSET_TRANSPARENCY_THRESHOLDS[DynamicHead] = v2
local ASSET_TRANSPARENCY_THRESHOLDS_2 = v1.ASSET_TRANSPARENCY_THRESHOLDS
local Torso = Enum.AssetType.Torso
v2 = {}
v2[v1.CAMERA_ANGLES.Front] = getFIntUGCValidationTorsoThresholdFront() / 100
v2[v1.CAMERA_ANGLES.Back] = getFIntUGCValidationTorsoThresholdBack() / 100
v2[v1.CAMERA_ANGLES.Left] = getFIntUGCValidationTorsoThresholdSide() / 100
v2[v1.CAMERA_ANGLES.Right] = getFIntUGCValidationTorsoThresholdSide() / 100
v2[v1.CAMERA_ANGLES.Top] = getFIntUGCValidationTorsoThresholdTopBottom() / 100
v2[v1.CAMERA_ANGLES.Bottom] = getFIntUGCValidationTorsoThresholdTopBottom() / 100
ASSET_TRANSPARENCY_THRESHOLDS_2[Torso] = v2
local v3 = {}
v3[v1.CAMERA_ANGLES.Front] = getFIntUGCValidationArmThresholdFront() / 100
v3[v1.CAMERA_ANGLES.Back] = getFIntUGCValidationArmThresholdBack() / 100
v3[v1.CAMERA_ANGLES.Left] = getFIntUGCValidationArmThresholdSide() / 100
v3[v1.CAMERA_ANGLES.Right] = getFIntUGCValidationArmThresholdSide() / 100
v3[v1.CAMERA_ANGLES.Top] = getFIntUGCValidationArmThresholdTopBottom() / 100
v3[v1.CAMERA_ANGLES.Bottom] = getFIntUGCValidationArmThresholdTopBottom() / 100
v1.ASSET_TRANSPARENCY_THRESHOLDS[Enum.AssetType.LeftArm] = v3
v1.ASSET_TRANSPARENCY_THRESHOLDS[Enum.AssetType.RightArm] = v3
local v4 = {}
v4[v1.CAMERA_ANGLES.Front] = getFIntUGCValidationLegThresholdFront() / 100
v4[v1.CAMERA_ANGLES.Back] = getFIntUGCValidationLegThresholdBack() / 100
v4[v1.CAMERA_ANGLES.Left] = getFIntUGCValidationLegThresholdSide() / 100
v4[v1.CAMERA_ANGLES.Right] = getFIntUGCValidationLegThresholdSide() / 100
v4[v1.CAMERA_ANGLES.Top] = getFIntUGCValidationLegThresholdTopBottom() / 100
v4[v1.CAMERA_ANGLES.Bottom] = getFIntUGCValidationLegThresholdTopBottom() / 100
v1.ASSET_TRANSPARENCY_THRESHOLDS[Enum.AssetType.LeftLeg] = v4
v1.ASSET_TRANSPARENCY_THRESHOLDS[Enum.AssetType.RightLeg] = v4
v1.ASSET_TRANSPARENCY_RASTER_SIZE = 100

return v1