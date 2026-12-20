-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.CentralOverlay.CentralOverlay.Thunks.CloseCentralOverlay
-- Decompile time: 0.46 ms

local CentralOverlay = script:FindFirstAncestor("CentralOverlay")
local SetCentralOverlay = require(CentralOverlay.Actions.SetCentralOverlay)

return function() -- Line: 4; upvalues: SetCentralOverlay (val)
    return function(a1) -- Line: 5; upvalues: SetCentralOverlay (upval)
        if a1:getState().CentralOverlay.Configs.DisableBackButtonClose then
            return
        end

        a1:dispatch((SetCentralOverlay()))
    end
end