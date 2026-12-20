-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceSideSheet.InExperienceSideSheet.Utils.closePeoplePageOpenedWithSideSheet
-- Decompile time: 0.70 ms

local InExperienceSideSheet = script:FindFirstAncestor("InExperienceSideSheet")
local getDidSideSheetOpenWithPeoplePage = require(InExperienceSideSheet.Utils.getDidSideSheetOpenWithPeoplePage)
local registerInGameMenuPeoplePageActions = require(InExperienceSideSheet.Utils.registerInGameMenuPeoplePageActions)

return function()
    -- Line: 8
    -- upvalues: getDidSideSheetOpenWithPeoplePage (val), registerInGameMenuPeoplePageActions (val)
    if getDidSideSheetOpenWithPeoplePage() then
        registerInGameMenuPeoplePageActions.closePeoplePage()
    end
end