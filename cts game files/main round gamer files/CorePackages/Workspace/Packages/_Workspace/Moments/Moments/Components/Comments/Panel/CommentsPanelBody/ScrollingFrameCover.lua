-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Comments.Panel.CommentsPanelBody.ScrollingFrameCover
-- Decompile time: 5.08 ms

local Parent = script:FindFirstAncestor("Moments").Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local ReactRoblox = require(Parent.ReactRoblox)
local View = Foundation.View

return function(a1) -- Line: 24; upvalues: React (val), ReactRoblox (val), View (val); types: a1: table
    local scrollingFrame = a1.scrollingFrame
    local v1, u6 = React.useState(nil)
    local v2 = {scrollingFrame}

    React.useLayoutEffect(
        function() -- Line: 27; upvalues: u6 (val), scrollingFrame (val)
            u6(scrollingFrame.Parent)

            local u12 = (scrollingFrame:GetPropertyChangedSignal("Parent")):Connect(function()
                -- Line: 29
                -- upvalues: u6 (upval), scrollingFrame (upval)
                u6(scrollingFrame.Parent)
            end)

            return function() -- Line: 32; upvalues: u12 (val)
                u12:Disconnect()
            end
        end,
        v2
    )

    local u16 = React.useRef(nil)
    local v3, u21 = React.useBinding(1)
    local v4, u27 = React.useBinding(UDim2.new())
    local v5, u33 = React.useBinding(UDim2.new())
    local v6 = {scrollingFrame, v1}

    React.useLayoutEffect(
        function() -- Line: 41; upvalues: u16 (val), u21 (val), scrollingFrame (val), u27 (val), u33 (val)
            local current = u16.current

            if current == nil then
                return nil
            end

            local function synchronize()
                -- Line: 46
                -- upvalues: u21 (upval), scrollingFrame (upval), current (val), u27 (upval), u33 (upval)
                u21(scrollingFrame.ZIndex + 1)

                local v1 = scrollingFrame.AbsolutePosition - current.AbsolutePosition
                local AbsoluteSize = scrollingFrame.AbsoluteSize

                u27(UDim2.fromOffset(v1.X, v1.Y))
                u33(UDim2.fromOffset(AbsoluteSize.X, AbsoluteSize.Y))
            end

            synchronize()

            local u6 = {}
            local v1 = (scrollingFrame:GetPropertyChangedSignal("AbsolutePosition")):Connect(synchronize)
            local v2 = (scrollingFrame:GetPropertyChangedSignal("AbsoluteSize")):Connect(synchronize)
            local v3 = (scrollingFrame:GetPropertyChangedSignal("ZIndex")):Connect(synchronize)
            local PropertyChangedSignal_4 = current:GetPropertyChangedSignal("AbsolutePosition")
            u6[1] = v1
            u6[2] = v2
            u6[3] = v3
            u6[4] = PropertyChangedSignal_4:Connect(synchronize)

            return function() -- Line: 60; upvalues: u6 (val)
                for i, j in u6 do
                    j:Disconnect()
                end
            end
        end,
        v6
    )

    if v1 == nil then
        return nil
    end

    return ReactRoblox.createPortal(
        {
            ScrollingFrameCover = React.createElement(
                "Folder",
                nil,
                {
                    Bounds = React.createElement(
                        "ScrollingFrame",
                        {
                            Active = false,
                            BackgroundTransparency = 1,
                            BorderSizePixel = 0,
                            ScrollBarThickness = 0,
                            ScrollingEnabled = false,
                            Selectable = false,
                            CanvasSize = UDim2.new(),
                            Size = UDim2.fromScale(1, 1),
                            ZIndex = v3,
                            ref = u16,
                        },
                        {
                            Cover = React.createElement(
                                View,
                                {
                                    tag = "bg-surface-100",
                                    Position = v4,
                                    Size = v5,
                                    Visible = a1.Visible,
                                    testId = a1.testId,
                                },
                                a1.children
                            ),
                        }
                    ),
                }
            ),
        },
        v1
    )
end