-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.RobloxAppUpdate.RobloxAppUpdate.Thunks.OpenCentralOverlayForUpdateRequiredPrompt
-- Decompile time: 1.06 ms

local Parent = script:FindFirstAncestor("RobloxAppUpdate").Parent
local SetCentralOverlay = require(Parent.CentralOverlay).Actions.SetCentralOverlay
local CentralOverlayType = (require(Parent.RobloxAppEnums)).CentralOverlayType

return function(a1, a2, a3) -- Line: 7; upvalues: SetCentralOverlay (val), CentralOverlayType (val)
    return function(a1_2)
        -- Line: 8
        -- upvalues: SetCentralOverlay (upval), CentralOverlayType (upval), a1 (val), a2 (val), a3 (val)
        a1_2:dispatch(
            (SetCentralOverlay(
                CentralOverlayType.UpdateRequiredPrompt,
                {
                    canPerformBinaryUpdate = a1,
                    showInternalChannelMessage = a2,
                    updateMessageType = a3,
                },
                {DisableBackButtonClose = true}
            ))
        )
    end
end