-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.TextInput.useTextInputVariants
-- Decompile time: 3.89 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local BuilderIcons = require(Parent.BuilderIcons)

require(Foundation.Components.Types)

local InputSize = require(Foundation.Enums.InputSize)
local InputVariant = require(Foundation.Enums.InputVariant)
local IconSize = require(Foundation.Enums.IconSize)

require(Foundation.Enums.Radius)

local composeStyleVariant = require(Foundation.Utility.composeStyleVariant)
local getInputVariantsFactory = require(Foundation.Components.InputField.getInputVariantsFactory)

require(Foundation.Providers.Style.Tokens)

local VariantsContext = require(Foundation.Providers.Style.VariantsContext)

local function computeProps(a1) -- Line: 62; types: a1: table
    return {
        container = {
            minHeight = a1.minContainerHeight,
            horizontalPadding = UDim.new(0, a1.horizontalPadding),
            radius = a1.radius,
            tag = a1.containerTag,
        },
        textBox = {fontStyle = a1.typography},
        icon = {size = a1.iconSize},
        clearButton = {icon = a1.clearButtonIcon, padding = a1.clearButtonPadding},
    }
end

local function variantsFactory(a1)
    -- Line: 92
    -- upvalues: InputSize (val), computeProps (val), IconSize (val), BuilderIcons (val)
    local v1 = {
        container = {
            tag = "row",
            fgStyle = a1.Color.Shift.Shift_200,
            strokeStyle = a1.Color.Stroke.Emphasis,
            strokeThickness = a1.Stroke.Standard,
        },
        textBox = {tag = "text-align-x-left text-align-y-center clip content-emphasis gui-object-defaults"},
        icon = {style = a1.Color.Content.Muted},
        clearButton = {tag = "auto-xy"},
    }
    local v2 = {}
    v2[InputSize.XSmall] = (computeProps({
        containerTag = "size-full-600 gap-small",
        radius = a1.Radius.Small,
        horizontalPadding = a1.Padding.XSmall,
        typography = a1.Typography.BodySmall,
        iconSize = IconSize.XSmall,
        minContainerHeight = a1.Size.Size_600,
        clearButtonIcon = BuilderIcons.Icon.XSmall,
        clearButtonPadding = a1.Padding.XSmall,
    }))
    v2[InputSize.Small] = (computeProps({
        containerTag = "size-full-800 gap-medium",
        radius = a1.Radius.Medium,
        horizontalPadding = a1.Padding.Small,
        typography = a1.Typography.BodyMedium,
        iconSize = IconSize.XSmall,
        minContainerHeight = a1.Size.Size_800,
        clearButtonIcon = BuilderIcons.Icon.XSmall,
        clearButtonPadding = a1.Size.Size_150,
    }))
    v2[InputSize.Medium] = (computeProps({
        containerTag = "size-full-1000 gap-large",
        radius = a1.Radius.Medium,
        horizontalPadding = a1.Padding.Medium,
        typography = a1.Typography.BodyMedium,
        iconSize = IconSize.Small,
        minContainerHeight = a1.Size.Size_1000,
        clearButtonIcon = BuilderIcons.Icon.X,
        clearButtonPadding = a1.Padding.Small,
    }))
    v2[InputSize.Large] = (computeProps({
        containerTag = "size-full-1200 gap-large",
        radius = a1.Radius.Medium,
        horizontalPadding = a1.Padding.Medium,
        typography = a1.Typography.BodyLarge,
        iconSize = IconSize.Small,
        minContainerHeight = a1.Size.Size_1200,
        clearButtonIcon = BuilderIcons.Icon.X,
        clearButtonPadding = a1.Padding.Small,
    }))

    return {common = v1, sizes = v2}
end

return function(a1, a2, a3, a4, a5, a6)
    -- Line: 160
    -- upvalues: VariantsContext (val), variantsFactory (val), getInputVariantsFactory (val), InputVariant (val)
    -- upvalues: composeStyleVariant (val)
    -- types: a5: boolean?, a6: boolean?
    local v1 = VariantsContext.useVariants("TextInput", variantsFactory, a1)
    local v2 = VariantsContext.useVariants("InputField", getInputVariantsFactory, a1)
    local variants = v2.variants
    local v3 = variants[a3 or InputVariant.Standard]

    return composeStyleVariant(
        v1.common,
        v2.sizes[a2],
        v1.sizes[a2],
        if a3 == InputVariant.Utility then {} else v3,
        if not a4 then v2.defaultRadius[a2] else v2.radius[a4],
        if a5 == nil then {} else v2.focusedState[a5],
        if a6 == nil then {} else v2.errorState[a6],
        if a3 ~= InputVariant.Utility then {} else v3
    )
end