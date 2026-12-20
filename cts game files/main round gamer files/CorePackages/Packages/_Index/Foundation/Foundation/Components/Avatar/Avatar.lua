-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.Avatar.Avatar
-- Decompile time: 4.19 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)
local Image = require(Foundation.Components.Image)
local StatusIndicator = require(Foundation.Components.StatusIndicator)

require(Foundation.Components.Types)

local View = require(Foundation.Components.View)
local mapBindable = require(Foundation.Utility.mapBindable)
local withCommonProps = require(Foundation.Utility.withCommonProps)
local withDefaults = require(Foundation.Utility.withDefaults)
local ThumbnailSize = require(Foundation.Enums.ThumbnailSize)
local ThumbnailType = require(Foundation.Enums.ThumbnailType)
local getRbxThumb = require(Foundation.Utility.getRbxThumb)
local useAvatarVariants = require(script.Parent.useAvatarVariants)
local useTokens = require(Foundation.Providers.Style.useTokens)
local usePresentationContext = require(Foundation.Providers.Style.PresentationContext).usePresentationContext
local AvatarSize = require(Foundation.Enums.AvatarSize)
local UserPresence = require(Foundation.Enums.UserPresence)
local getAvatarSize = require(script.Parent.getAvatarSize)
local u78 = {
    testId = "--foundation-avatar",
    size = AvatarSize.Medium,
    userPresence = UserPresence.None,
}

return React.memo(
    React.forwardRef(function(a1, a2)
        -- Line: 52
        -- upvalues: withDefaults (val), u78 (val), useTokens (val), usePresentationContext (val)
        -- upvalues: useAvatarVariants (val), getAvatarSize (val), React (val), View (val), withCommonProps (val)
        -- upvalues: Image (val), mapBindable (val), getRbxThumb (val), ThumbnailType (val), ThumbnailSize (val)
        -- upvalues: StatusIndicator (val)
        local u5 = withDefaults(a1, u78)
        local v1 = useTokens()
        local v2 = usePresentationContext()
        local v3 = useAvatarVariants(v1, u5.size, u5.userPresence, u5.backplateStyle, v2.isIconSize)
        local v4 = getAvatarSize(v1, u5.size, v2.isIconSize)

        return React.createElement(
            View,
            withCommonProps(
                u5,
                {
                    tag = v3.container.tag,
                    ref = a2,
                    backgroundStyle = v3.container.backgroundStyle,
                    stroke = v3.container.stroke,
                    Size = UDim2.fromOffset(v4, v4),
                }
            ),
            {
                Image = React.createElement(
                    Image,
                    {
                        Image = mapBindable(
                            u5.userId,
                            function(a1)
                                -- Line: 72
                                -- upvalues: getRbxThumb (upval), ThumbnailType (upval), ThumbnailSize (upval), u5 (val)
                                return getRbxThumb(
                                    ThumbnailType.AvatarHeadShot,
                                    a1,
                                    ThumbnailSize.Medium,
                                    {includeProfileFrame = u5.includeProfileFrame}
                                )
                            end
                        ),
                        tag = v3.avatar.tag,
                        backgroundStyle = u5.backgroundStyle,
                        testId = ("%*--image"):format(u5.testId),
                    }
                ),
                Indicator = if not v3.statusIndicator.isVisible then
                    nil
                else
                    React.createElement(
                        StatusIndicator,
                        {
                            testId = ("%*--status-indicator"):format(u5.testId),
                            variant = v3.statusIndicator.variant,
                            shape = v3.statusIndicator.shape,
                            size = v3.statusIndicator.size,
                            mask = v3.statusIndicatorMask.mask,
                            ZIndex = v3.statusIndicatorMask.ZIndex,
                            AnchorPoint = v3.statusIndicatorMask.AnchorPoint,
                            Position = v3.statusIndicatorMask.Position,
                        }
                    ),
            }
        )
    end)
)