-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.FriendsChat.FriendsChat.ConversationList.SuggestedUsers.SuggestedUserRowPlaceholder
-- Decompile time: 3.14 ms

local Parent = script:FindFirstAncestor("FriendsChat").Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local Radius = Foundation.Enums.Radius
local Skeleton = Foundation.Skeleton
local View = Foundation.View
local useTokens = Foundation.Hooks.useTokens

return function() -- Line: 12; upvalues: useTokens (val), React (val), View (val), Skeleton (val), Radius (val)
    local v1 = useTokens()
    return React.createElement(
        View,
        {
            tag = "row flex-x-between align-y-center gap-medium size-full-0 auto-y padding-y-medium padding-right-xsmall",
        },
        {
            UserTile = React.createElement(
                View,
                {LayoutOrder = 1, tag = "row align-y-center fill gap-medium auto-y"},
                {
                    Avatar = React.createElement(
                        Skeleton,
                        {
                            LayoutOrder = 1,
                            Size = UDim2.fromOffset(v1.Size.Size_1000, v1.Size.Size_1000),
                            radius = Radius.Circle,
                        }
                    ),
                    TextLines = React.createElement(
                        View,
                        {LayoutOrder = 2, tag = "col fill gap-xsmall auto-y"},
                        {
                            Title = React.createElement(
                                Skeleton,
                                {
                                    LayoutOrder = 1,
                                    Size = UDim2.new(0.5, 0, 0, v1.Size.Size_300),
                                    radius = Radius.Small,
                                }
                            ),
                            ContextualInfo = React.createElement(
                                Skeleton,
                                {
                                    LayoutOrder = 2,
                                    Size = UDim2.new(0.3, 0, 0, v1.Size.Size_300),
                                    radius = Radius.Small,
                                }
                            ),
                        }
                    ),
                }
            ),
            Button = React.createElement(
                Skeleton,
                {
                    LayoutOrder = 2,
                    Size = UDim2.fromOffset(v1.Size.Size_1600, v1.Size.Size_800),
                    radius = Radius.Medium,
                }
            ),
        }
    )
end