-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.DiscoverabilityModal.DiscoverabilityModal.Components.DiscoverabilityOverlay.DiscoverabilityOverlayContainer
-- Decompile time: 9.72 ms

local Parent = script.Parent.Parent.Parent
local dependencies = require(Parent.dependencies)
local Parent_2 = Parent.Parent
local EnumScreens = dependencies.SocialModalsCommon.EnumScreens
local TextKeys = require(Parent.Common.TextKeys)
local Constants = require(Parent.Common.Constants)
local Analytics = Parent.Analytics
local useAnalytics = require(Analytics.useAnalytics)
local EventNames = require(Analytics.Enums.EventNames)
local updateOptedInUsers = dependencies.SocialModalsCommon.Utils.updateOptedInUsers
local UpdateContactImporterModalLogic = dependencies.SocialModalsCommon.Actions.UpdateContactImporterModalLogic
local UpdateIsDiscoverabilityUnset = dependencies.SocialModalsCommon.Actions.UpdateIsDiscoverabilityUnset
local NetworkingUserSettings = dependencies.NetworkingUserSettings
local PermissionsProtocol = dependencies.PermissionsProtocol
local Promise = dependencies.Promise
local Dash = dependencies.Dash
local AppStorageService = dependencies.AppStorageService
local SocialLibraries = dependencies.SocialLibraries
local React = dependencies.React
local useSelector = dependencies.Hooks.useSelector
local useDispatch = dependencies.Hooks.useDispatch
local getDeepValue = SocialLibraries.Dictionary.getDeepValue
local DiscoverabilityOverlay = require(script.Parent.DiscoverabilityOverlay)
local AppPage = require(Parent_2.RobloxAppEnums).AppPage
local NavigateDown = require(Parent_2.NavigationRodux).Thunks.NavigateDown
local FFlagSignalsNavP3Dispatch = require(Parent_2.SharedFlags).FFlagSignalsNavP3Dispatch
local NavigationCommands = if not FFlagSignalsNavP3Dispatch then
    nil
else
    require(Parent_2.RobloxAppNavigation).NavigationCommands
local ToastRodux = require(Parent_2.ToastRodux)
local u75 = {}

function u75.checkOrRequestPermissions(a1) -- Line: 66; upvalues: PermissionsProtocol (val)
    return PermissionsProtocol.default:checkOrRequestPermissions(a1)
end

