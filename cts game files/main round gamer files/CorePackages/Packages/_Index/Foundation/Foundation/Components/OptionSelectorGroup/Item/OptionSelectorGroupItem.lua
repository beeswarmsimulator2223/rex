-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.OptionSelectorGroup.Item.OptionSelectorGroupItem
-- Decompile time: 10.65 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)
local useMotion = (require(Parent.Motion)).useMotion
local Components = Foundation.Components
local Icon = require(Components.Icon)
local Image = require(Components.Image)
local Text = require(Components.Text)

require(Components.Types)

local View = require(Components.View)
local Constants = require(Foundation.Constants)
local escapeRichText = require(Foundation.Utility.escapeRichText)
local iconMigrationUtils = require(Foundation.Utility.iconMigrationUtils)
local isBuilderOrMigratedIcon = iconMigrationUtils.isBuilderOrMigratedIcon
local normalizeIconName = iconMigrationUtils.normalizeIconName
local useTokens = require(Foundation.Providers.Style.useTokens)
local withCommonProps = require(Foundation.Utility.withCommonProps)
local withDefaults = require(Foundation.Utility.withDefaults)
local useOptionSelectorGroupItemMotionStates = require(script.Parent.useOptionSelectorGroupItemMotionStates)
local useOptionSelectorGroupItemVariants = require(script.Parent.useOptionSelectorGroupItemVariants)
local FillBehavior = require(Foundation.Enums.FillBehavior)

require(Foundation.Enums.IconSize)

local InputSize = require(Foundation.Enums.InputSize)
local OptionSelectorGroupSize = require(Foundation.Enums.OptionSelectorGroupSize)
local Orientation = require(Foundation.Enums.Orientation)
local useOptionSelectorGroup = require(script.Parent.Parent.useOptionSelectorGroup)

local function getTransparency(a1, a2) -- Line: 45; types: a1: number?
    return a2:map(function(a1_2) -- Line: 49; upvalues: a1 (val)
        if a1 ~= nil then
            return a1 + (1 - a1) * a1_2
        end

        return a1_2
    end)
end

local function getTextStyle(a1, a2, a3) -- Line: 57; upvalues: React (val); types: a3: userdata
    return (React.joinBindings({a1, a2})):map(function(a1) -- Line: 62; upvalues: a3 (val)
        return {Color3 = a3, Transparency = a1[2]}
    end)
end

local function renderIcon(a1)
    -- Line: 71
    -- upvalues: isBuilderOrMigratedIcon (val), React (val), Image (val), normalizeIconName (val), Icon (val)
    -- types: a1: table
    if not a1.icon then
        return nil
    end

    if not isBuilderOrMigratedIcon(a1.icon) then
        local iconExtent = a1.iconExtent
        return React.createElement(
            Image,
            {
                Image = a1.icon,
                Size = UDim2.fromOffset(iconExtent, iconExtent),
                imageStyle = a1.transparency:map(function(a1_2) -- Line: 88; upvalues: a1 (val)
                    return {Color3 = a1.contentColor, Transparency = a1_2}
                end),
                LayoutOrder = a1.layoutOrder,
                testId = ("%*--icon"):format(a1.testId),
            }
        )
    end

    local v1 = normalizeIconName(a1.icon)
    local v2 = {
        name = v1.name,
        size = a1.iconSize,
        style = a1.transparency:map(function(a1_2) -- Line: 104; upvalues: a1 (val)
            return {Color3 = a1.contentColor, Transparency = a1_2}
        end),
        LayoutOrder = a1.layoutOrder,
        testId = ("%*--icon"):format(a1.testId),
    }

    if v1.variant then
        v2.variant = v1.variant
    end

    return React.createElement(Icon, v2)
end

local u94 = {isDisabled = false, size = InputSize.Medium}
u94.width = UDim.new(0, 0)

