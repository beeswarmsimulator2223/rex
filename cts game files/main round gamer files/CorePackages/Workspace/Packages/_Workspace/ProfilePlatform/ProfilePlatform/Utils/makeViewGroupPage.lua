-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Utils.makeViewGroupPage
-- Decompile time: 2.11 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local AppPage = require(Parent.RobloxAppEnums).AppPage

require(Parent.NavigationRodux)

local Responsive = require(Parent.Responsive)
local SocialLuaAnalytics = require(Parent.SocialLuaAnalytics)
local UrlBuilder = require(Parent.UrlBuilder).UrlBuilder
local TextKeys = require(ProfilePlatform.Common.TextKeys)
local FFlagEnableGroupOverviewPane = require(Parent.SharedFlags).FFlagEnableGroupOverviewPane
local FFlagEnableGroupSidebarSdui = (require(Parent.SharedFlags)).FFlagEnableGroupSidebarSdui
local Sources = SocialLuaAnalytics.Analytics.Enums.Sources

local function getEnterFrom(a1) -- Line: 20; upvalues: Sources (val); types: a1: string?
    if not a1 then
        return Sources.ProfilePlatform
    end

    if not string.find(a1, "^ExperienceDetailsPage") and not string.find(a1, "^GameDetails") then
        if a1 == "ItemDetailsPage" then
            return "catalog"
        end

        return Sources.ProfilePlatform
    end

    return "games"
end

return function(a1, a2, a3)
    -- Line: 34
    -- upvalues: Responsive (val), FFlagEnableGroupOverviewPane (val), AppPage (val), Sources (val)
    -- upvalues: FFlagEnableGroupSidebarSdui (val), UrlBuilder (val), TextKeys (val)
    -- types: a1: string, a2: function?, a3: string?
    local v1 = (Responsive.GetInputModeStore(false).getPreferredInputType(false))
        == Responsive.Input.Directional

    if FFlagEnableGroupOverviewPane and not v1 then
        local v2 = {name = AppPage.Groups}
        local v3 = {groupId = a1, source = Sources.ProfilePlatform}
        v3.enterFrom = if not FFlagEnableGroupSidebarSdui then
            nil
        else
            if not a3 then
                Sources.ProfilePlatform
            else
                if string.find(a3, "^ExperienceDetailsPage") then
                    "games"
                else
                    if not string.find(a3, "^GameDetails") then
                        if a3 ~= "ItemDetailsPage" then Sources.ProfilePlatform else "catalog"
                    else
                        "games"
        v2.extraProps = v3

        return v2
    end

    return {
        name = AppPage.GenericWebPage,
        detail = UrlBuilder.user.group({groupId = a1}),
        extraProps = {titleKey = TextKeys.Community, onClose = a2},
    }
end