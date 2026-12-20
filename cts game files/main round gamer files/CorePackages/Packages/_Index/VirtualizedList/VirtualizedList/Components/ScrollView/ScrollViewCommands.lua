-- Script path: game:GetService("CorePackages").Packages._Index.VirtualizedList.VirtualizedList.Components.ScrollView.ScrollViewCommands
-- Decompile time: 1.37 ms

local Parent = script.Parent.Parent.Parent.Parent
require(Parent.LuauPolyfill)
require(Parent.React)

return {
    default = {
        flashScrollIndicators = function(a1) -- Line: 59
            warn("flashScrollIndicators not implemented")
        end,
        scrollTo = function(a1, a2, a3, a4) -- Line: 62; types: a2: number, a3: number, a4: boolean
            if a4 then
                a1._nativeRef.animateScrollTo(a2, a3)
                return
            end

            a1._nativeRef.current.CanvasPosition = Vector2.new(a2, a3)
        end,
        scrollToEnd = function(a1, a2) -- Line: 74; types: a2: boolean
            local X = if a1._nativeRef.current.ScrollingDirection
                ~= Enum.ScrollingDirection.Y then
                a1._nativeRef.current.AbsoluteCanvasSize.X
            else
                0
            local Y = if a1._nativeRef.current.ScrollingDirection
                ~= Enum.ScrollingDirection.Y then
                0
            else
                a1._nativeRef.current.AbsoluteCanvasSize.Y

            if a2 then
                a1._nativeRef.animateScrollTo(X, Y)
                return
            end

            a1._nativeRef.current.CanvasPosition = Vector2.new(X, Y)
        end,
        zoomToRect = function(a1, a2, a3) -- Line: 88; types: a2: table, a3: boolean?
            warn("zoomToRect not implemented")
        end,
    },
}