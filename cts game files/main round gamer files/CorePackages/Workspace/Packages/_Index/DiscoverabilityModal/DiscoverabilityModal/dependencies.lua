-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.DiscoverabilityModal.DiscoverabilityModal.dependencies
-- Decompile time: 2.43 ms

local Parent_2 = script.Parent
local Parent = Parent_2.Parent
local LuaSocialLibrariesDeps = require(Parent.LuaSocialLibrariesDeps)
local RoduxNetworking = LuaSocialLibrariesDeps.RoduxNetworking
local Lumberyak = require(Parent.Lumberyak)
local httpRequest = LuaSocialLibrariesDeps.httpRequest
local u19 = Lumberyak.Logger.new(nil, "DiscoverabilityModal"):new("DiscoverabilityModal Networking")
local v1 = game:DefineFastInt("DiscoverabilityModalHttpRetryCount", 3)
local v2 = httpRequest.config({
    requestFunction = function(a1, a2, a3) -- Line: 13; upvalues: u19 (val), httpRequest (val)
        u19:info("Fetching: {}", (string.format("[ requestMethod = %q, url = %q ]", a2, a1)))
        return httpRequest.requestFunctions.HttpRbxApi(a1, a2, a3)
    end,
    postRequestFunction = function(a1, a2) -- Line: 17; upvalues: u19 (val)
        u19:debug("Returned: {}", (string.format("[ requestMethod = %q, url = %q, statusCode = %s, body = %s ]", a2.requestMethod, a2.url, a1.StatusCode, a1.Body)))
    end,
    maxRetryCount = v1,
})
local RODUX_KEY = require(Parent_2.Common.Constants).RODUX_KEY
local v3 = RoduxNetworking.config({keyPath = RODUX_KEY .. ".NetworkStatus", networkImpl = v2})
local SocialLuaAnalytics = require(Parent.SocialLuaAnalytics)
local SharedFlags = require(Parent.SharedFlags)

return {
    AppStorageService = game:GetService("AppStorageService"),
    SocialLuaAnalytics = SocialLuaAnalytics,
    Dash = require(Parent.Dash),
    UIBlox = require(Parent.UIBlox),
    Foundation = require(Parent.Foundation),
    Roact = require(Parent.Roact),
    RoactRodux = require(Parent.RoactRodux),
    Rodux = require(Parent.Rodux),
    React = require(Parent.React),
    ContactsProtocol = require(Parent.ContactsProtocol).ContactsProtocol,
    Promise = require(Parent.Promise),
    enumerate = require(Parent.enumerate),
    RoactNavigation = require(Parent.RoactNavigation),
    rolloutByApplicationId = require(Parent.AppCommonLib).rolloutByApplicationId,
    RoduxNetworking = v3,
    SocialLibraries = LuaSocialLibrariesDeps.SocialLibraries.config({}),
    SocialModalsCommon = require(Parent.SocialModalsCommon),
    PermissionsProtocol = require(Parent.PermissionsProtocol).PermissionsProtocol,
    NetworkingUserSettings = LuaSocialLibrariesDeps.NetworkingUserSettings.config({roduxNetworking = v3}),
    RoduxUserPermissions = LuaSocialLibrariesDeps.RoduxUserPermissions.config({keyPath = RODUX_KEY .. ".UserPermissions"}),
    LocalizationProvider = require(Parent.Localization).LocalizationProvider,
    Hooks = {
        useLocalization = require(Parent.Localization).Hooks.useLocalization,
        useNavigation = require(Parent.Navigation).useNavigation,
        useSelector = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector,
        useDispatch = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch,
    },
    getFStringSocialProfileLayer = SharedFlags.getFStringSocialProfileLayer,
}