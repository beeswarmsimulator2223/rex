-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceSideSheet.InExperienceSideSheet.Utils.setupInGameMenuPeoplePageActions
-- Decompile time: 1.75 ms

local InExperienceSideSheet = script:FindFirstAncestor("InExperienceSideSheet")
local registerInGameMenuPeoplePageActions = require(InExperienceSideSheet.Utils.registerInGameMenuPeoplePageActions)

return function(a1) -- Line: 23; upvalues: registerInGameMenuPeoplePageActions (val); types: a1: table
    registerInGameMenuPeoplePageActions.registerOpenPeoplePage(function() -- Line: 24; upvalues: a1 (val)
        local PlayersPage = a1.PlayersPage

        if PlayersPage == nil then
            return
        end

        if a1:GetVisibility() then
            a1:SwitchToPage(PlayersPage, true, 1)
            return
        end

        a1:SetVisibility(true, false, PlayersPage)
    end)

    registerInGameMenuPeoplePageActions.registerClosePeoplePage(function() -- Line: 37; upvalues: a1 (val)
        local PlayersPage = a1.PlayersPage
        local Pages = a1.Pages

        if a1:GetVisibility()
            and PlayersPage ~= nil
            and Pages ~= nil
            and Pages.CurrentPage == PlayersPage then
            a1:SetVisibility(false)
        end
    end)
end