return function(a1)
    -- Line: 72
    -- upvalues: Dash (val), u75 (val), getDeepValue (val), Constants (val), useDispatch (val), useAnalytics (val)
    -- upvalues: useSelector (val), React (val), EventNames (val), ToastRodux (val), AppPage (val)
    -- upvalues: FFlagSignalsNavP3Dispatch (val), NavigationCommands (val), NavigateDown (val), TextKeys (val)
    -- upvalues: UpdateContactImporterModalLogic (val), UpdateIsDiscoverabilityUnset (val), NetworkingUserSettings (val)
    -- upvalues: PermissionsProtocol (val), updateOptedInUsers (val), AppStorageService (val), EnumScreens (val)
    -- upvalues: Promise (val), DiscoverabilityOverlay (val)
    -- types: a1: table
    local u9 = Dash.join(
        u75,
        a1 or {}
    )

    local function v1(a1) -- Line: 74; upvalues: u9 (val), getDeepValue (upval)
        if u9.navigation then
            return u9.navigation.getParam(a1)
        end

        return getDeepValue(u9, a1)
    end

    local IS_STANDALONE_DISCOVERABILITY_MODAL = Constants.IS_STANDALONE_DISCOVERABILITY_MODAL
    local u23 = if not u9.navigation then
        getDeepValue(u9, IS_STANDALONE_DISCOVERABILITY_MODAL)
    else
        u9.navigation.getParam(IS_STANDALONE_DISCOVERABILITY_MODAL)
    local u25 = useDispatch()
    local u27 = useAnalytics()
    local u30 = useSelector(function(a1) -- Line: 84; types: a1: table
        return a1.ScreenSize
    end)
    local u33 = useSelector(function(a1) -- Line: 87; types: a1: table
        return a1.LocalUserId
    end)
    local v2 = {u9}
    local u40 = React.useCallback(
        function() -- Line: 91; upvalues: u9 (val)
            if u9.navigation then
                u9.navigation.pop()
                return
            end

            if u9.onClose then
                u9.onClose()
            end
        end,
        v2
    )
    local u43 = useSelector(function(a1) -- Line: 99; upvalues: getDeepValue (upval); types: a1: table
        return getDeepValue(a1, "DiscoverabilityModal.UserPermissions.userSettingsMetadata")
    end)

    React.useEffect(
        function() -- Line: 103; upvalues: u43 (val), Constants (upval), u27 (val), EventNames (upval)
            local NON_GDPR_VERSION_CHECKBOX = if not u43.prefillDiscoverabilitySetting then
                Constants.GDPR_VERSION
            else
                Constants.NON_GDPR_VERSION_CHECKBOX
            u27.fireAnalyticsEvent(
                EventNames.DiscoverabilityModalLoad,
                {
                    version = NON_GDPR_VERSION_CHECKBOX,
                    wordingVersion = Constants.WORDING_VERSION_1,
                }
            )
        end,
        {}
    )

    local v3 = {u25}
    local u54 = React.useCallback(
        function(a1) -- Line: 117; upvalues: u25 (val), ToastRodux (upval)
            u25(
                ToastRodux.Actions.SetCurrentToastMessage({toastMessage = a1})
            )
        end,
        v3
    )

    local function u57(a1) -- Line: 145; upvalues: u54 (val), TextKeys (upval)
        u54(TextKeys.CI_FAILED)
    end

    local function v4() -- Line: 149; upvalues: u25 (val), UpdateContactImporterModalLogic (upval)
        return u25(
            UpdateContactImporterModalLogic({hasOSPermissions = true, shouldShowContactImporterUpsellModal = false})
        )
    end

    local function v5() -- Line: 156; upvalues: u25 (val), UpdateIsDiscoverabilityUnset (upval)
        return u25(
            UpdateIsDiscoverabilityUnset({isDiscoverabilityUnset = false})
        )
    end

    local function v6(a1) -- Line: 162; upvalues: u25 (val), NetworkingUserSettings (upval); types: a1: string
        return u25(
            NetworkingUserSettings.UpdateUserSettings.API({phoneNumberDiscoverability = a1})
        )
    end

    return React.createElement(
        DiscoverabilityOverlay,
        {
            screenSize = u30,
            onCloseClicked = function(a1) -- Line: 123; upvalues: u27 (val), EventNames (upval), u40 (val); types: a1: string
                u27.fireAnalyticsEvent(
                    EventNames.DiscoverabilityModalClose,
                    {selected = a1}
                )

                u40()
            end,
            onLearnMoreClick = function()
                -- Line: 130
                -- upvalues: AppPage (upval), FFlagSignalsNavP3Dispatch (upval), NavigationCommands (upval), u25 (val)
                -- upvalues: NavigateDown (upval)
                local v1 = {
                    detail = "https://en.help.roblox.com/hc/articles/7416652004884",
                    name = AppPage.GenericWebPage,
                    extraProps = {title = ""},
                }

                if FFlagSignalsNavP3Dispatch then
                    NavigationCommands.down(NavigationCommands.fromLegacyPage(v1))
                    return
                end

                u25(NavigateDown(v1, nil))
            end,
            onActivated = function(a1)
                -- Line: 168
                -- upvalues: u27 (val), EventNames (upval), u23 (val), u25 (val), NetworkingUserSettings (upval)
                -- upvalues: UpdateIsDiscoverabilityUnset (upval), Constants (upval), u9 (val), getDeepValue (upval)
                -- upvalues: u40 (val), u54 (val), TextKeys (upval), PermissionsProtocol (upval)
                -- upvalues: updateOptedInUsers (upval), AppStorageService (upval), u33 (val)
                -- upvalues: UpdateContactImporterModalLogic (upval), EnumScreens (upval), u30 (val), Promise (upval)
                -- upvalues: u57 (val)
                -- types: a1: string
                u27.fireAnalyticsEvent(
                    EventNames.DiscoverabilityModalContinue,
                    {selected = a1}
                )

                if u23 then
                    (u25(
                        (NetworkingUserSettings.UpdateUserSettings.API({phoneNumberDiscoverability = a1}))
                    )):andThen(function()
                        -- Line: 174
                        -- upvalues: u25 (upval), UpdateIsDiscoverabilityUnset (upval), Constants (upval), u9 (upval)
                        -- upvalues: getDeepValue (upval), u40 (upval), u54 (upval), TextKeys (upval)
                        u25(
                            UpdateIsDiscoverabilityUnset({isDiscoverabilityUnset = false})
                        )

                        local NAVIGATE_ON_ACTIVATED = Constants.NAVIGATE_ON_ACTIVATED
                        local v1 = if not u9.navigation then
                            getDeepValue(u9, NAVIGATE_ON_ACTIVATED)
                        else
                            u9.navigation.getParam(NAVIGATE_ON_ACTIVATED)

                        u40()
                        v1()
                        u54(TextKeys.SETTING_SAVED)
                    end)
                    return
                end

                ;((u9.checkOrRequestPermissions({PermissionsProtocol.Permissions.CONTACTS_ACCESS})):andThen(function(a1_2)
                    -- Line: 186
                    -- upvalues: PermissionsProtocol (upval), updateOptedInUsers (upval), AppStorageService (upval)
                    -- upvalues: u33 (upval), u25 (upval), UpdateContactImporterModalLogic (upval), a1 (val)
                    -- upvalues: NetworkingUserSettings (upval), UpdateIsDiscoverabilityUnset (upval), u9 (upval)
                    -- upvalues: EnumScreens (upval), Constants (upval), u30 (upval), Promise (upval)
                    if a1_2 == PermissionsProtocol.Status.AUTHORIZED then
                        updateOptedInUsers:addUserToLocalStorage(AppStorageService, u33)

                        u25(
                            UpdateContactImporterModalLogic({hasOSPermissions = true, shouldShowContactImporterUpsellModal = false})
                        )

                        ;(u25(
                            NetworkingUserSettings.UpdateUserSettings.API({phoneNumberDiscoverability = a1})
                        )):andThen(function()
                            -- Line: 190
                            -- upvalues: u25 (upval), UpdateIsDiscoverabilityUnset (upval), u9 (upval)
                            -- upvalues: EnumScreens (upval), Constants (upval)
                            u25(
                                UpdateIsDiscoverabilityUnset({isDiscoverabilityUnset = false})
                            )

                            u9.navigation.replace(
                                EnumScreens.ContactsList,
                                {
                                    [Constants.IS_PHONE_VERIFIED] = true,
                                    ["entryPoint"] = u9.navigation.getParam("entryPoint"),
                                }
                            )
                        end)

                        return
                    end

                    if a1_2 ~= PermissionsProtocol.Status.DENIED then
                        return Promise.reject()
                    end

                    ;(u25(
                        NetworkingUserSettings.UpdateUserSettings.API({phoneNumberDiscoverability = a1})
                    )):andThen(function() -- Line: 199; upvalues: u9 (upval), EnumScreens (upval), u30 (upval)
                        u9.navigation.replace(
                            EnumScreens.ContactsRevokedAccessDialog,
                            {
                                screenSize = u30,
                                closeModal = function() -- Line: 202; upvalues: u9 (upval)
                                    u9.navigation.pop()
                                end,
                            }
                        )
                    end)
                end)):catch(u57)
            end,
            prefillDiscoverabilitySetting = u43.prefillDiscoverabilitySetting,
            analytics = u27,
        }
    )
end