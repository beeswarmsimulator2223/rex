-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Utility.createUseModalNavigation
-- Decompile time: 0.80 ms

local Parent = (script:FindFirstAncestor("Foundation")).Parent
local React = require(Parent.React)

return function(a1) -- Line: 16; upvalues: React (val)
    return function() -- Line: 17; upvalues: React (upval), a1 (val)
        local v1 = React.useContext(a1)
        return {
            closeAffordanceRef = v1.closeAffordanceRef,
            setContentStartRef = v1.setContentStartRef,
        }
    end
end