-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.InternalAvatarGroup.InternalAvatarGroup
-- Decompile time: 4.98 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local BuilderIcons = require(Parent.BuilderIcons)
local React = require(Parent.React)
local ReactIs = require(Parent.ReactIs)
local Icon = BuilderIcons.Icon
local ColorNamespace = require(Foundation.Enums.ColorNamespace)
local Icon_2 = require(Foundation.Components.Icon)
local IconSize = require(Foundation.Enums.IconSize)
local Text = require(Foundation.Components.Text)

require(Foundation.Components.Types)

local View = require(Foundation.Components.View)
local useTokens = require(Foundation.Providers.Style.useTokens)
local withCommonProps = require(Foundation.Utility.withCommonProps)
local withDefaults = require(Foundation.Utility.withDefaults)
local AvatarGroupType = require(Foundation.Enums.AvatarGroupType)

require(Foundation.Enums.UserPresence)

local usePresentationContext = require(Foundation.Providers.Style.PresentationContext).usePresentationContext
local getBindableValue = require(Foundation.Utility.getBindableValue)
local useCumulativeBackground = require(Foundation.Utility.useCumulativeBackground)
local u75 = {
    isEllipsedOverflow = false,
    max = (1 / 0),
    testId = "--foundation-avatar-group",
    type = AvatarGroupType.Spread,
}

local function AvatarOverflow(a1)
    -- Line: 61
    -- upvalues: useTokens (val), usePresentationContext (val), useCumulativeBackground (val), ColorNamespace (val)
    -- upvalues: React (val), View (val), withCommonProps (val), Icon_2 (val), Icon (val), IconSize (val), Text (val)
    local v1 = useTokens()
    local v2 = usePresentationContext()
    local v3 = useCumulativeBackground(a1.backplateStyle, a1.backgroundStyle)
    local v4 = if not a1.isEllipsed then "text-caption-medium" else "text-caption-small"
    local colorNamespace = v2.colorNamespace or ColorNamespace.Color
    local Emphasis = v1[colorNamespace].Content.Emphasis

    return React.createElement(
        View,
        withCommonProps(
            a1,
            {
                tag = "row align-x-center align-y-center radius-circle",
                Size = a1.Size,
                backgroundStyle = v3,
            }
        ),
        if not a1.isEllipsed then
            React.createElement(
                Text,
                {
                    Text = ("+%*"):format(a1.count),
                    tag = ("auto-xy text-align-x-center %*"):format(v4),
                    textStyle = Emphasis,
                    testId = ("%*--text"):format(a1.testId),
                }
            )
        else
            React.createElement(
                Icon_2,
                {
                    name = Icon.ThreeDotsHorizontal,
                    size = IconSize.XSmall,
                    style = Emphasis,
                    testId = ("%*--ellipses"):format(a1.testId),
                }
            )
    )
end

return React.memo(
    React.forwardRef(function(a1, a2)
        -- Line: 96
        -- upvalues: withDefaults (val), u75 (val), useTokens (val), usePresentationContext (val), ColorNamespace (val)
        -- upvalues: ReactIs (val), getBindableValue (val), React (val), AvatarOverflow (val), View (val)
        -- upvalues: withCommonProps (val)
        local createElement, renderAvatar, v1, v2, v3, v4
        local v5 = withDefaults(a1, u75)
        local v6 = useTokens()
        local colorNamespace = usePresentationContext().colorNamespace or ColorNamespace.Color
        local Shift_300 = v6[colorNamespace].Shift.Shift_300
        local backplateStyle = v5.backplateStyle or v6.Color.Surface.Surface_0
        local resolvedSize = v5.resolvedSize
        local v7 = resolvedSize + v5.gap
        local v8 = {}
        local v9 = nil
        local v10 = nil

        for i, j in v5.avatars, v9, v10 do
            v1 = tostring((getBindableValue(if ReactIs.isBinding(j) then j else if typeof(j) ~= "number" then if typeof(j) ~= "table" then j else j.userId else j)))
            v2 = UDim2.fromOffset(v7 * (i - 1), 0)
            v3 = #v5.avatars - (i - 1)

            if v5.max < i then
                createElement = React.createElement
                v4 = {
                    key = "overflow",
                    count = #v5.avatars - v5.max,
                    isEllipsed = v5.isEllipsedOverflow,
                    Size = UDim2.fromOffset(resolvedSize, resolvedSize),
                    LayoutOrder = i,
                    Position = v2,
                    ZIndex = v3,
                    backgroundStyle = Shift_300,
                    backplateStyle = backplateStyle,
                    testId = ("%*--avatar-overflow"):format(v5.testId),
                }
                v8[i] = (createElement(AvatarOverflow, v4))
                break
            end

            renderAvatar = v5.renderAvatar
            v4 = {
                key = v1,
                LayoutOrder = i,
                Position = v2,
                ZIndex = v3,
                testId = ("%*--avatar-%*"):format(v5.testId, v1),
                backgroundStyle = Shift_300,
                backplateStyle = backplateStyle,
            }
            v8[i] = (renderAvatar(j, v4))
        end

        return React.createElement(
            View,
            withCommonProps(
                v5,
                {tag = "auto-xy", ref = a2}
            ),
            v8
        )
    end)
)