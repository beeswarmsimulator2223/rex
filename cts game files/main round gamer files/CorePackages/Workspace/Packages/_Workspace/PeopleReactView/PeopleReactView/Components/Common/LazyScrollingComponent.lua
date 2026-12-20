-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PeopleReactView.PeopleReactView.Components.Common.LazyScrollingComponent
-- Decompile time: 4.18 ms

local Parent = script:FindFirstAncestor("PeopleReactView").Parent
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local View = (require(Parent.Foundation)).View
local u21 = game:DefineFastInt("PeoplePageLazyRenderThreshold", 100)

function LazyScrollingComponent(a1)
    -- Line: 24
    -- upvalues: React (val), u21 (val), Signals (val), View (val)
    -- types: a1: table
    local u4, u5 = React.useState(false)
    local u10 = React.useCallback(
        function(a1, a2, a3) -- Line: 28; upvalues: u21 (upval); types: a1: number, a2: number, a3: number
            return a1 < a2 + a3 + u21
        end,
        {}
    )
    local u14 = React.useRef(nil)
    local v1 = {u4}

    React.useEffect(
        function() -- Line: 36; upvalues: u4 (val), u14 (val), u5 (val), u10 (val), a1 (val), Signals (upval)
            if not u4 and u14.current then
                u5(u10(u14.current.AbsolutePosition.Y, a1.scrollingFrameAbsolutePositionY(false), a1.scrollingFrameAbsoluteSizeY(false)))

                local u28 = (u14.current:GetPropertyChangedSignal("AbsolutePosition")):Connect(function()
                    -- Line: 54
                    -- upvalues: u14 (upval), u5 (upval), u10 (upval), a1 (upval)
                    if not u14.current then
                        return
                    end

                    u5(u10(u14.current.AbsolutePosition.Y, a1.scrollingFrameAbsolutePositionY(false), a1.scrollingFrameAbsoluteSizeY(false)))
                end)
                local u32 = Signals.createEffect(function(a1_2)
                    -- Line: 69
                    -- upvalues: a1 (upval), u14 (upval), u5 (upval), u10 (upval)
                    a1.scrollingFrameCanvasPositionY(a1_2)

                    local v1 = a1.scrollingFrameAbsolutePositionY(a1_2)
                    local v2 = a1.scrollingFrameAbsoluteSizeY(a1_2)

                    if not u14.current then
                        return
                    end

                    u5(u10(u14.current.AbsolutePosition.Y, v1, v2))
                end)

                return function() -- Line: 84; upvalues: u28 (val), u32 (val)
                    if u28 then
                        u28:Disconnect()
                    end

                    u32()
                end
            end
        end,
        v1
    )

    if not u4 then
        return React.createElement(
            View,
            {tag = "size-full-0 auto-xy", ref = u14, LayoutOrder = a1.placeholderLayoutOrder},
            {Placeholder = a1.placeholder}
        )
    end

    return a1.children
end

return React.memo(LazyScrollingComponent)