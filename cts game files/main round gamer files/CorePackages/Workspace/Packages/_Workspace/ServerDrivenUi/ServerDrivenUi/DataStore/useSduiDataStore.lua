-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ServerDrivenUi.ServerDrivenUi.DataStore.useSduiDataStore
-- Decompile time: 0.97 ms

local ServerDrivenUi = script:FindFirstAncestor("ServerDrivenUi")
local Parent = ServerDrivenUi.Parent
local React = require(Parent.React)

require(Parent.SduiCoreSystem)

local useSduiSocialData = require(ServerDrivenUi.DataStore.useSduiSocialData)

return function() -- Line: 16; upvalues: useSduiSocialData (val), React (val)
    local u1 = useSduiSocialData()
    return React.useMemo(
        function() -- Line: 19; upvalues: u1 (val)
            return {social = u1}
        end,
        {u1}
    )
end