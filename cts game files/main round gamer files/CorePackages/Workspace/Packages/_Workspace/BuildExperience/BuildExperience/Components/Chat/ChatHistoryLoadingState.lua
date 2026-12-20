-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Chat.ChatHistoryLoadingState
-- Decompile time: 2.53 ms

local Parent = script:FindFirstAncestor("BuildExperience").Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local Skeleton = Foundation.Skeleton
local View = Foundation.View
local Radius = Foundation.Enums.Radius
local useTokens = Foundation.Hooks.useTokens

return function() -- Line: 15; upvalues: useTokens (val), React (val), View (val), Skeleton (val), Radius (val)
    local v1 = useTokens()
    return React.createElement(
        View,
        {
            tag = "col gap-xlarge",
            testId = "ChatHistoryLoadingState",
            Size = UDim2.fromScale(1, 1),
        },
        {
            UserMessage = React.createElement(
                View,
                {LayoutOrder = 1, tag = "row size-full-0 auto-y"},
                {
                    Spacer = React.createElement(
                        View,
                        {LayoutOrder = 1, tag = "fill"}
                    ),
                    Bubble = React.createElement(
                        Skeleton,
                        {
                            LayoutOrder = 2,
                            testId = "ChatHistoryLoadingState.UserMessage",
                            Size = UDim2.new(0.68, 0, 0, v1.Size.Size_1200),
                            radius = Radius.Large,
                        }
                    ),
                }
            ),
            AgentResponse = React.createElement(
                View,
                {LayoutOrder = 2, tag = "col gap-small size-full-0 auto-y"},
                {
                    Line1 = React.createElement(
                        Skeleton,
                        {
                            LayoutOrder = 1,
                            testId = "ChatHistoryLoadingState.AgentLine1",
                            Size = UDim2.new(0.92, 0, 0, v1.Size.Size_300),
                            radius = Radius.Small,
                        }
                    ),
                    Line2 = React.createElement(
                        Skeleton,
                        {
                            LayoutOrder = 2,
                            testId = "ChatHistoryLoadingState.AgentLine2",
                            Size = UDim2.new(0.78, 0, 0, v1.Size.Size_300),
                            radius = Radius.Small,
                        }
                    ),
                    Line3 = React.createElement(
                        Skeleton,
                        {
                            LayoutOrder = 3,
                            testId = "ChatHistoryLoadingState.AgentLine3",
                            Size = UDim2.new(0.54, 0, 0, v1.Size.Size_300),
                            radius = Radius.Small,
                        }
                    ),
                }
            ),
            PlaytestCard = React.createElement(
                Skeleton,
                {
                    LayoutOrder = 3,
                    testId = "ChatHistoryLoadingState.PlaytestCard",
                    Size = UDim2.new(1, 0, 0, v1.Size.Size_2400 + v1.Size.Size_800),
                    radius = Radius.Medium,
                }
            ),
        }
    )
end