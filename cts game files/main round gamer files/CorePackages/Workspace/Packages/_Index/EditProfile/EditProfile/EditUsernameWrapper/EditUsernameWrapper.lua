-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.EditProfile.EditProfile.EditUsernameWrapper.EditUsernameWrapper
-- Decompile time: 3.30 ms

local EditProfile = script:FindFirstAncestor("EditProfile")
local HttpService = game:GetService("HttpService")
local Parent = EditProfile.Parent
local FFlagUserProfilePlatformProfile = require(Parent.SharedFlags).FFlagUserProfilePlatformProfile
local React = require(Parent.React)
local RoactNavigation = require(Parent.RoactNavigation)
local JavascriptHybrid = (require(EditProfile.Common.Constants)).JavascriptHybrid
local UrlBuilder = (require(Parent.UrlBuilder)).UrlBuilder
local UserProfiles = require(Parent.UserProfiles)
local useLocalUserId = require(Parent.RobloxAppHooks).useLocalUserId
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local TextKeys = require(EditProfile.Common.TextKeys)
local Analytics = require(EditProfile.Analytics)
local EventNames = Analytics.EventNames
local useAnalytics = Analytics.useAnalytics

return RoactNavigation.withNavigation(function(a1)
    -- Line: 30
    -- upvalues: useLocalUserId (val), UserProfiles (val), FFlagUserProfilePlatformProfile (val), useLocalization (val)
    -- upvalues: TextKeys (val), useAnalytics (val), JavascriptHybrid (val), EventNames (val), React (val)
    -- upvalues: UrlBuilder (val), HttpService (val)
    -- types: a1: table
    local v1 = useLocalUserId()
    local useUserProfilesFetch = UserProfiles.Hooks.useUserProfilesFetch
    local v2 = {userIds = {v1}}
    local userProfilesBasicNamesByUserIds = if not FFlagUserProfilePlatformProfile then
        UserProfiles.Queries.userProfilesAllNamesByUserIds
    else
        UserProfiles.Queries.userProfilesBasicNamesByUserIds
    v2.query = userProfilesBasicNamesByUserIds
    local u19 = useUserProfilesFetch(v2)
    local u24 = useLocalization({updated = TextKeys.UsernameUpdated})
    local u26 = useAnalytics()

    local function getFeatureStringFromHybridEvent(a1) -- Line: 44; upvalues: JavascriptHybrid (upval)
        if a1.moduleID == JavascriptHybrid.Module.Navigation
            and a1.functionName == JavascriptHybrid.Function.navigateToFeature
            and a1.params
            and a1.params.params then
            return a1.params.params.feature
        end

        return nil
    end

    local function isCloseEditUsername(a1) -- Line: 69; upvalues: JavascriptHybrid (upval)
        return (if a1.moduleID ~= JavascriptHybrid.Module.Navigation then
            nil
        else
            if a1.functionName ~= JavascriptHybrid.Function.navigateToFeature then
                nil
            else
                if not a1.params then
                    nil
                else
                    if not a1.params.params then nil else a1.params.params.feature)
            == JavascriptHybrid.Feature.CloseUpdateUsernameModal
    end

    local function isCompletedEditUsername(a1) -- Line: 74; upvalues: JavascriptHybrid (upval)
        return (if a1.moduleID ~= JavascriptHybrid.Module.Navigation then
            nil
        else
            if a1.functionName ~= JavascriptHybrid.Function.navigateToFeature then
                nil
            else
                if not a1.params then
                    nil
                else
                    if not a1.params.params then nil else a1.params.params.feature)
            == JavascriptHybrid.Feature.UpdateUsernameModalSuccess
    end

    local function updateUsername() -- Line: 79; upvalues: u19 (val), u26 (val), EventNames (upval)
        u19.refetch()
        u26.fireAnalyticsEvent(EventNames.UsernameSaved)
    end

    return React.createElement(
        a1.BrowserWrapperComponent,
        {
            isVisible = true,
            webViewVisible = true,
            modal = false,
            isGenericWebview = true,
            url = UrlBuilder.static.settings.account() .. "?changeusername",
            javaScriptCallback = function(a1_2)
                -- Line: 91
                -- upvalues: HttpService (upval), JavascriptHybrid (upval), u19 (val), u26 (val), EventNames (upval)
                -- upvalues: a1 (val), u24 (val)
                local v1 = HttpService:JSONDecode(a1_2)

                if not ((if v1.moduleID ~= JavascriptHybrid.Module.Navigation then
                    nil
                else
                    if v1.functionName ~= JavascriptHybrid.Function.navigateToFeature then
                        nil
                    else
                        if not v1.params then
                            nil
                        else
                            if not v1.params.params then
                                nil
                            else
                                v1.params.params.feature)
                    == JavascriptHybrid.Feature.UpdateUsernameModalSuccess) then
                    if (if v1.moduleID ~= JavascriptHybrid.Module.Navigation then
                        nil
                    else
                        if v1.functionName ~= JavascriptHybrid.Function.navigateToFeature then
                            nil
                        else
                            if not v1.params then
                                nil
                            else
                                if not v1.params.params then
                                    nil
                                else
                                    v1.params.params.feature)
                        == JavascriptHybrid.Feature.CloseUpdateUsernameModal then
                        a1.navigation.goBack()
                    end

                    return
                end

                u19.refetch()
                u26.fireAnalyticsEvent(EventNames.UsernameSaved)

                if a1.onUsernameChanged then
                    a1.onUsernameChanged()
                end

                a1.navigation.goBack()
                a1.showToast(u24.updated)
            end,
        }
    )
end)