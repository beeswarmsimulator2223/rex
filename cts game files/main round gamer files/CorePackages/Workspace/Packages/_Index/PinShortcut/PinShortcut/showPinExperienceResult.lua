-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.PinShortcut.PinShortcut.showPinExperienceResult
-- Decompile time: 0.64 ms

local Parent = script:FindFirstAncestor("PinShortcut").Parent
local CentralOverlay = require(Parent.CentralOverlay)
local RobloxAppEnums = require(Parent.RobloxAppEnums)
local SetCentralOverlay = CentralOverlay.Actions.SetCentralOverlay
local CentralOverlayType = RobloxAppEnums.CentralOverlayType

return function(a1, a2, a3, a4)
    -- Line: 16
    -- upvalues: SetCentralOverlay (val), CentralOverlayType (val)
    -- types: a1: function, a3: string, a4: table?
    a1(
        SetCentralOverlay(
            CentralOverlayType.PinExperienceResultSnackbar,
            {
                status = a2,
                experienceName = a3,
                onViewShortcut = if not a4 then nil else a4.onViewShortcut,
                onRetry = if not a4 then nil else a4.onRetry,
            }
        )
    )
end