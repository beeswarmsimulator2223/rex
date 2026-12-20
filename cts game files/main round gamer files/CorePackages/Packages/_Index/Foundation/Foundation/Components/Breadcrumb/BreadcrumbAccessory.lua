-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.Breadcrumb.BreadcrumbAccessory
-- Decompile time: 2.52 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)
local uiblox = require(Parent.BuilderIcons).Migration.uiblox
local AvatarIcon = require(Foundation.Components.AvatarIcon)
local Icon = require(Foundation.Components.Icon)
local Image = require(Foundation.Components.Image)

require(Foundation.Components.Types)

local iconMigrationUtils = require(Foundation.Utility.iconMigrationUtils)
local isMigrated = iconMigrationUtils.isMigrated
local isBuilderOrMigratedIcon = iconMigrationUtils.isBuilderOrMigratedIcon
local AccessoryType = require(Foundation.Enums.AccessoryType)

require(Foundation.Enums.AvatarIconSize)
require(Foundation.Enums.IconSize)

return React.memo(function(a1)
    -- Line: 46
    -- upvalues: AccessoryType (val), React (val), AvatarIcon (val), isBuilderOrMigratedIcon (val), Icon (val)
    -- upvalues: isMigrated (val), uiblox (val), Image (val)
    -- types: a1: table
    local variant = a1.variant
    local config_2 = if type(a1.config) ~= "string" then
        a1.config
    else
        {iconName = a1.config}

    if config_2.type == AccessoryType.Avatar then
        return React.createElement(
            AvatarIcon,
            {
                userId = config_2.userId,
                size = variant.avatarSize,
                LayoutOrder = a1.LayoutOrder,
                testId = a1.testId,
            }
        )
    end

    local iconName = config_2.iconName

    if not isBuilderOrMigratedIcon(iconName) then
        return React.createElement(
            Image,
            {
                Image = iconName,
                tag = variant.tag,
                LayoutOrder = a1.LayoutOrder,
                testId = a1.testId,
            }
        )
    end

    local createElement_2 = React.createElement
    local v1 = {name = if not isMigrated(iconName) then iconName else uiblox[iconName].name}
    local variant_2 = if not isMigrated(iconName) then
        config_2.iconVariant
    else
        uiblox[iconName].variant
    v1.variant = variant_2
    v1.size = variant.iconSize
    v1.style = variant.style
    v1.LayoutOrder = a1.LayoutOrder
    v1.testId = a1.testId

    return createElement_2(Icon, v1)
end)