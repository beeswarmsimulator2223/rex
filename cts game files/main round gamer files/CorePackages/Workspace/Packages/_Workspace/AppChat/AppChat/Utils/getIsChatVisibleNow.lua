-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Utils.getIsChatVisibleNow
-- Decompile time: 1.25 ms

local Parent = script:FindFirstAncestor("AppChat").Parent
local AppPage = require(Parent.RobloxAppEnums).AppPage
local FFlagSignalsNavP3hMisc = require(Parent.SharedFlags).FFlagSignalsNavP3hMisc
local GetLegacyNavigationStore = if not FFlagSignalsNavP3hMisc then
    nil
else
    require(Parent.NavigationRodux).GetLegacyNavigationStore
local isNavigationAvailable = if not FFlagSignalsNavP3hMisc then
    nil
else
    require(Parent.RobloxAppNavigation).isNavigationAvailable

return {
    getIsChatVisibleNow = function() -- Line: 29; upvalues: isNavigationAvailable (val), GetLegacyNavigationStore (val), AppPage (val)
        if not isNavigationAvailable() then
            return true
        end

        return (GetLegacyNavigationStore(false).getCurrentPageName(false)) == AppPage.Chat
    end,
    isChatVisible = function(a1) -- Line: 22; upvalues: isNavigationAvailable (val), GetLegacyNavigationStore (val), AppPage (val)
        if not isNavigationAvailable() then
            return true
        end

        return (GetLegacyNavigationStore(false).getCurrentPageName(a1)) == AppPage.Chat
    end,
}