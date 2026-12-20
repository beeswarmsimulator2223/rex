-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.RoactUtils.RoactUtils.Hooks.RoactRodux.useStore
-- Decompile time: 1.05 ms

local Parent = script:FindFirstAncestor("RoactUtils").Parent
local React = require(Parent.React)
local StoreContext = (require(Parent.RoactRodux)).StoreContext

return function() -- Line: 16; upvalues: React (val), StoreContext (val)
    local v1 = React.useContext(StoreContext)
    assert(v1, "useDispatch and useSelector can only be called from a descendant of the Rodux Store Provider")

    return v1
end