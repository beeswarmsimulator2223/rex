-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AuthCommon.AuthCommon.Thunks.OpenAccountIneligibleLoginModal
-- Decompile time: 1.28 ms

local Parent = script:FindFirstAncestor("AuthCommon").Parent
local CentralOverlayType = require(Parent.RobloxAppEnums).CentralOverlayType
local SetCentralOverlay = require(Parent.CentralOverlay).Actions.SetCentralOverlay

return function(a1, a2, a3)
    -- Line: 13
    -- upvalues: SetCentralOverlay (val), CentralOverlayType (val)
    -- types: a1: function, a2: boolean?, a3: table?
    return function(a1_2)
        -- Line: 14
        -- upvalues: a3 (val), SetCentralOverlay (upval), CentralOverlayType (upval), a1 (val), a2 (val)
        local v1 = a3 or {}
        a1_2:dispatch(
            (SetCentralOverlay(
                CentralOverlayType.AccountIneligibleLoginModal,
                {
                    onDismiss = a1,
                    portalToFoundationOverlay = a2,
                    titleKey = v1.titleKey,
                    descriptionKey = v1.descriptionKey,
                    actionKey = v1.actionKey,
                }
            ))
        )
    end
end