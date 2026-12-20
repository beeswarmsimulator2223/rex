-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatConversation.ConversationMessageSkeletonList
-- Decompile time: 5.34 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local Cryo = require(Parent.Cryo)
local React = require(Parent.React)
local memo = React.memo
local Foundation = require(Parent.Foundation)
local View = Foundation.View
local Skeleton = Foundation.Skeleton
local Radius = Foundation.Enums.Radius
local useTokens = Foundation.Hooks.useTokens
local useChatPagePadding = require(AppChat.Contexts.ChatPagePadding.useChatPagePadding)
local u27 = {
    {
        heightFactor = 1,
        isIncoming = true,
        showAvatarCircle = true,
        widthPercentage = 0.5,
        addBottomPadding = true,
    },
    {heightFactor = 1, isIncoming = true, showAvatarCircle = false, widthPercentage = 0.2},
    {
        heightFactor = 1,
        isIncoming = false,
        showAvatarCircle = false,
        widthPercentage = 0.6,
        addBottomPadding = true,
    },
    {
        heightFactor = 2,
        isIncoming = true,
        showAvatarCircle = true,
        widthPercentage = 0.75,
        addBottomPadding = true,
    },
    {
        heightFactor = 2,
        isIncoming = false,
        showAvatarCircle = false,
        widthPercentage = 0.75,
        addBottomPadding = true,
    },
    {heightFactor = 1, isIncoming = false, showAvatarCircle = false, widthPercentage = 0.4},
    {
        heightFactor = 1,
        isIncoming = true,
        showAvatarCircle = true,
        widthPercentage = 0.7,
        addBottomPadding = true,
    },
    {heightFactor = 1, isIncoming = true, showAvatarCircle = false, widthPercentage = 0.5},
}
local u36 = {}
u36.size = UDim2.fromScale(1, 1)
u36.itemList = u27

local function renderSkeletonRow(a1, a2, a3, a4)
    -- Line: 50
    -- upvalues: React (val), View (val), Skeleton (val), Radius (val)
    -- types: a1: table, a3: table, a4: number
    local v1 = a1.heightFactor * a2.Size.Size_500 + a2.Size.Size_400
    local Size_900 = a2.Size.Size_900
    local Size_600 = if not a1.addBottomPadding then
        a2.Size.Size_100
    else
        a2.Size.Size_600
    local createElement = React.createElement
    local v2 = {testId = "ConversationMessageSkeletonRow", LayoutOrder = a4}
    v2.tag = {
        ["row align-y-bottom gap-small size-full-0 auto-y"] = true,
        ["align-x-left"] = a1.isIncoming,
        ["align-x-right"] = not a1.isIncoming,
    }
    v2.padding = {
        left = UDim.new(0, a3.left),
        right = UDim.new(0, a3.right),
        bottom = UDim.new(0, Size_600),
        top = if not a1.addTopPadding then nil else UDim.new(0, a2.Size.Size_600),
    }

    return createElement(
        View,
        v2,
        {
            Avatar = if not a1.isIncoming or not a1.showAvatarCircle then
                nil
            else
                React.createElement(
                    Skeleton,
                    {
                        LayoutOrder = 1,
                        radius = Radius.Circle,
                        Size = UDim2.fromOffset(Size_900, Size_900),
                    }
                ),
            Bubble = React.createElement(
                Skeleton,
                {
                    LayoutOrder = 2,
                    radius = Radius.Medium,
                    Size = UDim2.new(a1.widthPercentage, 0, 0, v1),
                }
            ),
        }
    )
end

return memo(function(a1)
    -- Line: 90
    -- upvalues: Cryo (val), u36 (val), useTokens (val), useChatPagePadding (val), u27 (val), renderSkeletonRow (val)
    -- upvalues: React (val), View (val)
    -- types: a1: table
    local v1
    local v2 = Cryo.Dictionary.union(u36, a1)
    local v3 = useTokens()
    local v4 = useChatPagePadding()
    local itemList = v2.itemList or u27
    local v5 = {}

    for i, j in itemList do
        v1 = "SkeletonRow" .. i
        v5[v1] = (renderSkeletonRow(j, v3, v4, i))
    end

    return React.createElement(
        View,
        {
            testId = "ConversationMessageSkeletonList",
            tag = "size-full clip",
            Size = v2.size,
            LayoutOrder = v2.layoutOrder,
            layout = {
                FillDirection = Enum.FillDirection.Vertical,
                SortOrder = Enum.SortOrder.LayoutOrder,
                VerticalAlignment = Enum.VerticalAlignment.Bottom,
            },
        },
        v5
    )
end)