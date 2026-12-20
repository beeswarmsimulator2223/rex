-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceRodux.AvatarExperienceRodux.Actions.ToggleTryOn
-- Decompile time: 1.57 ms

local AvatarExperienceRodux = script:FindFirstAncestor("AvatarExperienceRodux")
local Parent = AvatarExperienceRodux.Parent
local Rodux = require(Parent.Rodux)

require(Parent.AvatarExperienceCommon)
require(Parent.AvatarExperienceModel)

local FFlagAXDurablesForMIS = (require(Parent.AvatarExperienceFlags)).FFlagAXDurablesForMIS
require(AvatarExperienceRodux.Types.OutfitTryOn)

return Rodux.makeActionCreator(
    script.Name,
    function(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12)
        -- Line: 40
        -- upvalues: FFlagAXDurablesForMIS (val)
        -- types: a2: string, a3: string, a4: boolean, a5: number?, a8: boolean, a9: boolean?, a10: table?
        -- types: a11: boolean?, a12: number?
        return {
            itemType = a1,
            itemSubType = a2,
            itemId = a3,
            selectedInTryOnManager = a4,
            overrideOrder = a5,
            bundleInfo = a6,
            widgetInfo = a7,
            receivedBundleInfo = a8,
            isRecolorable = a9,
            bundleItems = a10,
            resetTryOnsBeforeToggleOn = a11,
            selectedTimedOptionIndex = if not FFlagAXDurablesForMIS then nil else a12,
        }
    end
)