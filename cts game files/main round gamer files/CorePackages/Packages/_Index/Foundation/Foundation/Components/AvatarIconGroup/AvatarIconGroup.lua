-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.AvatarIconGroup.AvatarIconGroup
-- Decompile time: 3.09 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)
local AvatarIcon = require(Foundation.Components.AvatarIcon)
local InternalAvatarGroup = require(Foundation.Components.InternalAvatarGroup)

require(Foundation.Components.Types)

local useTokens = require(Foundation.Providers.Style.useTokens)
local withCommonProps = require(Foundation.Utility.withCommonProps)
local withDefaults = require(Foundation.Utility.withDefaults)
local AvatarIconSize = require(Foundation.Enums.AvatarIconSize)
local AvatarGroupType = require(Foundation.Enums.AvatarGroupType)
local useAvatarIconVariants = require(Foundation.Components.AvatarIcon.useAvatarIconVariants)

local function renderAvatarIcon(a1, a2, a3) -- Line: 33; upvalues: React (val), AvatarIcon (val)
    return React.createElement(
        AvatarIcon,
        {
            userId = a1,
            key = a2.key,
            backgroundStyle = a2.backgroundStyle,
            backplateStyle = a2.backplateStyle,
            size = a3,
            LayoutOrder = a2.LayoutOrder,
            Position = a2.Position,
            ZIndex = a2.ZIndex,
            testId = a2.testId,
        }
    )
end

local u48 = {
    max = (1 / 0),
    testId = "--foundation-avatar-icon-group",
    type = AvatarGroupType.Spread,
    size = AvatarIconSize.Medium,
}

return React.memo(
    React.forwardRef(function(a1, a2)
        -- Line: 58
        -- upvalues: withDefaults (val), u48 (val), useTokens (val), useAvatarIconVariants (val), AvatarGroupType (val)
        -- upvalues: AvatarIconSize (val), React (val), InternalAvatarGroup (val), withCommonProps (val)
        -- upvalues: renderAvatarIcon (val)
        local u5 = withDefaults(a1, u48)
        local v1 = useTokens()
        local size = useAvatarIconVariants(v1, u5.size).container.size
        local size_2 = u5.size

        return React.createElement(
            InternalAvatarGroup,
            withCommonProps(
                u5,
                {
                    isEllipsedOverflow = true,
                    ref = a2,
                    type = u5.type,
                    max = u5.max,
                    resolvedSize = size,
                    gap = if u5.type ~= AvatarGroupType.Spread then
                        if size_2 == AvatarIconSize.Large then
                            -v1.Size.Size_50
                        else
                            if size_2 ~= AvatarIconSize.Medium then
                                -v1.Size.Size_0
                            else
                                -v1.Size.Size_50
                    else
                        v1.Size.Size_200,
                    backplateStyle = u5.backplateStyle,
                    avatars = u5.avatars,
                    renderAvatar = function(a1, a2) -- Line: 83; upvalues: renderAvatarIcon (upval), u5 (val)
                        return renderAvatarIcon(a1, a2, u5.size)
                    end,
                }
            )
        )
    end)
)