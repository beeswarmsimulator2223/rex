-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.CentralOverlay.CentralOverlay.Reducers.CentralOverlayReducer
-- Decompile time: 1.28 ms

local CentralOverlay = script:FindFirstAncestor("CentralOverlay")
local SetCentralOverlay = require(CentralOverlay.Actions.SetCentralOverlay)

return function(a1, a2) -- Line: 4; upvalues: SetCentralOverlay (val)
    local v1 = a1 or {Arguments = {}, Configs = {}}
    local v2 = v1

    if a2.type == SetCentralOverlay.name then
        v1 = {OverlayType = a2.overlayType}
        v1.Arguments = a2.arguments and a2.arguments or {}
        v1.Configs = a2.configs and a2.configs or {}
        v2 = v1
    end

    return v2
end