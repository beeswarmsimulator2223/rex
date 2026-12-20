-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.AvatarGroup.AvatarGroup
-- Decompile time: 4.69 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)
local Avatar = require(Foundation.Components.Avatar)
local InputSize = require(Foundation.Enums.InputSize)
local InternalAvatarGroup = require(Foundation.Components.InternalAvatarGroup)

require(Foundation.Components.Types)
require(Foundation.Enums.UserPresence)

local useTokens = require(Foundation.Providers.Style.useTokens)
local withCommonProps = require(Foundation.Utility.withCommonProps)
local withDefaults = require(Foundation.Utility.withDefaults)
local AvatarGroupType = require(Foundation.Enums.AvatarGroupType)
local usePresentationContext = require(Foundation.Providers.Style.PresentationContext).usePresentationContext
local getAvatarSize = require(Foundation.Components.Avatar.getAvatarSize)
local u57 = {
    max = (1 / 0),
    testId = "--foundation-avatar-group",
    type = AvatarGroupType.Spread,
    size = InputSize.Medium,
}

return React.memo(
    React.forwardRef(function(a1, a2)
        -- Line: 51
        -- upvalues: withDefaults (val), u57 (val), usePresentationContext (val), useTokens (val), AvatarGroupType (val)
        -- upvalues: InputSize (val), getAvatarSize (val), React (val), Avatar (val), InternalAvatarGroup (val)
        -- upvalues: withCommonProps (val)
        local u5 = withDefaults(a1, u57)
        local v1 = usePresentationContext()
        local v2 = useTokens()
        local size = u5.size
        local Size_200 = if u5.type ~= AvatarGroupType.Spread then
            if not v1.isIconSize then
                if size ~= InputSize.XSmall then
                    -v2.Size.Size_100
                else
                    -v2.Size.Size_50
            else
                if size == InputSize.Large then
                    -v2.Size.Size_50
                else
                    if size ~= InputSize.Medium then
                        -v2.Size.Size_0
                    else
                        -v2.Size.Size_50
        else
            v2.Size.Size_200
        local v3 = getAvatarSize(v2, size, v1.isIconSize)
        local backplateStyle = u5.backplateStyle or v2.Color.Surface.Surface_0
        local useCallback = React.useCallback
        local v4 = {u5.size}
        local v5 = useCallback(
            function(a1, a2) -- Line: 71; upvalues: React (upval), Avatar (upval), u5 (val)
                local userId
                local userPresence = nil

                if typeof(a1) ~= "table" then
                    userId = a1
                else
                    userPresence = a1.userPresence
                    userId = a1.userId
                end

                return React.createElement(
                    Avatar,
                    {
                        userId = userId,
                        key = a2.key,
                        backgroundStyle = a2.backgroundStyle,
                        backplateStyle = a2.backplateStyle,
                        size = u5.size,
                        userPresence = userPresence,
                        LayoutOrder = a2.LayoutOrder,
                        Position = a2.Position,
                        ZIndex = a2.ZIndex,
                        testId = a2.testId,
                    }
                )
            end,
            v4
        )
        local createElement = React.createElement
        local v6 = {ref = a2, type = u5.type, max = u5.max, resolvedSize = v3}
        local isIconSize = true

        if size ~= InputSize.XSmall then
            isIconSize = v1.isIconSize and size == InputSize.Small
        end

        v6.isEllipsedOverflow = isIconSize
        v6.gap = Size_200
        v6.backplateStyle = backplateStyle
        v6.avatars = u5.avatars
        v6.renderAvatar = v5

        return (createElement(InternalAvatarGroup, withCommonProps(u5, v6)))
    end)
)