-- Script path: game:GetService("CorePackages").Packages._Index.MomentsCommon.MomentsCommon.Hooks.useStore
-- Decompile time: 0.55 ms

local Parent = script:FindFirstAncestor("MomentsCommon").Parent
local React = require(Parent.React)
local StoreContext = (require(Parent.RoactRodux)).StoreContext

return function() -- Line: 9; upvalues: React (val), StoreContext (val)
    local v1 = React.useContext(StoreContext)
    assert(v1, "useDispatch and useSelector can only be called from a descendant of the Rodux Store Provider")

    return v1
end