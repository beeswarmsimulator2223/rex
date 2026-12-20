-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AuthCommon.AuthCommon.Thunks.OpenCentralOverlayForLoginPasswordResetPrompt
-- Decompile time: 0.82 ms

local Parent = script:FindFirstAncestor("AuthCommon").Parent
local CentralOverlayType = require(Parent.RobloxAppEnums).CentralOverlayType
local SetCentralOverlay = require(Parent.CentralOverlay).Actions.SetCentralOverlay

return function() -- Line: 7; upvalues: SetCentralOverlay (val), CentralOverlayType (val)
    return function(a1) -- Line: 8; upvalues: SetCentralOverlay (upval), CentralOverlayType (upval)
        a1:dispatch(
            (SetCentralOverlay(
                CentralOverlayType.LoginPasswordResetPrompt,
                {}
            ))
        )
    end
end