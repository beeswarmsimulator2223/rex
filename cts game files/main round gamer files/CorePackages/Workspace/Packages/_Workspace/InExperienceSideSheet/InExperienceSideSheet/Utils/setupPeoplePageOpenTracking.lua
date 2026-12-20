-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceSideSheet.InExperienceSideSheet.Utils.setupPeoplePageOpenTracking
-- Decompile time: 4.21 ms

local InExperienceSideSheet = script:FindFirstAncestor("InExperienceSideSheet")
local GetSideSheetConfigStore = require(InExperienceSideSheet.Stores.GetSideSheetConfigStore)
local getDidSideSheetOpenWithPeoplePage = require(InExperienceSideSheet.Utils.getDidSideSheetOpenWithPeoplePage)
local getHasRoomForPeoplePage = require(InExperienceSideSheet.Utils.getHasRoomForPeoplePage)
local getSideSheetVisibility = require(InExperienceSideSheet.Utils.getSideSheetVisibility)
local doesMenuPageCloseSideSheet = require(InExperienceSideSheet.Utils.doesMenuPageCloseSideSheet)
local toggleSideSheet = require(InExperienceSideSheet.Utils.toggleSideSheet)
local FFlagKeepSideSheetOpenBesideMenu = (require(InExperienceSideSheet.Flags)).FFlagKeepSideSheetOpenBesideMenu
local u33 = {Players = true, peoplepage = true}
local u34 = false

return function(a1)
    -- Line: 37
    -- upvalues: u34 (ref), GetSideSheetConfigStore (val), u33 (val), getDidSideSheetOpenWithPeoplePage (val)
    -- upvalues: FFlagKeepSideSheetOpenBesideMenu (val), getHasRoomForPeoplePage (val), doesMenuPageCloseSideSheet (val)
    -- upvalues: toggleSideSheet (val), getSideSheetVisibility (val)
    -- types: a1: table
    if u34 then
        return
    end

    u34 = true
    local u5 = GetSideSheetConfigStore(false)

    local function isPeoplePage(a1) -- Line: 45; upvalues: u33 (upval); types: a1: string?
        return u33[a1 or ""] == true
    end

    local function updateIsPeoplePageOpen(a1_2)
        -- Line: 49
        -- upvalues: u5 (val), a1 (val), u33 (upval)
        -- types: a1_2: string?
        u5.setIsPeoplePageOpen(a1:GetVisibility() and u33[a1_2 or ""] == true)
    end

    a1.CurrentPageSignal:connect(function(a1_2)
        -- Line: 53
        -- upvalues: u33 (upval), getDidSideSheetOpenWithPeoplePage (upval), FFlagKeepSideSheetOpenBesideMenu (upval)
        -- upvalues: getHasRoomForPeoplePage (upval), doesMenuPageCloseSideSheet (upval), toggleSideSheet (upval)
        -- upvalues: u5 (val), a1 (val), getSideSheetVisibility (upval)
        -- types: a1_2: string?
        if u33[a1_2 or ""] == true or not getDidSideSheetOpenWithPeoplePage() then
            if FFlagKeepSideSheetOpenBesideMenu
                and doesMenuPageCloseSideSheet(a1_2)
                and a1:GetVisibility()
                and getSideSheetVisibility() then
                toggleSideSheet(false)
            end
        elseif FFlagKeepSideSheetOpenBesideMenu
            and getHasRoomForPeoplePage()
            and not doesMenuPageCloseSideSheet(a1_2) then
            u5.setDidSideSheetOpenWithPeoplePage(false)
        else
            toggleSideSheet(false)
        end

        u5.setIsPeoplePageOpen(a1:GetVisibility() and u33[a1_2 or ""] == true)
    end)

    a1.SettingsShowSignal:connect(function(a1_2)
        -- Line: 80
        -- upvalues: u5 (val), a1 (val), u33 (upval)
        -- types: a1_2: boolean
        if not a1_2 then
            u5.setIsPeoplePageOpen(false)
            return
        end

        local CurrentPage = if not a1.Pages then nil else a1.Pages.CurrentPage
        local Name = if not CurrentPage then nil else CurrentPage.Page.Name

        u5.setIsPeoplePageOpen(a1:GetVisibility() and u33[Name or ""] == true)
    end)
end