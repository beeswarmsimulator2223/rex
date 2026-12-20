-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Comments.Sheet.useSheetContentScrollingFrame
-- Decompile time: 1.57 ms

local Parent = (script:FindFirstAncestor("Moments")).Parent
local React = require(Parent.React)

return function(a1) -- Line: 17; upvalues: React (val); types: a1: boolean
    local u4, u5 = React.useState(nil)
    local u9 = React.useRef(nil)
    local v1 = React.useCallback(
        function(a1) -- Line: 21; upvalues: u9 (val), u5 (val); types: a1: userdata?
            local current = u9.current

            if a1 ~= nil then
                if current == nil or current.scrollingFrame ~= a1 then
                    u9.current = {scrollingFrame = a1, canvasSize = a1.CanvasSize}
                end
            end

            u5(a1)
        end,
        {}
    )
    local v2 = {a1, u4}

    React.useLayoutEffect(
        function() -- Line: 35; upvalues: u9 (val), a1 (val), u4 (val)
            local current = u9.current

            if not a1 and current ~= nil and current.scrollingFrame == u4 then
                current.scrollingFrame.CanvasSize = current.canvasSize
            end
        end,
        v2
    )

    return u4, v1
end