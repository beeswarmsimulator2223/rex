-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.Badge.Badge
-- Decompile time: 7.28 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)
local BuilderIcons = require(Parent.BuilderIcons)
local uiblox = BuilderIcons.Migration.uiblox
local IconVariant = BuilderIcons.IconVariant
local Icon = require(Foundation.Components.Icon)
local Image = require(Foundation.Components.Image)
local Text = require(Foundation.Components.Text)

require(Foundation.Components.Types)

local View = require(Foundation.Components.View)
local getIconScale = require(Foundation.Utility.getIconScale)
local iconMigrationUtils = require(Foundation.Utility.iconMigrationUtils)
local useBadgeVariants = require(script.Parent.useBadgeVariants)
local useIconSize = require(Foundation.Utility.useIconSize)
local useTokens = require(Foundation.Providers.Style.useTokens)
local withCommonProps = require(Foundation.Utility.withCommonProps)
local withDefaults = require(Foundation.Utility.withDefaults)
local isMigrated = iconMigrationUtils.isMigrated
local isBuilderOrMigratedIcon = iconMigrationUtils.isBuilderOrMigratedIcon
local useScaledValue = require(Foundation.Utility.useScaledValue)
local BadgeVariant = require(Foundation.Enums.BadgeVariant)
local BadgeShape = require(Foundation.Enums.BadgeShape)
local BadgeSize = require(Foundation.Enums.BadgeSize)

require(Foundation.Enums.IconSize)

local IconPosition = require(Foundation.Enums.IconPosition)
local u91 = {
    testId = "--foundation-badge",
    variant = BadgeVariant.Contrast,
    shape = BadgeShape.Pill,
    size = BadgeSize.Small,
}
local u95 = {}
u95[BadgeVariant.Primary] = BadgeVariant.Contrast
u95[BadgeVariant.Secondary] = BadgeVariant.Standard
u95[BadgeVariant.Neutral] = BadgeVariant.Standard

return React.memo(
    React.forwardRef(function(a1, a2)
        -- Line: 76
        -- upvalues: withDefaults (val), u91 (val), u95 (val), useScaledValue (val), useTokens (val), React (val)
        -- upvalues: IconPosition (val), useBadgeVariants (val), useIconSize (val), isBuilderOrMigratedIcon (val)
        -- upvalues: Icon (val), isMigrated (val), uiblox (val), IconVariant (val), getIconScale (val), View (val)
        -- upvalues: Image (val), withCommonProps (val), Text (val)
        local u5 = withDefaults(a1, u91)
        local variant = u95[u5.variant] or u5.variant
        local v1 = useScaledValue(200)
        local v2 = useTokens()
        local useMemo = React.useMemo
        local v3 = {u5.icon}
        local v4 = useMemo(
            function() -- Line: 83; upvalues: u5 (val), IconPosition (upval)
                if typeof(u5.icon) == "string" then
                    return {name = u5.icon, position = IconPosition.Left}
                end

                return u5.icon
            end,
            v3
        )
        local v5 = false

        if u5.text ~= nil then
            v5 = #u5.text > 0
        end

        v3 = useBadgeVariants(v2, variant, u5.shape, u5.size, if not v4 then nil else v4.position)
        local size_2 = v3.icon.size
        local v6 = useIconSize(size_2, true)
        local v7 = nil

        if v4 ~= nil then
            local v8 = if v4.position ~= IconPosition.Left then 3 else 1

            if not isBuilderOrMigratedIcon(v4.name) then
                local v9, v10 = getIconScale(v4.name, size_2)

                if v9 then
                    v7 = React.createElement(
                        View,
                        {Size = v6},
                        React.createElement(
                            Image,
                            {
                                Image = v4.name,
                                Size = UDim2.fromOffset(v9.X, v9.Y),
                                imageStyle = v3.icon.style,
                                scale = v10,
                                AnchorPoint = Vector2.new(0.5, 0.5),
                                Position = UDim2.fromScale(0.5, 0.5),
                                LayoutOrder = v8,
                                testId = ("%*--icon"):format(u5.testId),
                            }
                        )
                    )
                end
            else
                local createElement = React.createElement
                local v11 = {}
                local name = if not isMigrated(v4.name) then
                    v4.name
                else
                    uiblox[v4.name].name
                v11.name = name
                local variant_2 = if not isMigrated(v4.name) then
                    v4.variant or IconVariant.Filled
                else
                    uiblox[v4.name].variant
                v11.variant = variant_2
                v11.size = size_2
                v11.style = v3.icon.style
                v11.LayoutOrder = v8
                v11.testId = ("%*--icon"):format(u5.testId)
                v7 = createElement(Icon, v11)
            end
        end

        return React.createElement(
            View,
            withCommonProps(
                u5,
                {
                    backgroundStyle = v3.container.backgroundStyle,
                    stroke = v3.container.stroke,
                    tag = v3.container.tag,
                    ref = a2,
                }
            ),
            {
                Icon = v7,
                Text = if not v5 then
                    nil
                else
                    React.createElement(
                        Text,
                        {
                            RichText = true,
                            LayoutOrder = 2,
                            Text = u5.text,
                            textStyle = v3.content.style,
                            tag = v3.text.tag,
                            testId = ("%*--text"):format(u5.testId),
                            sizeConstraint = {MaxSize = Vector2.new(v1, (1 / 0))},
                        }
                    ),
            }
        )
    end)
)