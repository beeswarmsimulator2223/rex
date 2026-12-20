-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Ads.getAdsManagerUrl
-- Decompile time: 2.77 ms

local Parent = (script:FindFirstAncestor("BuildExperience")).Parent
local UrlBuilder = require(Parent.UrlBuilder).UrlBuilder
local u12 = UrlBuilder.fromString("create:advertise")
local u15 = UrlBuilder.fromString("create:advertise/manage")

local function getDefaultAdsManagerUrl() -- Line: 9; upvalues: u12 (val)
    return u12()
end

return {
    getDefaultAdsManagerUrl = getDefaultAdsManagerUrl,
    getAdsManagerUrl = function(a1)
        -- Line: 13
        -- upvalues: getDefaultAdsManagerUrl (val), UrlBuilder (val), u15 (val)
        -- types: a1: number?
        if a1 ~= nil and not (a1 <= 0) then
            return UrlBuilder.addQueryString(
                u15(),
                {universeId = a1}
            )
        end

        return getDefaultAdsManagerUrl()
    end,
}