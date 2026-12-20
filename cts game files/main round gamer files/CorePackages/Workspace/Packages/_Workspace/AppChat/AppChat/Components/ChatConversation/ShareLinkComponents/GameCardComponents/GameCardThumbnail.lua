-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatConversation.ShareLinkComponents.GameCardComponents.GameCardThumbnail
-- Decompile time: 5.40 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local React = require(Parent.React)
local Cryo = require(Parent.Cryo)
local Foundation = require(Parent.Foundation)
local Image = Foundation.Image
local useTokens = Foundation.Hooks.useTokens
local RoundedVariant = require(AppChat.Enums.RoundedVariant)
local getGameCardThumbnailCornerRadii = require(script.Parent.getGameCardThumbnailCornerRadii)
local FFlagAppChatNativeFoundationCornerRadii = require(AppChat.Flags.FFlagAppChatNativeFoundationCornerRadii)
local u31 = {LayoutOrder = 0, aspectRatio = 1, Visible = true}
local u32 = {}
local v1 = NumberSequenceKeypoint.new(0, 1)
local v2 = NumberSequenceKeypoint.new(0.1, 1)
local v3 = NumberSequenceKeypoint.new(0.4, 0)
u32[1] = v1
u32[2] = v2
u32[3] = v3
u32[4] = NumberSequenceKeypoint.new(1, 0)

return React.memo(function(a1)
    -- Line: 38
    -- upvalues: Cryo (val), u31 (val), useTokens (val), FFlagAppChatNativeFoundationCornerRadii (val), React (val)
    -- upvalues: Image (val), getGameCardThumbnailCornerRadii (val), RoundedVariant (val), u32 (val)
    -- types: a1: table
    local u6 = Cryo.Dictionary.union(u31, a1)
    local Size_500 = useTokens().Size.Size_500

    if FFlagAppChatNativeFoundationCornerRadii then
        return React.createElement(
            Image,
            {
                ZIndex = 0,
                Size = UDim2.new(1, 0, 1, 0),
                Image = u6.gameThumbnail,
                LayoutOrder = u6.LayoutOrder,
                aspectRatio = {
                    AspectRatio = u6.aspectRatio,
                    AspectType = Enum.AspectType.ScaleWithParentSize,
                    DominantAxis = Enum.DominantAxis.Width,
                },
                cornerRadius = getGameCardThumbnailCornerRadii(u6.roundedVariant, Size_500),
                onActivated = u6.onActivated,
                Visible = u6.Visible,
            }
        )
    end

    local useMemo = React.useMemo
    local v1 = {u6.aspectRatio}
    local u40 = useMemo(
        function() -- Line: 63; upvalues: u6 (val), RoundedVariant (upval)
            local v1 = math.deg((math.atan(u6.aspectRatio)))
            local v2 = {[RoundedVariant.Top] = 90}
            v2[RoundedVariant.TopLeft] = v1 + 0
            v2[RoundedVariant.TopRight] = 180 - v1

            return v2
        end,
        v1
    )

    return React.createElement(
        Image,
        {
            ZIndex = 0,
            Size = UDim2.new(1, 0, 1, 0),
            Image = u6.gameThumbnail,
            LayoutOrder = u6.LayoutOrder,
            aspectRatio = {
                AspectRatio = u6.aspectRatio,
                AspectType = Enum.AspectType.ScaleWithParentSize,
                DominantAxis = Enum.DominantAxis.Width,
            },
            cornerRadius = UDim.new(0, Size_500),
            onActivated = u6.onActivated,
            Visible = u6.Visible,
        },
        {
            OverlayImage = React.createElement(
                Image,
                {tag = "size-full", Image = u6.gameThumbnail, Visible = u6.Visible},
                {
                    TransparencyGradient = React.useMemo(
                        function() -- Line: 73; upvalues: React (upval), u6 (val), u40 (val), u32 (upval)
                            return React.createElement(
                                "UIGradient",
                                {
                                    Rotation = if not u6.roundedVariant then 0 else u40[u6.roundedVariant],
                                    Transparency = NumberSequence.new(u32),
                                }
                            )
                        end,
                        {u6.roundedVariant, u40}
                    ),
                }
            ),
        }
    )
end)