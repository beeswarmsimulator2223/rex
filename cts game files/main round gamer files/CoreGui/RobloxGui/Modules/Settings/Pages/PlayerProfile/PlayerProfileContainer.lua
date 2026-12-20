-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Settings.Pages.PlayerProfile.PlayerProfileContainer
-- Decompile time: 5.45 ms

local CorePackages = game:GetService("CorePackages")
local React = require(CorePackages.Packages.React)
local Rodux = require(CorePackages.Packages.Rodux)
local RoactRodux = require(CorePackages.Packages.RoactRodux)
local View = (require(CorePackages.Packages.Foundation)).View
local Responsive = require(CorePackages.Workspace.Packages.Responsive)
local CoreScriptsRootProvider = require(CorePackages.Workspace.Packages.CoreScriptsRoactCommon).CoreScriptsRootProvider
local RoactAppPolicy = require(CorePackages.Workspace.Packages.UniversalAppPolicy).RoactAppPolicy
local AppFeaturePolicies = require(CorePackages.Workspace.Packages.UniversalAppPolicy).AppFeaturePolicies
local ChatPolicies = require(CorePackages.Workspace.Packages.SocialPolicies).ChatPolicies
local AvatarPolicies = require(CorePackages.Workspace.Packages.AvatarPolicies).AvatarPolicies
local SharePolicies = require(CorePackages.Workspace.Packages.SocialPolicies).SharePolicies
local ShareTargetGamePolicies = require(CorePackages.Workspace.Packages.SocialPolicies).ShareTargetGamePolicies
local Enums = require(CorePackages.Workspace.Packages.ProfilePlatform.Enums)
local installReducer = require(CorePackages.Workspace.Packages.ProfilePlatform.installReducer)
local Constants = require(CorePackages.Workspace.Packages.ProfilePlatform.Constants)
local ProfileTypes = Enums.ProfileTypes
local ProfileWrapperContext = require(CorePackages.Workspace.Packages.ProfilePlatform.ProfileWrapperContext)
local PlayerProfile = require(script.Parent.PlayerProfile)

local function createStore(a1) -- Line: 29; upvalues: Rodux (val), Constants (val), installReducer (val)
    local combineReducers = Rodux.combineReducers
    local v1 = {}
    v1[Constants.RODUX_KEY] = (installReducer())

    return Rodux.Store.new(
        combineReducers(v1),
        a1 or {},
        {Rodux.thunkMiddleware}
    )
end

return function(a1)
    -- Line: 42
    -- upvalues: React (val), RoactAppPolicy (val), AppFeaturePolicies (val), ChatPolicies (val), AvatarPolicies (val)
    -- upvalues: SharePolicies (val), ShareTargetGamePolicies (val), ProfileWrapperContext (val), ProfileTypes (val)
    -- upvalues: Enums (val), CoreScriptsRootProvider (val), RoactRodux (val), createStore (val), Responsive (val)
    -- upvalues: View (val), PlayerProfile (val)
    -- types: a1: table
    local v1 = React.useRef(nil)
    return React.createElement(
        RoactAppPolicy.Provider,
        {
            policy = {
                AppFeaturePolicies,
                ChatPolicies,
                AvatarPolicies,
                SharePolicies,
                ShareTargetGamePolicies,
            },
        },
        {
            ProfileWrapperProvider = React.createElement(
                ProfileWrapperContext.Provider,
                {
                    value = {
                        profileId = tostring(a1.userId),
                        profileType = ProfileTypes.User,
                        sourceInfo = {
                            contextualInfoType = "",
                            source = Enums.Sources.InExperienceProfile,
                        },
                        navigateTo = {
                            qRCodePage = function() -- Line: 63
                            end,
                            previousView = function(a1) -- Line: 64; types: a1: boolean
                            end,
                            itemDetails = function(a1) -- Line: 65
                            end,
                            itemOrBundleDetails = function(a1, a2) -- Line: 66
                            end,
                            catalogSearch = function(a1) -- Line: 67
                            end,
                            tryOnItem = function(a1, a2, a3, a4)
                                -- Line: 68
                                -- types: a1: string, a2: string, a3: string?, a4: string?
                            end,
                            inspectAvatar = a1.inspectAvatar,
                            editUsername = function() -- Line: 76
                            end,
                            openLeaveRobloxAlertUIBlox = function(a1) -- Line: 77; types: a1: function
                            end,
                            closeLeaveRobloxAlert = function() -- Line: 78
                            end,
                        },
                        externalAnalytics = {catalogAnalytics = {}},
                    },
                },
                {
                    CoreScriptsRootProvider = React.createElement(
                        CoreScriptsRootProvider,
                        {},
                        {
                            RoduxStore = React.createElement(
                                RoactRodux.StoreProvider,
                                {store = createStore()},
                                {
                                    ResponsiveProvider = React.createElement(
                                        Responsive.ContainerRef.Provider,
                                        {value = v1},
                                        {
                                            PlayerProfileContainer = React.createElement(
                                                View,
                                                {tag = "size-full", ref = v1},
                                                {PlayerProfile = React.createElement(
                                                    PlayerProfile,
                                                    {userId = a1.userId, closePage = a1.closePage}
                                                )}
                                            ),
                                        }
                                    ),
                                }
                            ),
                        }
                    ),
                }
            ),
        }
    )
end