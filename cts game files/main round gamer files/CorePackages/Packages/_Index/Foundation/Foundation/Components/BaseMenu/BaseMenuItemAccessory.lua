-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.BaseMenu.BaseMenuItemAccessory
-- Decompile time: 6.67 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)
local Avatar = require(Foundation.Components.Avatar)
local Badge = require(Foundation.Components.Badge)
local Icon = require(Foundation.Components.Icon)
local Image = require(Foundation.Components.Image)
local StatusIndicator = require(Foundation.Components.StatusIndicator)
local Text = require(Foundation.Components.Text)

require(Foundation.Components.Types)

local View = require(Foundation.Components.View)
local iconMigrationUtils = require(Foundation.Utility.iconMigrationUtils)
local isBuilderOrMigratedIcon = iconMigrationUtils.isBuilderOrMigratedIcon
local normalizeIconName = iconMigrationUtils.normalizeIconName
local PresentationContext = require(Foundation.Providers.Style.PresentationContext)

require(Foundation.Providers.Style.Tokens)

local AccessoryType = require(Foundation.Enums.AccessoryType)
local ColorNamespace = require(Foundation.Enums.ColorNamespace)

require(Foundation.Enums.InputSize)

local u69 = {isIconSize = true, colorNamespace = ColorNamespace.Color}

return function(a1)
    -- Line: 56
    -- upvalues: AccessoryType (val), React (val), View (val), PresentationContext (val), u69 (val), Avatar (val)
    -- upvalues: Text (val), Badge (val), StatusIndicator (val), isBuilderOrMigratedIcon (val), Image (val)
    -- upvalues: normalizeIconName (val), Icon (val)
    -- types: a1: table
    local accessory = a1.accessory

    if accessory == nil then
        return nil
    end

    local v1 = ("align-x-center align-y-center %*"):format(a1.iconVariant.tag)

    if accessory.type == AccessoryType.Avatar then
        return React.createElement(
            View,
            {LayoutOrder = a1.LayoutOrder, tag = v1, testId = a1.testId},
            {
                Avatar = React.createElement(
                    PresentationContext.Provider,
                    {value = u69},
                    {
                        Avatar = React.createElement(
                            Avatar,
                            {
                                userId = accessory.userId,
                                backplateStyle = a1.tokens.Color.Shift.Shift_200,
                                size = a1.size,
                            }
                        ),
                    }
                ),
            }
        )
    end

    if accessory.type == AccessoryType.Hint then
        return React.createElement(
            View,
            {
                tag = "row align-y-center auto-xy padding-x-xsmall radius-small bg-shift-200",
                LayoutOrder = a1.LayoutOrder,
                testId = a1.testId,
            },
            {
                Text = React.createElement(
                    Text,
                    {tag = "auto-xy text-caption-medium content-muted", Text = accessory.text}
                ),
            }
        )
    end

    if accessory.type == AccessoryType.Badge then
        return React.createElement(
            Badge,
            {
                LayoutOrder = a1.LayoutOrder,
                text = accessory.text,
                icon = accessory.icon,
                variant = accessory.variant,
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
        return React.createElement(
            View,
            {LayoutOrder = a1.LayoutOrder, tag = v1, testId = a1.testId},
            {
                Media = React.createElement(
                    Image,
                    {
                        tag = "size-full-full radius-xsmall",
                        Image = accessory.iconName,
                        ScaleType = Enum.ScaleType.Crop,
                        testId = ("%*--media"):format(a1.testId),
                    }
                ),
            }
        )
    end

    local v2 = normalizeIconName(accessory.iconName)
    local createElement_10 = React.createElement
    local v3 = {LayoutOrder = a1.LayoutOrder, tag = v1, testId = a1.testId}
    local v4 = {}
    local createElement_11 = React.createElement
    local v5 = {name = v2.name}
    local variant = v2.variant or accessory.iconVariant
    v5.variant = variant
    v5.style = a1.iconVariant.style
    v5.size = a1.iconVariant.size
    v4.Icon = createElement_11(Icon, v5)

    return createElement_10(View, v3, v4)
end