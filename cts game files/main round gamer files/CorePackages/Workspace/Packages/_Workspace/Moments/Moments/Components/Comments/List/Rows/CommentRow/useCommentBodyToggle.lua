-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Comments.List.Rows.CommentRow.useCommentBodyToggle
-- Decompile time: 2.42 ms

local Parent = (script:FindFirstAncestor("Moments")).Parent
local React = require(Parent.React)

return function(a1, a2, a3, a4, a5)
    -- Line: 25
    -- upvalues: React (val)
    -- types: a1: table, a2: function?, a3: string, a4: boolean, a5: boolean
    local containsPoint = a1.containsPoint
    local u9 = React.useRef(nil)
    local v1 = {a2, containsPoint, a3, a4, a5}
    local v2 = React.useCallback(
        function(a1, a2_2)
            -- Line: 36
            -- upvalues: u9 (val), a2 (val), containsPoint (val), a5 (val), a4 (val), a3 (val)
            -- types: a1: userdata, a2_2: number
            u9.current = nil

            if a2 ~= nil and containsPoint(a1) then
                local v1 = a2_2 < 2

                if not a5 then
                    a2(a3)
                    return
                end

                if v1 and not a4 then
                    a2(a3)
                    return
                end

                if v1 then
                    u9.current = a3
                end
            end
        end,
        v1
    )
    local v3 = {a2}
    local v4 = React.useCallback(
        function() -- Line: 50; upvalues: u9 (val), a2 (val)
            local current = u9.current
            u9.current = nil

            if current ~= nil and a2 ~= nil then
                a2(current)
            end
        end,
        v3
    )
    local isTruncatable = a2 ~= nil and a1.isTruncatable
    local v5 = {isActive = v1, canToggle = isTruncatable}
    v5.onTap = if not isTruncatable then nil else v2
    v5.onSingleTapConfirmed = if not isTruncatable then nil else if not a5 then nil else v4

    return v5
end