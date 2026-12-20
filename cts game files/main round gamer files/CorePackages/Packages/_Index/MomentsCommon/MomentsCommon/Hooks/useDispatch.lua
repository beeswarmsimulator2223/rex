-- Script path: game:GetService("CorePackages").Packages._Index.MomentsCommon.MomentsCommon.Hooks.useDispatch
-- Decompile time: 0.72 ms

local MomentsCommon = script:FindFirstAncestor("MomentsCommon")
local Parent = MomentsCommon.Parent
local React = require(Parent.React)
local useStore = require(MomentsCommon.Hooks.useStore)

return function() -- Line: 8; upvalues: useStore (val), React (val)
    local u1 = useStore()
    return (React.useCallback(
        function(...) -- Line: 11; upvalues: u1 (val)
            return u1:dispatch(...)
        end,
        {u1}
    ))
end