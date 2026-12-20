-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.Card.Card
-- Decompile time: 11.39 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)
local AccessoryType = require(Foundation.Enums.AccessoryType)
local CardDensity = require(Foundation.Enums.CardDensity)

require(Foundation.Enums.CardHeaderSize)

local CardHeight = require(Foundation.Enums.CardHeight)
local CardMediaPlacement = require(Foundation.Enums.CardMediaPlacement)
local CardVariant = require(Foundation.Enums.CardVariant)
local ControlState = require(Foundation.Enums.ControlState)
local CardActions = require(script.Parent.Subcomponents.CardActions)
local CardHeader = require(script.Parent.Subcomponents.CardHeader)
local CardMedia = require(script.Parent.Subcomponents.CardMedia)

require(script.Parent.Types)
require(Foundation.Components.Types)

local View = require(Foundation.Components.View)
local cardMediaLayout = require(script.Parent.cardMediaLayout)
local constants = require(script.Parent.constants)
local useCardBody = require(script.Parent.useCardBody)
local useCardVariants = require(script.Parent.useCardVariants)
local useTokens = require(Foundation.Providers.Style.useTokens)
local withCommonProps = require(Foundation.Utility.withCommonProps)
local withDefaults = require(Foundation.Utility.withDefaults)
local u101 = {
    testId = "--foundation-card",
    variant = CardVariant.Standard,
    density = CardDensity.Default,
    height = CardHeight.Fit,
}

local function isEmpty(a1) -- Line: 85; types: a1: string?
    local v1 = true

    if a1 ~= nil then
        v1 = #a1 == 0
    end

    return v1
end

local function resolveBadge(a1) -- Line: 89; upvalues: AccessoryType (val)
    local v1 = if typeof(a1) ~= "string" then a1 else {type = AccessoryType.Badge, text = a1}

    if v1 == nil then
        return nil
    end

    local text = v1.text
    local v2 = true

    if text ~= nil then
        v2 = #text == 0
    end

    if v2 then
        local icon = v1.icon
        v2 = true

        if icon ~= nil then
            v2 = #icon == 0
        end

        if v2 then
            return nil
        end
    end

    return v1
end

return React.memo(
    React.forwardRef(function(a1, a2)
        -- Line: 99
        -- upvalues: withDefaults (val), u101 (val), useTokens (val), constants (val), resolveBadge (val)
        -- upvalues: cardMediaLayout (val), CardMediaPlacement (val), CardHeight (val), useCardVariants (val)
        -- upvalues: React (val), ControlState (val), useCardBody (val), CardActions (val), CardMedia (val), View (val)
        -- upvalues: withCommonProps (val), CardHeader (val)
        local v1 = withDefaults(a1, u101)
        local v2 = useTokens()
        local headerSize = v1.headerSize or constants.DEFAULT_HEADER_SIZES[v1.density]
        local v3 = resolveBadge(v1.badge)
        local v4 = true

        if v1.title == nil then
            v4 = true

            if v1.description == nil then
                v4 = v3 ~= nil
            end
        end

        local v5 = cardMediaLayout.resolve(v1.media)
        local v6 = false

        if v5 ~= nil then
            v6 = v5.placement == CardMediaPlacement.End
        end

        local v7 = false

        if v5 ~= nil then
            v7 = v5.placement == CardMediaPlacement.Background
        end

        local v8 = true

        if v1.onOverflow == nil then
            v8 = v1.onClose ~= nil
        end

        local v9 = v4 and not v6
        local v10 = v1.height == CardHeight.Fill
        local v11 = useCardVariants(v2, v1.variant, v1.density, headerSize, v1.height, v5, v9)
        local v12, u98 = React.useState(0)
        local v13, v14 = React.useBinding(ControlState.Initialize)
        local v15 = v7 and v1.onActivated ~= nil
        local v16 = useCardBody(v7, cardMediaLayout.needsMeasuredHeight(v5))
        local v17 = React.useCallback(
            function(a1) -- Line: 120; upvalues: u98 (val); types: a1: userdata
                u98(a1.AbsoluteSize.Y)
            end,
            {}
        )
        local v18 = if not v8 then
            nil
        else
            React.createElement(
                CardActions,
                {
                    testId = v1.testId,
                    variantProps = v11,
                    onOverflow = v1.onOverflow,
                    onClose = v1.onClose,
                    overflowRef = v1.overflowRef,
                    isOverMedia = v6 or v7,
                    isInline = v9,
                }
            )
        local v19 = cardMediaLayout.getBottomHeight(v5, v16.width)
        local v20 = v12 + v19
        local v21 = if not v5 then
            nil
        else
            React.createElement(
                CardMedia,
                {
                    image = v5.image,
                    width = cardMediaLayout.getSideMediaWidth(v5, v16.width / v16.scale, v16.height / v16.scale),
                    placement = v5.placement,
                    bodyAbsoluteSize = v16.bodyAbsoluteSize,
                    scrimType = v5.scrimType,
                    controlState = if not v15 then nil else v13,
                    isFillHeight = v10,
                    bottomHeight = v19,
                    tag = v11.media.tag,
                    testId = v1.testId,
                }
            )
        local createElement_3 = React.createElement
        local v22 = withCommonProps(
            v1,
            {
                tag = v11.container.tag,
                sizeConstraint = if not v10 then nil else {MinSize = Vector2.new(0, v20)},
                onActivated = v1.onActivated,
                onStateChanged = if not v15 then nil else v14,
                ref = a2,
            }
        )
        local v23 = {}
        local createElement_4 = React.createElement
        local v24 = {
            tag = v11.body.tag,
            ref = v16.sizeProps.ref,
            onAbsoluteSizeChanged = v16.sizeProps.onAbsoluteSizeChanged,
        }
        local v25 = {}
        local createElement_5 = React.createElement
        local v26 = {LayoutOrder = 1, tag = v11.content.tag, onAbsoluteSizeChanged = v17}
        local v27 = {
            Header = if not v4 then
                nil
            else
                React.createElement(
                    CardHeader,
                    {
                        testId = v1.testId,
                        headerSize = headerSize,
                        badge = v3,
                        eyebrow = v1.eyebrow,
                        icon = v1.icon,
                        title = v1.title,
                        description = v1.description,
                        descriptionLineClamp = if not v1.lineClamp then nil else v1.lineClamp.description,
                        actions = if not v9 then nil else v18,
                    }
                ),
        }
        v27.Children = if not v1.children then
            nil
        else
            React.createElement(
                View,
                {
                    LayoutOrder = 2,
                    tag = v11.children.tag,
                    testId = ("%*--content"):format(v1.testId),
                },
                v1.children
            )
        v25.Content = createElement_5(View, v26, v27)
        v25.Media = if not v7 then v21 else nil
        v23.Body = createElement_4(View, v24, v25)
        v23.ImmersiveBackground = if not v7 then nil else v21
        v23.Actions = if not v9 then v18 else nil

        return createElement_3(View, v22, v23)
    end)
)