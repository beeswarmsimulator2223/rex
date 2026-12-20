-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.Tabs.TabItemAccessory
-- Decompile time: 5.05 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)
local AccessoryType = require(Foundation.Enums.AccessoryType)
local Badge = require(Foundation.Components.Badge)
local BuilderIcons = require(Parent.BuilderIcons)
local Icon = require(Foundation.Components.Icon)

require(Foundation.Enums.IconSize)

local Image = require(Foundation.Components.Image)
local StatusIndicator = require(Foundation.Components.StatusIndicator)

require(Foundation.Enums.StatusIndicatorShape)
require(Foundation.Enums.StatusIndicatorVariant)
require(Foundation.Components.Types)

local getIconScale = require(Foundation.Utility.getIconScale)
local iconMigrationUtils = require(Foundation.Utility.iconMigrationUtils)
local isMigrated = iconMigrationUtils.isMigrated
local isBuilderOrMigratedIcon = iconMigrationUtils.isBuilderOrMigratedIcon
local uiblox = BuilderIcons.Migration.uiblox

return {
    resolve = function(a1, a2, a3, a4) -- Line: 55; upvalues: AccessoryType (val); types: a4: table?
        local v1 = if a3 == nil then
            if typeof(a1) ~= "string" then a1 else {iconName = a1}
        else
            if typeof(a3) ~= "string" then
                {iconName = a3.name, iconVariant = a3.variant}
            else
                {iconName = a3}

        if a4 ~= nil then
            return v1,
                {
                    type = AccessoryType.StatusIndicator,
                    variant = a4.variant,
                    shape = a4.shape,
                    value = a4.value,
                    max = a4.max,
                }
        end

        if typeof(a2) == "string" then
            return v1, {iconName = a2}
        end

        return v1, a2
    end,
    TabItemAccessory = function(a1)
        -- Line: 82
        -- upvalues: AccessoryType (val), React (val), Badge (val), StatusIndicator (val), isBuilderOrMigratedIcon (val)
        -- upvalues: Icon (val), isMigrated (val), uiblox (val), getIconScale (val), Image (val)
        -- types: a1: table
        local accessory = a1.accessory

        if accessory.type == AccessoryType.Badge then
            return React.createElement(
                Badge,
                {
                    text = accessory.text,
                    icon = accessory.icon,
                    variant = accessory.variant,
                    LayoutOrder = a1.LayoutOrder,
                    testId = a1.testId,
                }
            )
        end

        if accessory.type == AccessoryType.StatusIndicator then
            return React.createElement(
                StatusIndicator,
                if not accessory.value then
                    {
                        variant = accessory.variant,
                        shape = accessory.shape,
                        LayoutOrder = a1.LayoutOrder,
                        testId = a1.testId,
                    }
                else
                    {
                        value = accessory.value,
                        variant = accessory.variant,
                        max = accessory.max,
                        LayoutOrder = a1.LayoutOrder,
                        testId = a1.testId,
                    }
            )
        end

        if not isBuilderOrMigratedIcon(accessory.iconName) then
            local v1, v2 = getIconScale(accessory.iconName, a1.iconSize)

            if v1 then
                return React.createElement(
                    Image,
                    {
                        Image = accessory.iconName,
                        Size = UDim2.fromOffset(v1.X, v1.Y),
                        imageStyle = a1.contentStyle,
                        scale = v2,
                        LayoutOrder = a1.LayoutOrder,
                        testId = a1.testId,
                    }
                )
            end

            return nil
        end

        local createElement_3 = React.createElement
        local v3 = {}
        local name = if not isMigrated(accessory.iconName) then
            accessory.iconName
        else
            uiblox[accessory.iconName].name
        v3.name = name
        local variant = if not isMigrated(accessory.iconName) then
            accessory.iconVariant
        else
            uiblox[accessory.iconName].variant
        v3.variant = variant
        v3.size = a1.iconSize
        v3.style = a1.contentStyle
        v3.LayoutOrder = a1.LayoutOrder
        v3.testId = a1.testId

        return createElement_3(Icon, v3)
    end,
}