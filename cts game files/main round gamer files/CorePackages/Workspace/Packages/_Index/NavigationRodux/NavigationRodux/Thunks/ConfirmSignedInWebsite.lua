-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.NavigationRodux.NavigationRodux.Thunks.ConfirmSignedInWebsite
-- Decompile time: 0.83 ms

local Parent = script:FindFirstAncestor("NavigationRodux").Parent
local CentralOverlay = require(Parent.CentralOverlay)
local CentralOverlayType = (require(Parent.RobloxAppEnums)).CentralOverlayType

return function(a1) -- Line: 11; upvalues: CentralOverlay (val), CentralOverlayType (val); types: a1: function
    return function(a1_2) -- Line: 12; upvalues: CentralOverlay (upval), CentralOverlayType (upval), a1 (val)
        a1_2:dispatch(
            (CentralOverlay.Actions.SetCentralOverlay(
                CentralOverlayType.LeaveRobloxAlert,
                {
                    bodyTextKey = "Feature.GameDetails.Message.RobloxWebsiteSignedInWarning",
                    continueFunc = function() -- Line: 15; upvalues: a1_2 (val), CentralOverlay (upval), a1 (upval)
                        a1_2:dispatch((CentralOverlay.Thunks.CloseCentralOverlay()))
                        a1()
                    end,
                }
            ))
        )
    end
end