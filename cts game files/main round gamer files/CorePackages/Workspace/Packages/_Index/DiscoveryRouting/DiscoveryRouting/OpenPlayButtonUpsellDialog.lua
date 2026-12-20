-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.DiscoveryRouting.DiscoveryRouting.OpenPlayButtonUpsellDialog
-- Decompile time: 0.65 ms

local Parent = script:FindFirstAncestor("DiscoveryRouting").Parent
local CentralOverlayType = require(Parent.RobloxAppEnums).CentralOverlayType
local SetCentralOverlay = require(Parent.CentralOverlay).Actions.SetCentralOverlay

return function(a1, a2, a3, a4, a5, a6, a7) -- Line: 6; upvalues: SetCentralOverlay (val), CentralOverlayType (val)
    return function(a1_2)
        -- Line: 15
        -- upvalues: SetCentralOverlay (upval), CentralOverlayType (upval), a1 (val), a2 (val), a3 (val), a4 (val)
        -- upvalues: a5 (val), a6 (val), a7 (val)
        a1_2:dispatch(
            (SetCentralOverlay(
                CentralOverlayType.PlayButtonUpsellDialog,
                {
                    titleText = a1,
                    bodyText = a2,
                    actionButtonText = a3,
                    cancelButtonText = a4,
                    onActionButtonClick = a5,
                    onCancelButtonClick = a6,
                    onCloseModal = a7,
                }
            ))
        )
    end
end