-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FriendsLanding.FriendsLanding.dependencies
-- Decompile time: 4.30 ms

local Parent = script.Parent.Parent
local LuaSocialLibrariesDeps = require(Parent.LuaSocialLibrariesDeps)
local SocialLuaAnalytics = require(Parent.SocialLuaAnalytics)

require(Parent.React)

local v1 = require(Parent.Lumberyak).Logger.new(nil, "FriendsLanding")
local u23 = v1:new("FriendsLanding Networking")
local v2 = game:DefineFastInt("FriendsLandingHttpRetryCount", 3)
local CoreGui = game:GetService("CoreGui")
local Players = game:GetService("Players")
local LocalizationService = game:GetService("LocalizationService")
local TextService = game:GetService("TextService")
local Otter = require(Parent.Otter)
local getFStringSocialAddFriendsPageLayer = require(Parent.SharedFlags).getFStringSocialAddFriendsPageLayer
local getFStringSocialFriendsLandingLayer = require(Parent.SharedFlags).getFStringSocialFriendsLandingLayer
local getFStringSocialFriendsLayer = require(Parent.SharedFlags).getFStringSocialFriendsLayer
local ChallengeRequestWrapper = (require(Parent.GenericChallenges)).Middleware.ChallengeRequestWrapper
local v3 = game:DefineFastFlag("EnableFriendsLandingChallengeInterceptor", false)
local httpRequest = LuaSocialLibrariesDeps.httpRequest
local v4 = httpRequest.config({
    requestFunction = function(a1, a2, a3) -- Line: 28; upvalues: u23 (val), httpRequest (val)
        u23:info("Fetching: {}", (string.format("[ requestMethod = %q, url = %q ]", a2, a1)))
        return httpRequest.requestFunctions.RequestInternal(a1, a2, a3)
    end,
    postRequestFunction = function(a1, a2) -- Line: 32; upvalues: u23 (val)
        u23:debug("Returned: {}", (string.format("[ requestMethod = %q, url = %q, statusCode = %s, body = %s ]", a2.requestMethod, a2.url, a1.StatusCode, a1.Body)))
    end,
    maxRetryCount = v2,
})
local v5 = LuaSocialLibrariesDeps.RoduxNetworking.config({
    keyPath = "FriendsLanding.NetworkStatus",
    networkImpl = if not v3 then v4 else ChallengeRequestWrapper(v4),
})
local RoduxPresence = LuaSocialLibrariesDeps.RoduxPresence
local ContactImporter = require(Parent.ContactImporter)
local v6 = LuaSocialLibrariesDeps.SocialLibraries.config({})

return {
    Promise = require(Parent.Promise),
    llama = LuaSocialLibrariesDeps.llama,
    Roact = require(Parent.Roact),
    Rodux = require(Parent.Rodux),
    React = require(Parent.React),
    RoactNavigation = require(Parent.RoactNavigation),
    RoactRodux = require(Parent.RoactRodux),
    RoactAppExperiment = require(Parent.RoactAppExperiment),
    Logger = v1,
    Text = require(Parent.AppCommonLib).Text,
    t = require(Parent.t),
    UIBlox = require(Parent.UIBlox),
    withLocalization = require(Parent.Localization).withLocalization,
    memoize = require(Parent.AppCommonLib).memoize,
    enumerate = require(Parent.enumerate),
    LocalizationProvider = require(Parent.Localization).LocalizationProvider,
    Url = require(Parent.Http).Url,
    Lumberyak = require(Parent.Lumberyak),
    FormFactor = require(Parent.FormFactor).Enums.FormFactor,
    SocialLibraries = v6,
    SocialLuaAnalytics = SocialLuaAnalytics,
    ProfileQRCode = require(Parent.ProfileQRCode),
    SocialCommon = require(Parent.SocialCommon),
    ReactFocusNavigation = require(Parent.ReactFocusNavigation),
    FocusNavigationUtils = require(Parent.FocusNavigationUtils),
    InputHandlers = require(Parent.InputHandlers),
    BuilderIcons = require(Parent.BuilderIcons),
    Foundation = require(Parent.Foundation),
    UniversalAppPolicy = require(Parent.UniversalAppPolicy).UniversalAppPolicy,
    tutils = require(Parent.tutils),
    AnalyticsService = require(Parent.Analytics).Analytics.new(game:GetService("RbxAnalyticsService")),
    RoduxNetworking = v5,
    RoduxFriends = require(Parent.FriendsRodux).config({keyPath = "FriendsLanding.Friends"}),
    Dash = require(Parent.Dash),
    RoduxPresence = RoduxPresence.config({keyPath = "FriendsLanding.Presence"}),
    CoreGui = CoreGui,
    Players = Players,
    LocalizationService = LocalizationService,
    TextService = TextService,
    NetworkingFriendsEnums = require(Parent.FriendsNetworking).Enums,
    FriendsNetworking = (require(Parent.FriendsNetworking)).config({roduxNetworking = v5}),
    Otter = Otter,
    CollisionMatchers = LuaSocialLibrariesDeps.CollisionMatchers,
    getFStringSocialAddFriendsPageLayer = getFStringSocialAddFriendsPageLayer,
    getFStringSocialFriendsLandingLayer = getFStringSocialFriendsLandingLayer,
    getFStringSocialFriendsLayer = getFStringSocialFriendsLayer,
    FindFriendsModal = ContactImporter.FindFriendsModal,
    ContactsList = ContactImporter.ContactsList,
    ContactsRevokedAccessDialog = ContactImporter.ContactsRevokedAccessDialog,
    updateOptedInUsers = require(Parent.SocialModalsCommon).Utils.updateOptedInUsers,
    fetchOSPermissionsForContacts = require(Parent.ContactImporter).Utils.fetchOSPermissionsForContacts,
    PermissionsProtocol = require(Parent.PermissionsProtocol).PermissionsProtocol,
    AppStorageService = game:GetService("AppStorageService"),
    ContactImporterConstants = require(Parent.ContactImporter).Constants,
    ShowContactImporterParams = ContactImporter.ShowContactImporterParams,
    DiscoverabilityOverlay = require(Parent.DiscoverabilityModal).DiscoverabilityOverlay,
    DiscoverabilityAnalytics = require(Parent.DiscoverabilityModal).Analytics,
    Hooks = {useLocalization = require(Parent.Localization).Hooks.useLocalization},
    getRbxthumbWithTypeSizeAndOptions = require(Parent.UserLib).Utils.getRbxthumbWithTypeSizeAndOptions,
    UserLibConstants = require(Parent.UserLib).Utils.Constants,
    useFocusGuiObject = require(Parent.ReactFocusNavigation).useFocusGuiObject,
    AppHeaderBar = require(Parent.AppHeaderBar),
    GetFFlagFixConnectTabSearchBarHeight = require(Parent.SharedFlags).GetFFlagFixConnectTabSearchBarHeight,
}