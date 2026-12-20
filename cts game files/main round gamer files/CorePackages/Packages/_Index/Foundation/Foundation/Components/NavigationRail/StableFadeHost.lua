-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.NavigationRail.StableFadeHost
-- Decompile time: 3.39 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)
local ReactRoblox = require(Parent.ReactRoblox)

require(Foundation.Components.Types)

local View = require(Foundation.Components.View)

local function useSizedStableContainer(a1) -- Line: 45; upvalues: React (val)
    local v1 = {a1}
    local u6 = React.useMemo(
        function() -- Line: 46; upvalues: a1 (val)
            local Frame = Instance.new("Frame")
            Frame.Name = "StableContent"
            Frame.BackgroundTransparency = 1
            Frame.BorderSizePixel = 0
            Frame.AutomaticSize = a1
            local v1 = if a1 ~= Enum.AutomaticSize.Y then
                if a1 ~= Enum.AutomaticSize.None then
                    UDim2.fromOffset(0, 0)
                else
                    UDim2.fromScale(1, 1)
            else
                UDim2.fromScale(1, 0)
            Frame.Size = v1

            return Frame
        end,
        v1
    )
    local v2 = {u6}

    React.useEffect(
        function() -- Line: 59; upvalues: u6 (val)
            return function() -- Line: 60; upvalues: u6 (upval)
                u6:Destroy()
            end
        end,
        v2
    )

    v2 = {u6}

    return u6,
        (React.useCallback(
            function(a1) -- Line: 65; upvalues: u6 (val); types: a1: userdata?
                u6.Parent = a1
            end,
            v2
        ))
end

return function(a1)
    -- Line: 73
    -- upvalues: useSizedStableContainer (val), React (val), View (val), ReactRoblox (val)
    -- types: a1: table
    local v1, v2 = useSizedStableContainer(a1.contentSize)
    return React.createElement(
        React.Fragment,
        nil,
        {
            Host = React.createElement(
                View,
                {
                    AnchorPoint = a1.AnchorPoint,
                    Position = a1.Position,
                    Size = a1.Size,
                    ZIndex = a1.ZIndex,
                    padding = a1.padding,
                    tag = a1.tag,
                    backgroundStyle = a1.backgroundStyle,
                    LayoutOrder = a1.LayoutOrder,
                    testId = a1.testId,
                    GroupTransparency = if not a1.isFading then nil else a1.transparency,
                    ref = v2,
                }
            ),
            Content = if a1.children == nil then nil else ReactRoblox.createPortal(a1.children, v1),
        }
    )
end