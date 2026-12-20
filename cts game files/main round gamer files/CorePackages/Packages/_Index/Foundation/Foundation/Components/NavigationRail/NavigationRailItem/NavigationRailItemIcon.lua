-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.NavigationRail.NavigationRailItem.NavigationRailItemIcon
-- Decompile time: 2.64 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local BuilderIcons = require(Parent.BuilderIcons)
local React = require(Parent.React)
local AccessoryType = require(Foundation.Enums.AccessoryType)
local Avatar = require(Foundation.Components.Avatar)
local AvatarSize = require(Foundation.Enums.AvatarSize)
local ColorNamespace = require(Foundation.Enums.ColorNamespace)
local Icon = require(Foundation.Components.Icon)

require(Foundation.Enums.IconSize)

local Image = require(Foundation.Components.Image)
local PresentationContext = require(Foundation.Providers.Style.PresentationContext)

require(Foundation.Components.Types)

local iconMigrationUtils = require(Foundation.Utility.iconMigrationUtils)
local IconVariant = BuilderIcons.IconVariant
local u54 = {isIconSize = true, colorNamespace = ColorNamespace.Color}

return function(a1)
    -- Line: 46
    -- upvalues: React (val), Image (val), AccessoryType (val), PresentationContext (val), u54 (val), Avatar (val)
    -- upvalues: AvatarSize (val), Icon (val), iconMigrationUtils (val), IconVariant (val)
    -- types: a1: table
    local createElement_4, v1
    local icon = a1.icon
    local name = nil

    if typeof(icon) ~= "table" then
        if typeof(icon) == "string" then
            name = icon
        end

        if name == nil then
            return nil
        end

        createElement_4 = React.createElement
        v1 = {name = name}
        v1.variant = if not a1.isActive then
            nil
        else
            if not iconMigrationUtils.isBuilderOrMigratedIcon(name) then
                nil
            else
                IconVariant.Filled
        v1.size = a1.size
        v1.style = a1.style
        v1.testId = a1.testId

        return createElement_4(Icon, v1)
    end

    if icon.type == "Image" then
        return React.createElement(
            Image,
            {
                tag = "size-600-600 radius-small",
                Image = icon.image,
                ScaleType = Enum.ScaleType.Crop,
                testId = a1.testId,
            }
        )
    end

    if icon.type == AccessoryType.Avatar then
        return React.createElement(
            PresentationContext.Provider,
            {value = u54},
            {
                Avatar = React.createElement(
                    Avatar,
                    {
                        userId = icon.userId,
                        size = AvatarSize.Large,
                        testId = a1.testId,
                    }
                ),
            }
        )
    end

    name = icon.name
    local variant = icon.variant

    if name == nil then
        return nil
    end

    createElement_4 = React.createElement
    v1 = {name = name}
    v1.variant = variant
        or (if not a1.isActive then
            nil
        else
            if not iconMigrationUtils.isBuilderOrMigratedIcon(name) then
                nil
            else
                IconVariant.Filled)
    v1.size = a1.size
    v1.style = a1.style
    v1.testId = a1.testId

    return createElement_4(Icon, v1)
end