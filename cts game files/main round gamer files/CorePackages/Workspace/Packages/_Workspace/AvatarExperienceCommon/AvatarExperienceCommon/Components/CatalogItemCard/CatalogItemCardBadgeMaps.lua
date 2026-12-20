-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceCommon.AvatarExperienceCommon.Components.CatalogItemCard.CatalogItemCardBadgeMaps
-- Decompile time: 3.43 ms

local Parent = script:FindFirstAncestor("AvatarExperienceCommon").Parent
require(Parent.AvatarExperienceUIKit)

local BuilderIcons = require(Parent.BuilderIcons)
local CatalogItemCardItemTypeEnum = require(script.Parent.Enums.CatalogItemCardItemTypeEnum)
local CatalogItemCardItemInfoEnum = require(script.Parent.Enums.CatalogItemCardItemInfoEnum)
local CatalogItemCardStatusIconTypeEnum = require(script.Parent.Enums.CatalogItemCardStatusIconTypeEnum)
local AvatarExperienceFlags = require(Parent.AvatarExperienceFlags)
local FFlagAXModeratedItemIconUpdates = AvatarExperienceFlags.FFlagAXModeratedItemIconUpdates
local FFlagAXShowFaeUpsell = AvatarExperienceFlags.FFlagAXShowFaeUpsell
local CircleI = if not FFlagAXModeratedItemIconUpdates then
    "icons/actions/info_small"
else
    BuilderIcons.Icon.CircleI
local ClockDashed = if not FFlagAXModeratedItemIconUpdates then
    "icons/status/pending_small"
else
    BuilderIcons.Icon.ClockDashed
local Clock = if not FFlagAXModeratedItemIconUpdates then
    "icons/status/pending_small"
else
    BuilderIcons.Icon.Clock
local CircleI_2 = if not FFlagAXModeratedItemIconUpdates then
    "icons/actions/info_small"
else
    BuilderIcons.Icon.CircleI
local LockClosed = if not FFlagAXShowFaeUpsell then
    nil
else
    if not FFlagAXModeratedItemIconUpdates then
        "icons/status/private"
    else
        BuilderIcons.Icon.LockClosed
local CircleI_3 = if not FFlagAXModeratedItemIconUpdates then
    "icons/status/warning_small"
else
    BuilderIcons.Icon.CircleI
local TriangleExclamation = if not FFlagAXModeratedItemIconUpdates then
    "icons/status/error_large"
else
    BuilderIcons.Icon.TriangleExclamation

return {
    itemTypeToContentMap = {
        [CatalogItemCardItemTypeEnum.Limited] = {{type = "icon", icon = "icons/status/item/limited"}},
        [CatalogItemCardItemTypeEnum.Collectible] = {{type = "icon", icon = "icons/status/item/limited"}, {type = "text", text = "#"}},
    },
    itemInfoIconMap = {[CatalogItemCardItemInfoEnum.DynamicHead] = "icons/menu/clothing/dynamicHead"},
    itemStatusIconTypeToIconMap = {
        [CatalogItemCardStatusIconTypeEnum.Moderated] = CircleI,
        [CatalogItemCardStatusIconTypeEnum.PendingModeration] = ClockDashed,
        [CatalogItemCardStatusIconTypeEnum.Durable] = Clock,
        [CatalogItemCardStatusIconTypeEnum.Info] = CircleI_2,
        [CatalogItemCardStatusIconTypeEnum.Unavailable] = CircleI_3,
        [CatalogItemCardStatusIconTypeEnum.Error] = TriangleExclamation,
        [CatalogItemCardStatusIconTypeEnum.FAE] = LockClosed,
    },
    rowItemStatusIconTypeToIconMap = {
        [CatalogItemCardStatusIconTypeEnum.Moderated] = CircleI,
        [CatalogItemCardStatusIconTypeEnum.PendingModeration] = ClockDashed,
        [CatalogItemCardStatusIconTypeEnum.Unavailable] = CircleI_3,
        [CatalogItemCardStatusIconTypeEnum.Durable] = Clock,
    },
    MODERATED_ICON = CircleI,
    PENDING_MODERATION_ICON = ClockDashed,
    DURABLE_ICON = Clock,
    INFO_ICON = CircleI_2,
    FAE_ICON = LockClosed,
    UNAVAILABLE_ICON = CircleI_3,
    ERROR_ICON = TriangleExclamation,
}