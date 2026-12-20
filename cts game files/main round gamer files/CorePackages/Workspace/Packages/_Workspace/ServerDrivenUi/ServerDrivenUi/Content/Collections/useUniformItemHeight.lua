-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ServerDrivenUi.ServerDrivenUi.Content.Collections.useUniformItemHeight
-- Decompile time: 2.82 ms

local Parent = (script:FindFirstAncestor("ServerDrivenUi")).Parent
local React = require(Parent.React)

return function(a1) -- Line: 21; upvalues: React (val); types: a1: boolean
    local u4 = React.useRef({})
    local u8 = React.useRef(false)
    local u12 = React.useRef(0)
    local v1, u17 = React.useState(nil)
    local v2, u22 = React.useBinding(nil)
    local v3 = {a1}
    local v4 = React.useCallback(
        function(a1_2, a2)
            -- Line: 29
            -- upvalues: a1 (val), u12 (val), u4 (val), u17 (val), u22 (val), u8 (val)
            -- types: a1_2: number, a2: userdata
            if not a1 then
                return
            end

            local X = a2.AbsoluteSize.X
            local Y = a2.AbsoluteSize.Y

            if 0 < u12.current and 1 < (math.abs(X - u12.current)) then
                u12.current = X
                u4.current = {}

                u17(nil)
                u22(nil)

                return
            end

            u12.current = X

            if not (Y <= 0) and u4.current[a1_2] ~= Y then
                u4.current[a1_2] = Y

                if not u8.current then
                    u8.current = true
                    task.defer(function() -- Line: 53; upvalues: u8 (upval), u4 (upval), u22 (upval), u17 (upval)
                        u8.current = false
                        local v1 = 0

                        for i, j in u4.current do
                            v1 = math.max(v1, j)
                        end

                        if v1 > 0 then
                            u22(v1)
                            u17(v1)
                        end
                    end)
                end
            end
        end,
        v3
    )

    return {
        measuredMaxHeight = if not a1 then nil else v1,
        measuredMaxHeightBinding = if not a1 then nil else v2,
        onItemSizeChanged = if not a1 then nil else v4,
    }
end