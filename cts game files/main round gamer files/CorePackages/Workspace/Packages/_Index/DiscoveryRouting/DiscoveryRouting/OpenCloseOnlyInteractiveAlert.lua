-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.DiscoveryRouting.DiscoveryRouting.OpenCloseOnlyInteractiveAlert
-- Decompile time: 1.23 ms

local Parent = script:FindFirstAncestor("DiscoveryRouting").Parent
local CentralOverlayType = require(Parent.RobloxAppEnums).CentralOverlayType
local SetCentralOverlay = require(Parent.CentralOverlay).Actions.SetCentralOverlay

return function(a1, a2, a3, a4, a5)
    -- Line: 6
    -- upvalues: SetCentralOverlay (val), CentralOverlayType (val)
    -- types: a1: string, a2: string, a3: function, a4: string?, a5: boolean?
    return function(a1_2)
        -- Line: 7
        -- upvalues: SetCentralOverlay (upval), CentralOverlayType (upval), a1 (val), a2 (val), a3 (val), a4 (val)
        -- upvalues: a5 (val)
        a1_2:dispatch(
            (SetCentralOverlay(
                CentralOverlayType.CloseOnlyInteractiveAlert,
                {
                    title = a1,
                    body = a2,
                    closeAlert = a3,
                    buttonText = a4,
                    showCloseButton = a5,
                }
            ))
        )
    end
end