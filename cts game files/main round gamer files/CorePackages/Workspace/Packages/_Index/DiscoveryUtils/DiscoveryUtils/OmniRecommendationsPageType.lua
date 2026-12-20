-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.DiscoveryUtils.DiscoveryUtils.OmniRecommendationsPageType
-- Decompile time: 0.52 ms

local Parent = (script:FindFirstAncestor("DiscoveryUtils")).Parent
local AppPage = require(Parent.RobloxAppEnums).AppPage
local u10 = {PAGE_TYPE_HOME = "Home"}

return {
    toAppPage = function(a1) -- Line: 9; upvalues: u10 (val), AppPage (val); types: a1: string
        if a1 == u10.PAGE_TYPE_HOME then
            return AppPage.Home
        end

        return nil
    end,
    fromAppPage = function(a1) -- Line: 16; upvalues: AppPage (val), u10 (val); types: a1: string
        if a1 == AppPage.Home then
            return u10.PAGE_TYPE_HOME
        end

        return nil
    end,
    OmniRecommendationsPageType = u10,
}