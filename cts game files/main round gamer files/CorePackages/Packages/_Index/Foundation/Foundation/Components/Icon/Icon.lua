-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.Icon.Icon
-- Decompile time: 5.46 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)
local BuilderIcons = require(Parent.BuilderIcons)
local Font = BuilderIcons.Font
local IconVariant = BuilderIcons.IconVariant
local IconSize = require(Foundation.Enums.IconSize)
local Image = require(Foundation.Components.Image)
local Text = require(Foundation.Components.Text)
local Flags = require(Foundation.Utility.Flags)
local Logger = require(Foundation.Utility.Logger)
local devAssert = require(Foundation.Utility.devAssert)
local isBuilderIcon = require(Foundation.Utility.isBuilderIcon)
local migrateFontSize = require(script.Parent.migrateFontSize)
local migrateIconName = require(script.Parent.migrateIconName)
local useIconSize = require(Foundation.Utility.useIconSize)
local useTextSizeOffset = require(Foundation.Providers.Style.useTextSizeOffset)
local useTokens = require(Foundation.Providers.Style.useTokens)
local withCommonProps = require(Foundation.Utility.withCommonProps)
local withDefaults = require(Foundation.Utility.withDefaults)

require(Foundation.Components.Types)

local u78 = {testId = "--foundation-icon", size = IconSize.Medium, variant = IconVariant.Regular}

return React.memo(
    React.forwardRef(function(a1, a2)
        -- Line: 53
        -- upvalues: withDefaults (val), u78 (val), useTokens (val), useTextSizeOffset (val), migrateIconName (val)
        -- upvalues: useIconSize (val), isBuilderIcon (val), Flags (val), devAssert (val), migrateFontSize (val)
        -- upvalues: Logger (val), React (val), Image (val), withCommonProps (val), Text (val), Font (val)
        local v1 = withDefaults(a1, u78)
        local v2 = useTokens()
        local v3 = useTextSizeOffset()
        local v4 = migrateIconName(v1.name)
        local v5 = useIconSize(v1.size, isBuilderIcon(v1.name))
        local variant = v1.variant
        local name = v1.name
        local Offset = if typeof(v5) ~= "table" then v5.Y.Offset else nil
        local v6 = false

        if not isBuilderIcon(name) and v4 then
            if typeof(v5) ~= "table" then
                variant = v4.variant or variant
                name = v4.name
                Offset = migrateFontSize(Offset, v2)
                v6 = true
            elseif not Flags.FoundationDevOnlyPropAsserts then
                error("Binding size isn't supported when migrating a UIBlox icon, use Builder Icons directly")
            else
                devAssert(false, "Binding size isn't supported when migrating a UIBlox icon, use Builder Icons directly")
            end
        end

        local style = v1.style or v2.Color.Content.Default

        if not isBuilderIcon(name) and not v6 then
            if a1.variant ~= nil then
                Logger:warning("variant is not supported when using FoundationImages, consider using BuilderIcons")
            end

            return (React.createElement(
                Image,
                withCommonProps(
                    v1,
                    {
                        imageStyle = style,
                        Image = name,
                        Size = v5,
                        ref = a2,
                        Rotation = v1.Rotation,
                    }
                ),
                v1.children
            ))
        end

        return React.createElement(
            Text,
            withCommonProps(
                v1,
                {
                    textStyle = style,
                    Text = name,
                    fontStyle = {Font = Font[variant], FontSize = Offset},
                    TextScaled = typeof(v5) == "table",
                    Size = v5,
                    ref = a2,
                    Rotation = v1.Rotation,
                }
            ),
            {
                UITextSizeConstraint = if not (v3 > 0) or not Offset then
                    nil
                else
                    React.createElement(
                        "UITextSizeConstraint",
                        {MaxTextSize = Offset}
                    ),
                Children = React.createElement(React.Fragment, nil, v1.children),
            }
        )
    end)
)