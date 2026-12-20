-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceSideSheet.InExperienceSideSheet.Utils.setupMenuBesideSideSheet
-- Decompile time: 3.06 ms

local InExperienceSideSheet = script:FindFirstAncestor("InExperienceSideSheet")
local GetSideSheetConfigStore = require(InExperienceSideSheet.Stores.GetSideSheetConfigStore)
local getHasRoomForPeoplePage = require(InExperienceSideSheet.Utils.getHasRoomForPeoplePage)
local getSideSheetVisibility = require(InExperienceSideSheet.Utils.getSideSheetVisibility)
local registerInGameMenuPeoplePageActions = require(InExperienceSideSheet.Utils.registerInGameMenuPeoplePageActions)
local doesMenuPageCloseSideSheet = require(InExperienceSideSheet.Utils.doesMenuPageCloseSideSheet)

return function(a1)
    -- Line: 25
    -- upvalues: registerInGameMenuPeoplePageActions (val), GetSideSheetConfigStore (val), getSideSheetVisibility (val)
    -- upvalues: getHasRoomForPeoplePage (val), doesMenuPageCloseSideSheet (val)
    -- types: a1: table
    registerInGameMenuPeoplePageActions.registerCloseMenuShownBesideSideSheet(function()
        -- Line: 26
        -- upvalues: a1 (val), GetSideSheetConfigStore (upval), getSideSheetVisibility (upval)
        -- upvalues: getHasRoomForPeoplePage (upval), doesMenuPageCloseSideSheet (upval)
        local CurrentPage, Name, Pages

        if not a1:GetVisibility() then
            return
        end

        local v1 = GetSideSheetConfigStore(false)
        local v2 = getSideSheetVisibility(false)

        if v2 then
            if not getHasRoomForPeoplePage() then
                return
            end

            Pages = a1.Pages
            CurrentPage = if not Pages then nil else Pages.CurrentPage
            Name = if not CurrentPage then nil else CurrentPage.Page.Name

            v1.setIsMenuShownBesideSideSheet(false)

            if doesMenuPageCloseSideSheet(Name) then
                return
            end

            v1.setDidSideSheetOpenWithPeoplePage(false)

            if v2 then
                a1:ReplaceWithWindowBesideSideSheet()
                return
            end

            a1:CloseForSideSheet()

            return
        end

        if not v1.getIsMenuShownBesideSideSheet(false) then
            return
        end

        Pages = a1.Pages
        CurrentPage = if not Pages then nil else Pages.CurrentPage
        Name = if not CurrentPage then nil else CurrentPage.Page.Name

        v1.setIsMenuShownBesideSideSheet(false)

        if doesMenuPageCloseSideSheet(Name) then
            return
        end

        v1.setDidSideSheetOpenWithPeoplePage(false)

        if v2 then
            a1:ReplaceWithWindowBesideSideSheet()
            return
        end

        a1:CloseForSideSheet()
    end)
end