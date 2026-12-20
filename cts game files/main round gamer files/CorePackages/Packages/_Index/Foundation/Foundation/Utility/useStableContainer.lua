-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Utility.useStableContainer
-- Decompile time: 1.39 ms

local Parent = (script:FindFirstAncestor("Foundation")).Parent
local React = require(Parent.React)

return function() -- Line: 13; upvalues: React (val)
    local u4 = React.useMemo(
        function() -- Line: 14
            return Instance.new("Folder")
        end,
        {}
    )
    local v1 = {u4}

    React.useEffect(
        function() -- Line: 18; upvalues: u4 (val)
            return function() -- Line: 19; upvalues: u4 (upval)
                u4:Destroy()
            end
        end,
        v1
    )

    v1 = {u4}

    return u4,
        (React.useCallback(
            function(a1) -- Line: 24; upvalues: u4 (val); types: a1: userdata?
                u4.Parent = a1
            end,
            v1
        ))
end