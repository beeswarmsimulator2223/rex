-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.MomentsHostContext
-- Decompile time: 0.91 ms

local Parent = (script:FindFirstAncestor("Moments")).Parent
local React = require(Parent.React)
local u11 = React.createContext(nil)

return {
    MomentsHostContext = u11,
    useMomentsHost = function() -- Line: 81; upvalues: React (val), u11 (val)
        local v1 = React.useContext(u11)

        if v1 == nil then
            return {}
        end

        return v1
    end,
}