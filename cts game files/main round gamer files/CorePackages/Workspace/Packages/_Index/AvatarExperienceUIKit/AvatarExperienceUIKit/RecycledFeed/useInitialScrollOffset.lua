-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceUIKit.AvatarExperienceUIKit.RecycledFeed.useInitialScrollOffset
-- Decompile time: 2.46 ms

local Parent = script:FindFirstAncestor("AvatarExperienceUIKit").Parent
local React = require(Parent.React)

require(Parent.ViewRecycler)
require(script.Parent.RecycledFeedTypes)

return function(a1, a2, a3) -- Line: 17; upvalues: React (val); types: a1: number?, a2: table, a3: table
    local u6, u7 = React.useState(function() -- Line: 22; upvalues: a1 (val)
        if a1 ~= nil and a1 > 0 then
            return a1
        end

        return nil
    end)
    local u14 = React.useRef(u6 ~= nil)
    local u18 = React.useRef(true)
    local u22 = React.useRef({})
    local v1, u27 = React.useState(0)
    local u31, u32 = React.useState(nil)
    local u36, u37 = React.useState(0)

    React.useEffect(
        function() -- Line: 32; upvalues: u18 (val)
            return function() -- Line: 33; upvalues: u18 (upval)
                u18.current = false
            end
        end,
        {}
    )

    local v2 = React.useCallback(
        function(a1) -- Line: 38; upvalues: u14 (val), u22 (val), u18 (val), u27 (val); types: a1: string
            if u14.current and not u22.current[a1] then
                u22.current[a1] = true
                task.defer(function() -- Line: 43; upvalues: u18 (upval), u27 (upval)
                    if u18.current then
                        u27(function(a1) -- Line: 45; types: a1: number
                            return a1 + 1
                        end)
                    end
                end)
            end
        end,
        {}
    )
    local v3 = React.useCallback(
        function(a1) -- Line: 52; upvalues: u14 (val), u32 (val)
            if u14.current then
                u32(a1)
            end
        end,
        {}
    )
    local v4 = {u6, u31, v1, u36, a2}

    React.useEffect(
        function()
            -- Line: 58
            -- upvalues: a3 (val), u6 (val), u31 (val), a2 (val), u22 (val), u37 (val), u36 (val), u14 (val), u7 (val)
            local current = a3.current

            if u6 ~= nil and current ~= nil and u31 ~= nil then
                local v1
                local firstIndex = u31.firstIndex
                local lastIndex = u31.lastIndex

                for i = firstIndex, lastIndex do
                    v1 = a2[i]

                    if v1 ~= nil and not u22.current[v1.key] then
                        return
                    end
                end

                local v2 = current.getScrollState()
                local v3 = math.min(u6, v2.scrollOffset + v2.viewportLength)

                if v2.scrollOffset < v3 and v2.scrollOffset < (current.scrollToOffset(v3)) then
                    u37(u36 + 1)
                    return
                end

                current.scrollToOffset(u6)

                u14.current = false
                u7(nil)
            end
        end,
        v4
    )

    return {isRestoring = u6 ~= nil, onRowMeasured = v2, onVisibleRangeChanged = v3}
end