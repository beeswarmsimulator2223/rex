-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.VersionHistory.useScrollToTopAfterRestore
-- Decompile time: 2.08 ms

local Parent = (script:FindFirstAncestor("BuildExperience")).Parent
local React = require(Parent.React)

return function() -- Line: 6; upvalues: React (val)
    local u3 = React.useRef(nil)
    local u8 = React.useCallback(
        function() -- Line: 9; upvalues: u3 (val)
            local current = u3.current

            if current == nil then
                return
            end

            task.defer(function() -- Line: 15; upvalues: u3 (upval), current (val)
                if u3.current ~= current then
                    return
                end

                current.CanvasPosition = Vector2.new(0, 0)
            end)
        end,
        {}
    )

    return React.useMemo(
        function() -- Line: 24; upvalues: u3 (val), u8 (val)
            return {scrollingFrameRef = u3, scrollToTopAfterRestore = u8}
        end,
        {u3, u8}
    )
end