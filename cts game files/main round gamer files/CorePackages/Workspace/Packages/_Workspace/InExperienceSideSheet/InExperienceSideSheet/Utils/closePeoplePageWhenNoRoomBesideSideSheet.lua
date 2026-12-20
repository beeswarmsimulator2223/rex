-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceSideSheet.InExperienceSideSheet.Utils.closePeoplePageWhenNoRoomBesideSideSheet
-- Decompile time: 1.61 ms

local InExperienceSideSheet = script:FindFirstAncestor("InExperienceSideSheet")
local getDidSideSheetOpenWithPeoplePage = require(InExperienceSideSheet.Utils.getDidSideSheetOpenWithPeoplePage)
local getHasRoomForPeoplePage = require(InExperienceSideSheet.Utils.getHasRoomForPeoplePage)
local getSideSheetVisibility = require(InExperienceSideSheet.Utils.getSideSheetVisibility)
local registerInGameMenuPeoplePageActions = require(InExperienceSideSheet.Utils.registerInGameMenuPeoplePageActions)

return function(a1)
    -- Line: 10
    -- upvalues: getSideSheetVisibility (val), getDidSideSheetOpenWithPeoplePage (val), getHasRoomForPeoplePage (val)
    -- upvalues: registerInGameMenuPeoplePageActions (val)
    -- types: a1: number
    local v1 = getSideSheetVisibility(false)
    local v2 = getDidSideSheetOpenWithPeoplePage(false)

    if v1 and v2 then
        if getHasRoomForPeoplePage(false, a1) then
            return false
        end

        registerInGameMenuPeoplePageActions.closePeoplePage(a1)

        return true
    end

    return false
end