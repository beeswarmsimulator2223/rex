-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SetAlias.SetAlias.dependencies
-- Decompile time: 2.69 ms

local Parent_2 = script.Parent
local Parent = Parent_2.Parent
local LuaSocialLibrariesDeps = require(Parent.LuaSocialLibrariesDeps)
local RODUX_KEY = require(Parent_2.Common.Constants).RODUX_KEY
local RoduxNetworking = LuaSocialLibrariesDeps.RoduxNetworking
local Lumberyak = require(Parent.Lumberyak)
local httpRequest = LuaSocialLibrariesDeps.httpRequest
local u26 = (Lumberyak.Logger.new(nil, RODUX_KEY)):new(RODUX_KEY .. " Networking")
local v1 = game:DefineFastInt("SetAliasHttpRetryCount", 3)
local v2 = httpRequest.config({
    requestFunction = function(a1, a2, a3) -- Line: 14; upvalues: u26 (val), httpRequest (val)
        u26:info("Fetching: {}", (string.format("[ requestMethod = %q, url = %q ]", a2, a1)))
        return httpRequest.requestFunctions.HttpRbxApi(a1, a2, a3)
    end,
    postRequestFunction = function(a1, a2) -- Line: 18; upvalues: u26 (val)
        u26:debug("Returned: {}", (string.format("[ requestMethod = %q, url = %q, statusCode = %s, body = %s ]", a2.requestMethod, a2.url, a1.StatusCode, a1.Body)))
    end,
    maxRetryCount = v1,
})
local v3 = RoduxNetworking.config({keyPath = RODUX_KEY .. ".NetworkStatus", networkImpl = v2})
local SocialLuaAnalytics = require(Parent.SocialLuaAnalytics)

return {
    AppStorageService = game:GetService("AppStorageService"),
    Analytics = require(Parent.Analytics),
    SocialLuaAnalytics = SocialLuaAnalytics,
    Dash = require(Parent.Dash),
    UIBlox = require(Parent.UIBlox),
    Roact = require(Parent.Roact),
    RoactRodux = require(Parent.RoactRodux),
    RoactNavigation = require(Parent.RoactNavigation),
    Rodux = require(Parent.Rodux),
    React = require(Parent.React),
    ContactsProtocol = require(Parent.ContactsProtocol).ContactsProtocol,
    Promise = require(Parent.Promise),
    enumerate = require(Parent.enumerate),
    UserProfiles = require(Parent.UserProfiles),
    RoactFitComponents = LuaSocialLibrariesDeps.RoactFitComponents,
    RoduxNetworking = v3,
    NetworkingAliases = LuaSocialLibrariesDeps.NetworkingAliases.config({roduxNetworking = v3}),
    RoduxAliases = LuaSocialLibrariesDeps.RoduxAliases.config({keyPath = RODUX_KEY .. ".Aliases"}),
    SocialLibraries = LuaSocialLibrariesDeps.SocialLibraries.config({}),
    LocalizationProvider = require(Parent.Localization).LocalizationProvider,
    Hooks = {
        useEffectOnMount = require(Parent.RoactUtils).Hooks.useEffectOnMount,
        useLocalization = require(Parent.Localization).Hooks.useLocalization,
        useSelector = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector,
        useDispatch = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch,
        useLocalUserId = require(Parent.RobloxAppHooks).useLocalUserId,
    },
    Foundation = require(Parent.Foundation),
}