return React.memo(
    React.forwardRef(function(a1, a2)
        -- Line: 150
        -- upvalues: withDefaults (val), u94 (val), useOptionSelectorGroup (val), InputSize (val)
        -- upvalues: OptionSelectorGroupSize (val), Orientation (val), FillBehavior (val), useTokens (val)
        -- upvalues: useOptionSelectorGroupItemVariants (val), useOptionSelectorGroupItemMotionStates (val)
        -- upvalues: Constants (val), useMotion (val), React (val), renderIcon (val), View (val), Text (val)
        -- upvalues: escapeRichText (val), getTextStyle (val), withCommonProps (val)
        local u5 = withDefaults(a1, u94)
        local u7 = useOptionSelectorGroup()
        local v1 = u7.value == u5.value
        local size = if u7.size == nil then
            if u5.size ~= InputSize.Large then
                u5.size
            else
                OptionSelectorGroupSize.Medium
        else
            u7.size
        local Horizontal = if u7.orientation ~= Orientation.Vertical then
            Orientation.Vertical
        else
            Orientation.Horizontal
        local fillBehavior = if u7.fillBehavior == nil then u5.fillBehavior else u7.fillBehavior
        local Fill = if Horizontal ~= Orientation.Horizontal then
            fillBehavior or FillBehavior.Fit
        else
            FillBehavior.Fill
        local v2 = false

        if Horizontal == Orientation.Vertical then
            v2 = Fill == FillBehavior.Fit
        end

        local v3 = if not v2 then UDim2.fromScale(1, 0) else nil
        local u62 = useTokens()
        local u86 = useOptionSelectorGroupItemVariants(u62, size, Horizontal, Fill, v1)
        local Color3 = u86.content.Color3
        local Color3_2 = if not u86.supportingContent then
            Color3
        else
            u86.supportingContent.Color3
        local stroke = u86.container.stroke
        local u100 = useOptionSelectorGroupItemMotionStates(0, Constants.DISABLED_TRANSPARENCY)
        local v4, u104 = useMotion(u100.Default)
        local v5 = useMotion(u100.Default)
        local useEffect = React.useEffect
        local v6 = {u5.isDisabled}

        useEffect(
            function() -- Line: 195; upvalues: u5 (val), u104 (val), u100 (val)
                if u5.isDisabled then
                    u104(u100.Disabled)
                    return
                end

                u104(u100.Default)
            end,
            v6
        )

        local useCallback = React.useCallback
        v6 = {u5.isDisabled, u5.value, u7.onValueChanged, u7.value}
        local v7 = useCallback(
            function() -- Line: 204; upvalues: u7 (val), u5 (val)
                u7.onValueChanged(if u7.value ~= u5.value then u5.value else nil)
            end,
            v6
        )
        u5.testId = ("%*--item-%*"):format(u7.testId, u5.value)
        local useMemo = React.useMemo
        local v8 = {u62, u86.container.radius}
        local v9 = useMemo(
            function() -- Line: 214; upvalues: u86 (val), u62 (val)
                return {
                    radius = UDim.new(0, u86.container.radius),
                    offset = u62.Size.Size_200,
                    borderWidth = u62.Stroke.Thicker,
                }
            end,
            v8
        )
        v6 = {
            Icon = renderIcon({
                layoutOrder = 1,
                icon = u5.icon,
                iconExtent = u86.icon.extent,
                iconSize = u86.icon.size,
                contentColor = Color3,
                transparency = v4.transparency,
                testId = u5.testId,
            }),
            Text = React.createElement(
                View,
                {
                    LayoutOrder = 2,
                    tag = u86.textContainer.tag,
                    testId = ("%*--body"):format(u5.testId),
                },
                {
                    Label = React.createElement(
                        Text,
                        {
                            TextWrapped = true,
                            RichText = true,
                            LayoutOrder = 1,
                            Text = escapeRichText(u5.label or u5.value),
                            TextXAlignment = Enum.TextXAlignment.Left,
                            tag = u86.label.tag,
                            textStyle = getTextStyle(v5.textTransparency, v4.transparency, Color3),
                            testId = ("%*--label"):format(u5.testId),
                        }
                    ),
                    Metadata = if not u5.metadata then
                        nil
                    else
                        React.createElement(
                            Text,
                            {
                                TextWrapped = true,
                                RichText = true,
                                LayoutOrder = 2,
                                Text = escapeRichText(u5.metadata),
                                TextTruncate = Enum.TextTruncate.None,
                                TextXAlignment = Enum.TextXAlignment.Left,
                                tag = u86.metadata.tag,
                                textStyle = getTextStyle(v5.textTransparency, v4.transparency, Color3_2),
                                testId = ("%*--metadata"):format(u5.testId),
                            }
                        ),
                    Description = if not u5.description then
                        nil
                    else
                        React.createElement(
                            Text,
                            {
                                TextWrapped = true,
                                RichText = true,
                                LayoutOrder = 3,
                                Text = escapeRichText(u5.description),
                                TextXAlignment = Enum.TextXAlignment.Left,
                                tag = u86.description.tag,
                                textStyle = getTextStyle(v5.textTransparency, v4.transparency, Color3_2),
                                testId = ("%*--description"):format(u5.testId),
                            }
                        ),
                }
            ),
        }
        local createElement_5 = React.createElement
        local v10 = {}
        local v11 = {Color = stroke.Color3}
        local Transparency = stroke.Transparency
        v11.Transparency = v4.transparency:map(function(a1) -- Line: 49; upvalues: Transparency (val)
            if Transparency ~= nil then
                return Transparency + (1 - Transparency) * a1
            end

            return a1
        end)
        v10.stroke = v11
        v10.Size = v3
        v10.padding = u86.container.padding
        v10.selection = {Selectable = if not u5.isDisabled then u7.Selectable else false}
        v10.cursor = v9
        v10.onActivated = v7
        v10.isDisabled = u5.isDisabled
        v10.tag = u86.container.tag
        v10.ref = a2

        return createElement_5(
            View,
            withCommonProps(u5, v10),
            {
                ItemInner = React.createElement(
                    View,
                    {
                        tag = u86.itemInner.tag,
                        Size = v3,
                        testId = ("%*--content"):format(u5.testId),
                    },
                    v6
                ),
            }
        )
    end)
)