-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.Button.ButtonIcon
-- Decompile time: 4.55 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local BuilderIcons = require(Parent.BuilderIcons)
local uiblox = BuilderIcons.Migration.uiblox
local React = require(Parent.React)

require(Foundation.Enums.ButtonVariant)
require(Foundation.Enums.InputSize)

local Image = require(Foundation.Components.Image)
local Text = require(Foundation.Components.Text)
local getIconScale = require(Foundation.Utility.getIconScale)
local iconMigrationUtils = require(Foundation.Utility.iconMigrationUtils)
local isMigrated = iconMigrationUtils.isMigrated
local isBuilderOrMigratedIcon = iconMigrationUtils.isBuilderOrMigratedIcon
local useButtonVariants = require(script.Parent.useButtonVariants)
local useTextSizeOffset = require(Foundation.Providers.Style.useTextSizeOffset)
local useTokens = require(Foundation.Providers.Style.useTokens)
local usePresentationContext = (require(Foundation.Providers.Style.PresentationContext)).usePresentationContext

return function(a1)
    -- Line: 38
    -- upvalues: useTokens (val), useTextSizeOffset (val), getIconScale (val), usePresentationContext (val)
    -- upvalues: useButtonVariants (val), isBuilderOrMigratedIcon (val), React (val), Text (val), isMigrated (val)
    -- upvalues: uiblox (val), BuilderIcons (val), Image (val)
    -- types: a1: table
    local v1
    local disabledTransparencyBinding = a1.disabledTransparencyBinding
    local textTransparencyBinding = a1.textTransparencyBinding
    local v2 = useTokens()
    local v3 = useTextSizeOffset()
    local v4, v5 = getIconScale(a1.icon, a1.size)
    local v6 = usePresentationContext()
    local u25 = useButtonVariants(v2, a1.size, a1.variant, if not v6 then nil else v6.colorNamespace)

    if not a1.icon then
        return nil
    end

    if not isBuilderOrMigratedIcon(a1.icon) then
        local createElement_3 = React.createElement
        v1 = {tag = "position-center-center anchor-center-center", Image = a1.icon}
        local size_2 = if not v4 then
            u25.icon.size
        else
            UDim2.fromOffset(v4.X, v4.Y)
        v1.Size = size_2
        v1.imageStyle = (React.joinBindings({disabledTransparencyBinding, textTransparencyBinding})):map(function(a1)
            -- Line: 97
            -- upvalues: u25 (val)
            local v1 = a1[1]
            return {Color3 = u25.content.style.Color3, Transparency = a1[2] + v1}
        end)
        v1.scale = v5
        v1.testId = ("%*--icon"):format(a1.testId)

        return createElement_3(Image, v1)
    end

    local createElement = React.createElement
    v1 = {tag = "position-center-center anchor-center-center"}
    local name = if not isMigrated(a1.icon) then a1.icon else uiblox[a1.icon].name
    v1.Text = name
    local v7 = {}
    local Font = BuilderIcons.Font
    local variant_2 = if not isMigrated(a1.icon) then
        BuilderIcons.IconVariant.Regular
    else
        uiblox[a1.icon].variant
    v7.Font = Font[variant_2]
    v7.FontSize = u25.icon.size.Y.Offset
    v1.fontStyle = v7
    v1.Size = u25.icon.size
    v1.textStyle = (React.joinBindings({disabledTransparencyBinding, textTransparencyBinding})):map(function(a1)
        -- Line: 71
        -- upvalues: u25 (val)
        local v1 = a1[1]
        return {Color3 = u25.content.style.Color3, Transparency = a1[2] + v1}
    end)
    v1.testId = ("%*--icon"):format(a1.testId)

    return createElement(
        Text,
        v1,
        {
            UITextSizeConstraint = if not (v3 > 0) then
                nil
            else
                React.createElement(
                    "UITextSizeConstraint",
                    {MaxTextSize = u25.icon.size.Y.Offset}
                ),
        }
    )
end