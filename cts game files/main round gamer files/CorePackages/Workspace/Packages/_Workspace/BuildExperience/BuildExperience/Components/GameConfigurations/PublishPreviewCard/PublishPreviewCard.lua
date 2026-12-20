-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.GameConfigurations.PublishPreviewCard.PublishPreviewCard
-- Decompile time: 4.26 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)

require(BuildExperience.Chat.chatTypes)

local PublishExperienceTitle = require(script.Parent.PublishExperienceTitle)
local Image = Foundation.Image
local View = Foundation.View
local useTokens = Foundation.Hooks.useTokens
local u30 = game:DefineFastInt("BuildPublishPreviewCardMaxWidth", 560)
local u49 = NumberSequence.new({
    NumberSequenceKeypoint.new(0, 1),
    NumberSequenceKeypoint.new(0.499, 1),
    NumberSequenceKeypoint.new(0.5, 0),
    (NumberSequenceKeypoint.new(1, 0)),
})

local function getMediaUrl(a1) -- Line: 33
    if a1.placeId ~= nil then
        return (("rbxthumb://type=GameThumbnail&id=%*&w=768&h=432"):format(a1.placeId))
    end

    return a1.gameIcon or ("rbxthumb://type=GameIcon&id=%*&w=150&h=150"):format(a1.universeId)
end

return function(a1)
    -- Line: 41
    -- upvalues: useTokens (val), React (val), View (val), u30 (val), Image (val), u49 (val)
    -- upvalues: PublishExperienceTitle (val)
    -- types: a1: table
    local v1 = useTokens()
    local v2 = a1.testId or "publish-preview-card"
    local target = a1.target
    local gameIcon = if target.placeId == nil then
        target.gameIcon or ("rbxthumb://type=GameIcon&id=%*&w=150&h=150"):format(target.universeId)
    else
        ("rbxthumb://type=GameThumbnail&id=%*&w=768&h=432"):format(target.placeId)

    return React.createElement(
        View,
        {
            tag = "col align-x-center size-full-0 auto-y padding-y-xsmall",
            LayoutOrder = a1.layoutOrder,
            testId = v2,
        },
        {
            Card = React.createElement(
                View,
                {
                    tag = "col size-full-0 auto-y stroke-standard stroke-default radius-large clip bg-surface-100",
                    sizeConstraint = {MaxSize = Vector2.new(u30, (1 / 0))},
                    testId = ("%*-card"):format(v2),
                },
                {
                    Media = React.createElement(
                        View,
                        {
                            LayoutOrder = 1,
                            ClipsDescendants = true,
                            tag = "size-full-full auto-y aspect-16-9 bg-surface-200",
                        },
                        {
                            RoundedCornerImage = React.createElement(
                                Image,
                                {
                                    ZIndex = 1,
                                    tag = "size-full",
                                    Image = gameIcon,
                                    ScaleType = Enum.ScaleType.Fit,
                                    cornerRadius = UDim.new(0, v1.Radius.Medium),
                                    testId = ("%*-media"):format(v2),
                                }
                            ),
                            SquareCornerImage = React.createElement(
                                Image,
                                {
                                    ZIndex = 2,
                                    tag = "size-full",
                                    Image = gameIcon,
                                    ScaleType = Enum.ScaleType.Fit,
                                    testId = ("%*-media-bottom"):format(v2),
                                },
                                {
                                    BottomHalfMask = React.createElement(
                                        "UIGradient",
                                        {Rotation = 90, Transparency = u49}
                                    ),
                                }
                            ),
                        }
                    ),
                    Content = React.createElement(
                        View,
                        {LayoutOrder = 2, tag = "col size-full-0 auto-y padding-large"},
                        {
                            Title = React.createElement(
                                PublishExperienceTitle,
                                {
                                    layoutOrder = 1,
                                    target = target,
                                    isCreatorVerified = a1.isCreatorVerified,
                                    testId = ("%*-title"):format(v2),
                                }
                            ),
                        }
                    ),
                }
            ),
        }
    )
end