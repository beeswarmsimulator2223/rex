-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.Dialog.HeroMedia.DialogHeroMedia
-- Decompile time: 2.69 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)
local Constants = require(Foundation.Constants)
local Image = require(Foundation.Components.Image)

require(Foundation.Components.Types)

local View = require(Foundation.Components.View)
require(Foundation.Enums.DialogSize)

local useDialog = require(script.Parent.Parent.useDialog)
local withDefaults = require(Foundation.Utility.withDefaults)
local useDialogVariants = require(script.Parent.Parent.useDialogVariants).useDialogVariants
local u45 = {}
u45.height = UDim.new(1, 0)

return function(a1)
    -- Line: 42
    -- upvalues: withDefaults (val), u45 (val), useDialog (val), useDialogVariants (val), React (val), View (val)
    -- upvalues: Constants (val), Image (val)
    -- types: a1: table
    local v1 = withDefaults(a1, u45)
    local u6 = useDialog()
    local v2 = useDialogVariants()

    React.useEffect(
        function() -- Line: 48; upvalues: u6 (val)
            u6.setHasHeroMedia(true)
            return function() -- Line: 51; upvalues: u6 (upval)
                u6.setHasHeroMedia(false)
            end
        end,
        {}
    )

    local offsetX = v2.heroMedia.offsetX

    return React.createElement(
        View,
        {
            tag = v2.heroMediaWrapper.tag,
            LayoutOrder = Constants.MIN_LAYOUT_ORDER,
            testId = ("%*--hero-media"):format(u6.testId),
        },
        {
            Image = React.createElement(
                Image,
                {
                    Image = v1.media,
                    imageStyle = v1.mediaStyle,
                    backgroundStyle = v1.backgroundStyle,
                    tag = v2.heroMedia.tag,
                    aspectRatio = v1.aspectRatio,
                    ScaleType = v1.scaleType,
                    testId = ("%*--hero-media-image"):format(u6.testId),
                    Position = UDim2.fromOffset(-offsetX, 0),
                    Size = UDim2.new(1, offsetX * 2, v1.height.Scale, v1.height.Offset),
                }
            ),
        }
    )
end