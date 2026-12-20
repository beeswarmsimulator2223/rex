-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceSideSheet.InExperienceSideSheet.Utils.toggleSideSheet
-- Decompile time: 1.86 ms

local InExperienceSideSheet = script:FindFirstAncestor("InExperienceSideSheet")
local Parent = InExperienceSideSheet.Parent
local GetDrawerVisibleStore = require(Parent.Drawer).Stores.GetDrawerVisibleStore
local Flags = require(InExperienceSideSheet.Flags)
local GetSideSheetConfigStore = require(InExperienceSideSheet.Stores.GetSideSheetConfigStore)
local getHasRoomForPeoplePage = require(InExperienceSideSheet.Utils.getHasRoomForPeoplePage)
local registerInGameMenuPeoplePageActions = require(InExperienceSideSheet.Utils.registerInGameMenuPeoplePageActions)
local FFlagSideSheetOpenPeoplePage = Flags.FFlagSideSheetOpenPeoplePage

return function(a1)
    -- Line: 13
    -- upvalues: GetDrawerVisibleStore (val), FFlagSideSheetOpenPeoplePage (val), getHasRoomForPeoplePage (val)
    -- upvalues: GetSideSheetConfigStore (val), registerInGameMenuPeoplePageActions (val)
    -- types: a1: boolean
    local u3 = GetDrawerVisibleStore(false)
    local v1 = FFlagSideSheetOpenPeoplePage and a1 and getHasRoomForPeoplePage()

    if FFlagSideSheetOpenPeoplePage and a1 then
        GetSideSheetConfigStore(false).setDidSideSheetOpenWithPeoplePage(v1)
    end

    u3.setDrawerVisible(a1)

    if v1 then
        task.delay(
            0,
            function() -- Line: 29; upvalues: u3 (val), registerInGameMenuPeoplePageActions (upval)
                if u3.getDrawerVisible(false) then
                    registerInGameMenuPeoplePageActions.openPeoplePage()
                end
            end
        )
    end
end