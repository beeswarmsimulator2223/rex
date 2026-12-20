-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.NavigationRodux.NavigationRodux.Thunks.NavigateDownToGroups
-- Decompile time: 1.06 ms

local NavigationRodux = script:FindFirstAncestor("NavigationRodux")
local Parent = NavigationRodux.Parent
local GetFFlagUseCommunitiesTranslation = (require(Parent.SharedFlags)).GetFFlagUseCommunitiesTranslation
local NavigateDown = require(NavigationRodux.Thunks.NavigateDown)
local RobloxAppEnums = require(Parent.RobloxAppEnums)
local UrlBuilder_2 = require(Parent.UrlBuilder)
local t = require(Parent.t)
local AppPage = RobloxAppEnums.AppPage
local UrlBuilder = UrlBuilder_2.UrlBuilder

return function(a1)
    -- Line: 14
    -- upvalues: t (val), NavigateDown (val), AppPage (val), UrlBuilder (val), GetFFlagUseCommunitiesTranslation (val)
    assert(t.callback(a1) or t.none(a1), "")
    return NavigateDown({
        name = AppPage.GenericWebPage,
        detail = UrlBuilder.static.groups(),
        extraProps = {
            titleKey = if not GetFFlagUseCommunitiesTranslation() then
                "CommonUI.Features.Label.sGroups"
            else
                "CommonUI.Features.Label.Groups",
            onClose = a1,
        },
    })
end