-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatConversation.PendingState.PendingStateIndicator
-- Decompile time: 3.77 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent

require(AppChat.types)

local Cryo = require(Parent.Cryo)
local React = require(Parent.React)
local memo = React.memo
local useCallback = React.useCallback
local useStyle = require(Parent.UIBlox).Core.Style.useStyle
local BidirectionalFlatList = require(Parent.VirtualizedList).BidirectionalFlatList
local PendingShimmerBubble = require(script.Parent.PendingShimmerBubble)
local u43 = {
    minTransparency = 0.5,
    maxTransparency = 0.9,
    itemList = {
        {
            addBottomPadding = true,
            heightFactor = 1,
            isIncoming = true,
            showAvatarCircle = true,
            widthPercentage = 0.5,
        },
        {
            addBottomPadding = false,
            heightFactor = 1,
            isIncoming = true,
            showAvatarCircle = false,
            widthPercentage = 0.2,
        },
        {
            addBottomPadding = true,
            heightFactor = 1,
            isIncoming = false,
            showAvatarCircle = false,
            widthPercentage = 0.6,
        },
        {
            addBottomPadding = true,
            heightFactor = 2,
            isIncoming = true,
            showAvatarCircle = true,
            widthPercentage = 0.75,
        },
        {
            addBottomPadding = true,
            heightFactor = 2,
            isIncoming = false,
            showAvatarCircle = false,
            widthPercentage = 0.75,
        },
        {
            addBottomPadding = false,
            heightFactor = 1,
            isIncoming = false,
            showAvatarCircle = false,
            widthPercentage = 0.75,
        },
        {
            addBottomPadding = false,
            heightFactor = 1,
            isIncoming = false,
            showAvatarCircle = false,
            widthPercentage = 0.2,
        },
        {
            addBottomPadding = true,
            heightFactor = 2,
            isIncoming = true,
            showAvatarCircle = true,
            widthPercentage = 0.7,
        },
        {
            addBottomPadding = false,
            heightFactor = 1,
            isIncoming = true,
            showAvatarCircle = false,
            widthPercentage = 0.5,
        },
        {
            addTopPadding = true,
            addBottomPadding = false,
            heightFactor = 1,
            isIncoming = true,
            showAvatarCircle = false,
            widthPercentage = 0.2,
        },
    },
}
u43.size = UDim2.new(1, 0, 1, 0)

return memo(function(a1)
    -- Line: 113
    -- upvalues: Cryo (val), u43 (val), useStyle (val), useCallback (val), React (val), PendingShimmerBubble (val)
    -- upvalues: BidirectionalFlatList (val)
    -- types: a1: table
    local u6 = Cryo.Dictionary.join(u43, a1)
    local v1 = useStyle()
    local v2 = u6.style or v1

    return React.createElement(
        "Frame",
        {
            BorderSizePixel = 0,
            BackgroundColor3 = v2.Theme.BackgroundDefault.Color,
            Size = u6.size,
            Transparency = v2.Tokens.Color.None.Transparency,
            LayoutOrder = u6.layoutOrder,
        },
        {
            ShimmerMessageList = React.createElement(
                BidirectionalFlatList,
                {
                    inverted = true,
                    optimizeInvertedCanvasResize = true,
                    data = u6.itemList,
                    renderItem = useCallback(
                        function(a1)
                            -- Line: 119
                            -- upvalues: u6 (val), React (upval), PendingShimmerBubble (upval), Cryo (upval)
                            return React.createElement(
                                PendingShimmerBubble,
                                Cryo.Dictionary.join(
                                    a1.item,
                                    {
                                        backgroundTransparency = u6.maxTransparency
                                            - (u6.maxTransparency - u6.minTransparency)
                                                * (a1.index - 1)
                                                / (math.max(1, #u6.itemList)),
                                    }
                                )
                            )
                        end,
                        {#u6.itemList}
                    ),
                    style = {BackgroundTransparency = 1, ScrollBarThickness = 0, Name = "ShimmerMessageList"},
                    contentContainerStyle = {BackgroundTransparency = 1},
                    keyExtractor = function(a1, a2) -- Line: 154
                        return a2
                    end,
                }
            ),
        }
    )
end)