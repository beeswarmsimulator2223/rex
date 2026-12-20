-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ContactImporter.ContactImporter.dependencies
-- Decompile time: 4.17 ms

local Parent_2 = script.Parent
local Parent = Parent_2.Parent
local LuaSocialLibrariesDeps = require(Parent.LuaSocialLibrariesDeps)
local Lumberyak = require(Parent.Lumberyak)
local httpRequest = LuaSocialLibrariesDeps.httpRequest
local ShareLinksNetworking = require(Parent.ShareLinksNetworking)
local ShareLinksRodux = require(Parent.ShareLinksRodux)
local VirtualizedList = require(Parent.VirtualizedList)
local UrlBuilder = require(Parent.UrlBuilder)
local SocialLuaAnalytics = require(Parent.SocialLuaAnalytics)
local u33 = Lumberyak.Logger.new(nil, "ContactImporter"):new("ContactImporter Networking")
local v1 = game:DefineFastInt("ContactImporterHttpRetryCount", 3)
local v2 = httpRequest.config({
    requestFunction = function(a1, a2, a3) -- Line: 18; upvalues: u33 (val), httpRequest (val)
        u33:info("Fetching: {}", (string.format("[ requestMethod = %q, url = %q ]", a2, a1)))
        return httpRequest.requestFunctions.HttpRbxApi(a1, a2, a3)
    end,
    postRequestFunction = function(a1, a2) -- Line: 22; upvalues: u33 (val)
        u33:debug("Returned: {}", (string.format("[ requestMethod = %q, url = %q, statusCode = %s, body = %s ]", a2.requestMethod, a2.url, a1.StatusCode, a1.Body)))
    end,
    maxRetryCount = v1,
})
local RODUX_KEY = require(Parent_2.Common.Constants).RODUX_KEY
local v3 = LuaSocialLibrariesDeps.RoduxNetworking.config({keyPath = RODUX_KEY .. ".NetworkStatus", networkImpl = v2})
local v4 = (require(Parent.ContactsRodux)).config({keyPath = RODUX_KEY .. ".Contacts"})
local RoactAppExperiment = require(Parent.RoactAppExperiment)
local UIBlox = require(Parent.UIBlox)

return {
    SocialLuaAnalytics = SocialLuaAnalytics,
    Dash = require(Parent.Dash),
    UIBlox = UIBlox,
    Roact = require(Parent.Roact),
    RoactNavigation = require(Parent.RoactNavigation),
    Rodux = require(Parent.Rodux),
    ReactRoblox = require(Parent.ReactRoblox),
    RoactRodux = require(Parent.RoactRodux),
    LocalizationProvider = require(Parent.Localization).LocalizationProvider,
    withLocalization = require(Parent.Localization).withLocalization,
    Url = require(Parent.Http).Url,
    t = require(Parent.t),
    Promise = require(Parent.Promise),
    llama = LuaSocialLibrariesDeps.llama,
    memoize = require(Parent.AppCommonLib).memoize,
    RoduxNetworking = v3,
    enumerate = require(Parent.enumerate),
    IXPService = game:GetService("IXPService"),
    ShareLinksNetworking = ShareLinksNetworking.config({roduxNetworking = v3}),
    SocialLibraries = LuaSocialLibrariesDeps.SocialLibraries.config({}),
    SocialModalsCommon = require(Parent.SocialModalsCommon),
    NetworkingContacts = (require(Parent.ContactsNetworking)).config({roduxNetworking = v3}),
    NetworkingFriends = (require(Parent.FriendsNetworking)).config({roduxNetworking = v3}),
    NetworkingUserSettings = LuaSocialLibrariesDeps.NetworkingUserSettings.config({roduxNetworking = v3}),
    NetworkingAccountInformation = LuaSocialLibrariesDeps.NetworkingAccountInformation.config({roduxNetworking = v3}),
    NetworkingAccountSettings = LuaSocialLibrariesDeps.NetworkingAccountSettings.config({roduxNetworking = v3}),
    UrlBuilder = UrlBuilder.UrlBuilder,
    ContactsProtocol = require(Parent.ContactsProtocol).ContactsProtocol,
    SMSProtocol = require(Parent.SMSProtocol).SMSProtocol,
    PermissionsProtocol = require(Parent.PermissionsProtocol).PermissionsProtocol,
    RoduxContacts = v4,
    RoduxUserPermissions = LuaSocialLibrariesDeps.RoduxUserPermissions.config({keyPath = RODUX_KEY .. ".UserPermissions"}),
    ShareLinksRodux = ShareLinksRodux.config({keyPath = RODUX_KEY .. ".ShareLinks"}),
    AppStorageService = game:GetService("AppStorageService"),
    UserInputService = game:GetService("UserInputService"),
    ThrottleUserId = require(Parent.AppCommonLib).ThrottleUserId,
    getFStringSocialFriendsLayer = require(Parent.SharedFlags).getFStringSocialFriendsLayer,
    FFlagFontFaceSocialFriends = require(Parent.SharedFlags).FFlagFontFaceSocialFriends,
    Players = game:GetService("Players"),
    React = require(Parent.React),
    FlatList = VirtualizedList.FlatList,
    SectionList = VirtualizedList.SectionList,
    useSelector = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector,
    useDispatch = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch,
    usePrevious = require(Parent.RoactUtils).Hooks.usePrevious,
    useNavigation = require(Parent.Navigation).useNavigation,
    useLocalization = require(Parent.Localization).Hooks.useLocalization,
    useStyle = UIBlox.Core.Style.useStyle,
    useUserExperiment = RoactAppExperiment.useUserExperiment,
    useEffectOnce = require(Parent.RoactUtils).Hooks.useEffectOnce,
    DiscoverabilityOverlay = require(Parent.DiscoverabilityModal).DiscoverabilityOverlay,
    DiscoverabilityAnalytics = require(Parent.DiscoverabilityModal).Analytics,
    RoactExperimentProvider = RoactAppExperiment.Provider,
    UniversalAppPolicy = require(Parent.UniversalAppPolicy).UniversalAppPolicy,
    AmpUpsell = require(Parent.AmpUpsell),
    Foundation = require(Parent.Foundation),
}