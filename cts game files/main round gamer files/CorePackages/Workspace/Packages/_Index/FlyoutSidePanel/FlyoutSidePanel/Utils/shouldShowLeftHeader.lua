-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FlyoutSidePanel.FlyoutSidePanel.Utils.shouldShowLeftHeader
-- Decompile time: 1.18 ms

local Parent = script:FindFirstAncestor("FlyoutSidePanel").Parent
local AppPage = require(Parent.RobloxAppEnums).AppPage
local NavigationRodux = require(Parent.NavigationRodux)
local FFlagAppIaHomeSubTab = (require(Parent.SharedFlags)).FFlagAppIaHomeSubTab

return function(a1, a2, a3) -- Line: 13; upvalues: AppPage (val), FFlagAppIaHomeSubTab (val), NavigationRodux (val)
    local v1 = true

    if a1 ~= AppPage.Home then
        v1 = true

        if a1 ~= AppPage.Games then
            v1 = FFlagAppIaHomeSubTab and a1 == NavigationRodux.Constants.HomeContainerName
        end
    end

    local v2 = true

    if a2 ~= AppPage.Home then
        v2 = a2 == AppPage.Games
    end

    if not v1 and not v2 then
        return false
    end

    if not v1 or not (a2 == a1) then
        return true
    end

    local v3 = v1 and a2 == AppPage.GameDetail

    return if v2 then not a3 else v3 and not a3
end