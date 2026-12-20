-- Script path: game:GetService("CorePackages").Packages._Index.ViewRecyclerReact.ViewRecyclerReact.ReactAdapter.LayoutHooks
-- Decompile time: 1.89 ms

local ViewRecyclerReact = script:FindFirstAncestor("ViewRecyclerReact")
local Layout = require(ViewRecyclerReact.Parent.ViewRecycler).Layout
local React = require(ViewRecyclerReact.Parent.React)

local function useManagedLayout(a1, a2) -- Line: 6; upvalues: React (val)
    local u6 = React.useMemo(a1, a2)
    local v1 = {u6}

    React.useEffect(
        function() -- Line: 8; upvalues: u6 (val)
            return function() -- Line: 9; upvalues: u6 (upval)
                u6.destroy()
            end
        end,
        v1
    )

    return u6
end

return {
    useMeasuredLayout = function(a1) -- Line: 27; upvalues: React (val), Layout (val)
        local u5 = React.useMemo(
            function() -- Line: 28; upvalues: Layout (upval), a1 (val)
                return Layout.measured(a1)
            end,
            {}
        )
        local v1 = {u5}

        React.useEffect(
            function() -- Line: 31; upvalues: u5 (val)
                return function() -- Line: 32; upvalues: u5 (upval)
                    u5.destroy()
                end
            end,
            v1
        )

        return u5
    end,
    useUniformLayout = function(a1) -- Line: 16; upvalues: useManagedLayout (val), Layout (val)
        return (useManagedLayout(
            function() -- Line: 17; upvalues: Layout (upval), a1 (val)
                return Layout.uniform(a1)
            end,
            {a1.itemLength, a1.spacing, a1.paddingBefore, a1.paddingAfter}
        ))
    end,
}