-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.FriendsCalling.FriendsCalling.Components.CallParticipant.RingingIndicator
-- Decompile time: 3.39 ms

local Parent = script:FindFirstAncestor("FriendsCalling").Parent
local RunService = game:GetService("RunService")
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local ReactUtils = require(Parent.ReactUtils)
local View = Foundation.View
local useEventConnection = ReactUtils.useEventConnection
local useTokens = Foundation.Hooks.useTokens

return function(a1)
    -- Line: 24
    -- upvalues: useTokens (val), React (val), useEventConnection (val), RunService (val), View (val)
    -- types: a1: table
    local v1 = useTokens()
    local u6, u7 = React.useBinding(0)

    useEventConnection(
        RunService.Heartbeat,
        function(a1) -- Line: 28; upvalues: u7 (val), u6 (val); types: a1: number
            u7((u6:getValue() + a1) % 1.2)
        end
    )

    local Default = v1.Color.Content.Default
    local v2 = {u6}
    local u21 = React.useMemo(
        function() -- Line: 33; upvalues: u6 (val)
            return u6:map(function(a1) -- Line: 34; types: a1: number
                return math.floor(a1 / 1.2 * 3) + 1
            end)
        end,
        v2
    )

    return React.createElement(
        View,
        {
            tag = "row align-x-center align-y-center gap-xxsmall size-400-400",
            LayoutOrder = a1.LayoutOrder,
            testId = a1.testId,
        },
        (React.useMemo(
            function() -- Line: 38; upvalues: React (upval), View (upval), u21 (val), Default (val)
                local v1
                local v2 = {}

                for i = 1, 3 do
                    v1 = ("Dot%*"):format(i)
                    v2[v1] = (React.createElement(
                        View,
                        {
                            tag = "radius-circle",
                            LayoutOrder = i,
                            Size = UDim2.fromOffset(3, 3),
                            backgroundStyle = u21:map(function(a1) -- Line: 44; upvalues: Default (upval), i (val); types: a1: number
                                return {
                                    Color3 = Default.Color3,
                                    Transparency = if a1 ~= i then 0.7 else Default.Transparency,
                                }
                            end),
                        }
                    ))
                end

                return v2
            end,
            {u21, Default}
        ))
    )
end