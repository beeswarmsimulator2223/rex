-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GamePlayButton.GamePlayButton.OpenCentralOverlayForGameDetailsSquad
-- Decompile time: 1.14 ms

local Parent = script:FindFirstAncestor("GamePlayButton").Parent
local CentralOverlayType = require(Parent.RobloxAppEnums).CentralOverlayType
local SetCentralOverlay = require(Parent.CentralOverlay).Actions.SetCentralOverlay

return function(a1, a2, a3, a4, a5) -- Line: 6; upvalues: SetCentralOverlay (val), CentralOverlayType (val)
    return function(a1_2)
        -- Line: 7
        -- upvalues: SetCentralOverlay (upval), CentralOverlayType (upval), a1 (val), a2 (val), a3 (val), a4 (val)
        -- upvalues: a5 (val)
        a1_2:dispatch(
            (SetCentralOverlay(
                CentralOverlayType.GameDetailsSquad,
                {
                    landscapeMenuDirection = a1,
                    menuAnchorPosition = a2,
                    menuAnchorSize = a3,
                    referralSource = a4,
                    universeId = a5,
                }
            ))
        )
    end
end