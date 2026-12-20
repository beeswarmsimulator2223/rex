-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.App.useIsChatBesideSideSheet
-- Decompile time: 1.09 ms

local Parent = script:FindFirstAncestor("AppChat").Parent
local useSignalState = require(Parent.SignalsReact).useSignalState
local FFlagKeepSideSheetOpenBesideMenu = require(Parent.SharedFlags).FFlagKeepSideSheetOpenBesideMenu

return function() -- Line: 9; upvalues: FFlagKeepSideSheetOpenBesideMenu (val), Parent (val), useSignalState (val)
    if not FFlagKeepSideSheetOpenBesideMenu then
        return false
    end

    local ConnectDropdown = (require(Parent.InExperienceSideSheetStore.Constants)).IntegrationIds.ConnectDropdown

    return useSignalState(require(Parent.InExperienceSideSheetStore.windowShownBesideSideSheet).getWindowShownBesideSideSheet)
        == ConnectDropdown
end