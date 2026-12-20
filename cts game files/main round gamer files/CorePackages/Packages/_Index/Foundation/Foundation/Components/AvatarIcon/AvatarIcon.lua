-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.AvatarIcon.AvatarIcon
-- Decompile time: 2.96 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)
local Image = require(Foundation.Components.Image)

require(Foundation.Components.Types)

local View = require(Foundation.Components.View)
local mapBindable = require(Foundation.Utility.mapBindable)
local withCommonProps = require(Foundation.Utility.withCommonProps)
local withDefaults = require(Foundation.Utility.withDefaults)
local ThumbnailSize = require(Foundation.Enums.ThumbnailSize)
local ThumbnailType = require(Foundation.Enums.ThumbnailType)
local getRbxThumb = require(Foundation.Utility.getRbxThumb)
local AvatarIconSize = require(Foundation.Enums.AvatarIconSize)
local useAvatarIconVariants = require(script.Parent.useAvatarIconVariants)
local useTokens = require(Foundation.Providers.Style.useTokens)
local u59 = {testId = "--foundation-avatar-icon", size = AvatarIconSize.Medium}

return React.memo(
    React.forwardRef(function(a1, a2)
        -- Line: 41
        -- upvalues: withDefaults (val), u59 (val), useTokens (val), useAvatarIconVariants (val), React (val)
        -- upvalues: View (val), withCommonProps (val), Image (val), mapBindable (val), getRbxThumb (val)
        -- upvalues: ThumbnailType (val), ThumbnailSize (val)
        local v1 = withDefaults(a1, u59)
        local v2 = useAvatarIconVariants(useTokens(), v1.size, v1.backplateStyle)

        return React.createElement(
            View,
            withCommonProps(
                v1,
                {
                    tag = v2.container.tag,
                    ref = a2,
                    stroke = v2.container.stroke,
                    backgroundStyle = v1.backplateStyle,
                    Size = UDim2.fromOffset(v2.container.size, v2.container.size),
                }
            ),
            {
                Image = React.createElement(
                    Image,
                    {
                        Image = mapBindable(
                            v1.userId,
                            function(a1)
                                -- Line: 58
                                -- upvalues: getRbxThumb (upval), ThumbnailType (upval), ThumbnailSize (upval)
                                return getRbxThumb(ThumbnailType.AvatarHeadShot, a1, ThumbnailSize.Medium)
                            end
                        ),
                        tag = v2.avatar.tag,
                        backgroundStyle = v1.backgroundStyle,
                    }
                ),
            }
        )
    end)
)