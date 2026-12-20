-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.List.Item.ListAccessory
-- Decompile time: 3.90 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)
local uiblox = require(Parent.BuilderIcons).Migration.uiblox
local Icon = require(Foundation.Components.Icon)
local Image = require(Foundation.Components.Image)

require(Foundation.Components.Types)

local View = require(Foundation.Components.View)
local iconMigrationUtils = require(Foundation.Utility.iconMigrationUtils)
local useTokens = require(Foundation.Providers.Style.useTokens)
local isMigrated = iconMigrationUtils.isMigrated
local isBuilderOrMigratedIcon = iconMigrationUtils.isBuilderOrMigratedIcon
local StateLayerAffordance = require(Parent.Foundation.Enums.StateLayerAffordance)
local AccessoryType = require(Foundation.Enums.AccessoryType)
local Avatar = require(Foundation.Components.Avatar)
local useListAccessoryVariants = require(script.Parent.useListAccessoryVariants)

require(Foundation.Enums.InputSize)

return React.memo(function(a1)
    -- Line: 50
    -- upvalues: useTokens (val), React (val), AccessoryType (val), isBuilderOrMigratedIcon (val)
    -- upvalues: useListAccessoryVariants (val), Avatar (val), Icon (val), isMigrated (val), uiblox (val), Image (val)
    -- upvalues: View (val), StateLayerAffordance (val)
    -- types: a1: table
    local v1
    local v2 = useTokens()
    local useMemo = React.useMemo
    local v3 = {a1.config}
    local v4 = useMemo(
        function() -- Line: 52; upvalues: a1 (val)
            if type(a1.config) == "string" then
                return {iconName = a1.config}
            end

            return a1.config
        end,
        v3
    )
    v3 = useListAccessoryVariants(v2, a1.size, if v4.type ~= AccessoryType.Avatar then if type(a1.config) == "string" then AccessoryType.Icon else if not isBuilderOrMigratedIcon(v4.iconName) then AccessoryType.Media else AccessoryType.Icon else AccessoryType.Avatar)

    if v4.type == AccessoryType.Avatar then
        v1 = React.createElement(
            Avatar,
            {
                userId = v4.userId,
                backplateStyle = v2.Color.Shift.Shift_200,
                size = a1.size,
            }
        )
    elseif not isBuilderOrMigratedIcon(v4.iconName) then
        v1 = React.createElement(
            Image,
            {
                Image = v4.iconName,
                Size = v3.accessory.Size,
                cornerRadius = v3.accessory.cornerRadius,
            }
        )
    else
        local createElement_2 = React.createElement
        local v5 = {}
        local name = if not isMigrated(v4.iconName) then
            v4.iconName
        else
            uiblox[v4.iconName].name
        v5.name = name
        local variant = if not isMigrated(v4.iconName) then
            v4.iconVariant
        else
            uiblox[v4.iconName].variant
        v5.variant = variant
        v5.size = v3.accessory.Size.Y.Offset
        v1 = createElement_2(Icon, v5)
    end

    return React.createElement(
        View,
        {
            tag = "align-x-center align-y-center",
            Size = v3.container.Size,
            stateLayer = {affordance = StateLayerAffordance.None},
            isDisabled = a1.isDisabled,
            LayoutOrder = a1.LayoutOrder,
            testId = a1.testId,
        },
        v1
    )
end)