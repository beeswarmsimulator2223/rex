-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceSideSheet.InExperienceSideSheet.Utils.registerInGameMenuPeoplePageActions
-- Decompile time: 1.65 ms

local InExperienceSideSheet = script:FindFirstAncestor("InExperienceSideSheet")
local u5 = nil
local u6 = nil
local u7 = nil
local u8 = nil

return {
    registerOpenPeoplePage = function(a1) -- Line: 9; upvalues: u5 (ref); types: a1: function
        u5 = a1
    end,
    registerClosePeoplePage = function(a1) -- Line: 12; upvalues: u6 (ref); types: a1: function
        u6 = a1
    end,
    openPeoplePage = function() -- Line: 15; upvalues: u5 (ref)
        if u5 then
            u5()
        end
    end,
    registerCloseMenuShownBesideSideSheet = function(a1) -- Line: 20; upvalues: u7 (ref); types: a1: function
        u7 = a1
    end,
    closeMenuShownBesideSideSheet = function() -- Line: 25; upvalues: u7 (ref)
        if u7 then
            u7()
        end
    end,
    registerCloseWindowShownBesideSideSheet = function(a1) -- Line: 31; upvalues: u8 (ref); types: a1: function
        u8 = a1
    end,
    closeWindowShownBesideSideSheet = function() -- Line: 34; upvalues: u8 (ref)
        if u8 then
            u8()
        end
    end,
    closePeoplePage = function(a1) -- Line: 41; upvalues: InExperienceSideSheet (val), u6 (ref); types: a1: number?
        if a1 ~= nil
            and require(InExperienceSideSheet.Flags.FFlagClosePeoplePageWhenNoRoomBesideSideSheet)
            and not require(InExperienceSideSheet.Utils.getHasRoomForPeoplePage)(false, a1) then
            require(InExperienceSideSheet.Stores.GetSideSheetConfigStore)(false).setDidSideSheetOpenWithPeoplePage(false)
        end

        if u6 then
            u6()
        end
    end,
}