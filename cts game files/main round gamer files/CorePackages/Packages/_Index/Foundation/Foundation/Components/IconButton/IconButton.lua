-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.IconButton.IconButton
-- Decompile time: 10.66 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local BuilderIcons = require(Parent.BuilderIcons)
local React = require(Parent.React)
local uiblox = BuilderIcons.Migration.uiblox
local InputSize = require(Foundation.Enums.InputSize)
local FillBehavior = require(Foundation.Enums.FillBehavior)

require(Foundation.Enums.IconSize)

local ButtonVariant = require(Foundation.Enums.ButtonVariant)
local ControlState = require(Foundation.Enums.ControlState)

require(Foundation.Enums.Radius)

local useTokens = require(Foundation.Providers.Style.useTokens)
local usePresentationContext = require(Foundation.Providers.Style.PresentationContext).usePresentationContext
local getIconScale = require(Foundation.Utility.getIconScale)
local iconMigrationUtils = require(Foundation.Utility.iconMigrationUtils)
local isBuilderIcon = require(Foundation.Utility.isBuilderIcon)
local useIconButtonVariants = require(script.Parent.useIconButtonVariants)
local useIconSize = require(Foundation.Utility.useIconSize)
local withCommonProps = require(Foundation.Utility.withCommonProps)
local withDefaults = require(Foundation.Utility.withDefaults)
local isMigrated = iconMigrationUtils.isMigrated
local isBuilderOrMigratedIcon = iconMigrationUtils.isBuilderOrMigratedIcon
local devAssert = require(Foundation.Utility.devAssert)
local Constants = require(Foundation.Constants)
local IconButtonIndicator = require(script.Parent.IconButtonIndicator)
local Image = require(Foundation.Components.Image)
local Text = require(Foundation.Components.Text)

require(Foundation.Components.Types)

local View = require(Foundation.Components.View)
local u108 = {
    isDisabled = false,
    isCircular = false,
    testId = "--foundation-icon-button",
    size = InputSize.Medium,
}
u108.width = UDim.new(0, 0)
u108.variant = ButtonVariant.Utility

return React.memo(
    React.forwardRef(function(a1, a2)
        -- Line: 96
        -- upvalues: withDefaults (val), u108 (val), useTokens (val), usePresentationContext (val)
        -- upvalues: isBuilderOrMigratedIcon (val), getIconScale (val), useIconButtonVariants (val), useIconSize (val)
        -- upvalues: isBuilderIcon (val), React (val), FillBehavior (val), devAssert (val), ControlState (val)
        -- upvalues: View (val), withCommonProps (val), Constants (val), Text (val), isMigrated (val), uiblox (val)
        -- upvalues: BuilderIcons (val), Image (val), IconButtonIndicator (val)
        local v1, v2, v3, v4
        local v5 = withDefaults(a1, u108)
        local u7 = useTokens()
        local v6 = usePresentationContext()
        local name = if typeof(v5.icon) ~= "table" then v5.icon else v5.icon.name
        local variant = if typeof(v5.icon) ~= "table" then nil else v5.icon.variant

        if not isBuilderOrMigratedIcon(name) then
            local v7
            v4, v7 = getIconScale(name, v5.size)
            v2 = v4
            v3 = v7
        else
            v2 = nil
            v3 = 1
        end

        v4 = useIconButtonVariants(u7, v5.size, v5.variant, if not v6 then nil else v6.colorNamespace)
        local size_2 = v4.container.size
        local u78 = if not v5.isCircular then
            UDim.new(0, v4.container.radius or u7.Radius.Large)
        else
            UDim.new(0, u7.Radius.Circle)
        local v8 = useIconSize(v5.size, isBuilderIcon(name), true)
        local v9 = {u7, u78}
        local v10 = React.useMemo(
            function() -- Line: 128; upvalues: u78 (val), u7 (val)
                return {
                    radius = u78,
                    offset = u7.Size.Size_150,
                    borderWidth = u7.Stroke.Thicker,
                }
            end,
            v9
        )
        local v11 = v5.fillBehavior == FillBehavior.Fill
        v9 = true

        if v5.width.Scale == 0 then
            v9 = v5.width.Offset ~= 0
        end

        local width = if not v11 then
            if not v9 then size_2.X else v5.width
        else
            UDim.new(1, 0)
        local v12 = true

        if v5.indicator ~= nil then
            v12 = not (v11 or v9)
        end

        devAssert(v12, "IconButton: indicator is only supported on square buttons; remove width and fillBehavior = Fill.")

        v1, v12 = React.useBinding(ControlState.Initialize)
        local createElement = React.createElement
        local v13 = {onActivated = v5.onActivated}
        v13.onStateChanged = if not v5.indicator then nil else v12
        v13.Size = UDim2.new(width, UDim.new(0, size_2.Y.Offset))
        v13.flexItem = if not v5.fillBehavior then
            nil
        else
            {
                FlexMode = if v5.fillBehavior ~= FillBehavior.Fill then
                    Enum.UIFlexMode.Shrink
                else
                    Enum.UIFlexMode.Fill,
            }
        v13.selection = {
            Selectable = if not v5.isDisabled then v5.Selectable else false,
            NextSelectionUp = v5.NextSelectionUp,
            NextSelectionDown = v5.NextSelectionDown,
            NextSelectionLeft = v5.NextSelectionLeft,
            NextSelectionRight = v5.NextSelectionRight,
        }
        v13.isDisabled = v5.isDisabled
        v13.stateLayer = v4.container.stateLayer
        v13.padding = v4.container.padding
        v13.cornerRadius = u78
        v13.backgroundStyle = v4.container.style
        v13.stroke = v4.container.stroke
        v13.cursor = v10
        v13.GroupTransparency = if not v5.isDisabled then nil else Constants.DISABLED_TRANSPARENCY
        v13.ref = a2
        local v14 = withCommonProps(v5, v13)
        local v15 = {}

        if not isBuilderOrMigratedIcon(name) then
            v13 = React.createElement(
                Image,
                {
                    tag = "position-center-center anchor-center-center",
                    Image = name,
                    Size = if not v2 then v8 else UDim2.fromOffset(v2.X, v2.Y),
                    imageStyle = v4.content.style,
                    scale = v3,
                    testId = ("%*--image"):format(v5.testId),
                }
            )
        else
            local createElement_2 = React.createElement
            local v16 = {
                tag = "position-center-center anchor-center-center",
                Text = if not isMigrated(name) then name else uiblox[name].name,
            }
            local v17 = {}
            local Font = BuilderIcons.Font
            v17.Font = Font[if not isMigrated(name) then variant or BuilderIcons.IconVariant.Regular else uiblox[name].variant]
            v17.FontSize = v8.Y.Offset
            v16.fontStyle = v17
            v16.Size = v8
            v16.textStyle = v4.content.style
            v16.testId = ("%*--icon"):format(v5.testId)
            v13 = createElement_2(Text, v16)
        end

        v15.Icon = v13
        v15.Indicator = if not v5.indicator or v5.isDisabled then
            nil
        else
            React.createElement(
                IconButtonIndicator,
                {
                    indicator = v5.indicator,
                    buttonSize = v5.size,
                    buttonVariant = v5.variant,
                    isCircular = v5.isCircular,
                    buttonHalfSize = size_2.Y.Offset / 2,
                    buttonRadius = u78.Offset,
                    controlState = v1,
                    stateLayerMode = v4.container.stateLayer.mode,
                    testId = v5.testId,
                }
            )

        return createElement(View, v14, v15)
    end)
)