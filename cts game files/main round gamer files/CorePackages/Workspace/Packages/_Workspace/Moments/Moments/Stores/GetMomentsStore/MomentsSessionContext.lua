-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Stores.GetMomentsStore.MomentsSessionContext
-- Decompile time: 1.09 ms

local Parent_2 = (script:FindFirstAncestor("Moments")).Parent
local React = require(Parent_2.React)

require(script.Parent.createMomentsStore)

local Parent = require(script.Parent)
local u20 = React.createContext(nil)

return {
    MomentsSessionContext = u20,
    useMomentsSession = function() -- Line: 27; upvalues: React (val), u20 (val), Parent (val)
        local v1 = React.useContext(u20)

        if v1 == nil then
            return Parent()
        end

        return v1
    end,
}