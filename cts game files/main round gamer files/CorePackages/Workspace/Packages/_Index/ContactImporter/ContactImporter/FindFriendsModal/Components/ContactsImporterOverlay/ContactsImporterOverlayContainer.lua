-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ContactImporter.ContactImporter.FindFriendsModal.Components.ContactsImporterOverlay.ContactsImporterOverlayContainer
-- Decompile time: 7.39 ms

local Parent = script.Parent.Parent.Parent.Parent
local dependencies = require(Parent.dependencies)
local Parent_2 = Parent.Parent
local TextKeys = require(Parent.Common.TextKeys)
local contactImporterModalInfoUpdater = require(Parent.Utils.contactImporterModalInfoUpdater)
local updateOptedInUsers = dependencies.SocialModalsCommon.Utils.updateOptedInUsers
local EnumScreens = dependencies.SocialModalsCommon.EnumScreens
local Constants = require(Parent.Common.Constants)
local Analytics = require(Parent.Analytics)
local Roact = dependencies.Roact
local RoactRodux = dependencies.RoactRodux
local PermissionsProtocol = dependencies.PermissionsProtocol
local Promise = dependencies.Promise
local ContactsImporterOverlay = require(script.Parent.ContactsImporterOverlay)
local mapDispatchToProps = require(script.Parent.mapDispatchToProps)
local Selectors = dependencies.RoduxContacts.Selectors
local AppStorageService = dependencies.AppStorageService
local DiscoverabilityAnalytics = dependencies.DiscoverabilityAnalytics
local v1 = Roact.PureComponent:extend("ContactsImporterOverlayContainer")
v1.defaultProps = {
    localUserId = "",
    checkOrRequestPermissions = function(a1) -- Line: 44; upvalues: PermissionsProtocol (val)
        return PermissionsProtocol.default:checkOrRequestPermissions(a1)
    end,
}

function v1.init(a1)
    -- Line: 52
    -- upvalues: Constants (val), DiscoverabilityAnalytics (val), Analytics (val), PermissionsProtocol (val)
    -- upvalues: TextKeys (val), updateOptedInUsers (val), AppStorageService (val), EnumScreens (val), Promise (val)
    a1.isFromAddFriendsPage = a1.props.navigation.getParam(Constants.IS_FROM_ADD_FRIENDS_PAGE, false)
    local AddFriends = if not a1.isFromAddFriendsPage then
        DiscoverabilityAnalytics.EntryPoints.HomePage
    else
        DiscoverabilityAnalytics.EntryPoints.AddFriends
    a1.entryPoint = AddFriends
    a1.fireAnalyticsEvent = Analytics.setupFireAnalyticsEvents({
        analytics = Analytics.AnalyticsService,
        defaultAnalyticsInfo = {entry = a1.entryPoint},
    })
    local u30 = a1.props.navigation.getParam(Constants.OPEN_AMP_UPSELL)

    function a1.checkOrRequestContactsPermissions() -- Line: 67; upvalues: a1 (val), PermissionsProtocol (upval)
        return a1.props.checkOrRequestPermissions({PermissionsProtocol.Permissions.CONTACTS_ACCESS})
    end

    function a1.failedToUpload(a1_2) -- Line: 74; upvalues: a1 (val), TextKeys (upval)
        a1.props.showToast(TextKeys.CI_FAILED)
    end

    function a1.closeModal() -- Line: 81; upvalues: a1 (val)
        a1.props.navigation.pop()
    end

    function a1.permissionsFlowToContactImporter()
        -- Line: 85
        -- upvalues: a1 (val), Constants (upval), PermissionsProtocol (upval), updateOptedInUsers (upval)
        -- upvalues: AppStorageService (upval), EnumScreens (upval), u30 (val), Promise (upval)
        local props = a1.props
        local navigation = props.navigation
        local u6 = navigation.getParam(Constants.IS_FROM_SIGNUP)

        ;((a1.checkOrRequestContactsPermissions()):andThen(function(a1_2)
            -- Line: 91
            -- upvalues: PermissionsProtocol (upval), updateOptedInUsers (upval), AppStorageService (upval), props (val)
            -- upvalues: u6 (val), navigation (val), EnumScreens (upval), Constants (upval), u30 (upval), a1 (upval)
            -- upvalues: Promise (upval)
            if a1_2 ~= PermissionsProtocol.Status.AUTHORIZED then
                if a1_2 == PermissionsProtocol.Status.DENIED then
                    navigation.replace(
                        EnumScreens.ContactsRevokedAccessDialog,
                        {screenSize = props.screenSize, closeModal = a1.closeModal}
                    )
                    return Promise.resolve()
                end

                return Promise.reject()
            end

            updateOptedInUsers:addUserToLocalStorage(AppStorageService, props.localUserId)

            if not u6 then
                props.hideContactImporterModal()

                local replace = navigation.replace
                local ContactsList = EnumScreens.ContactsList
                local v1 = {[Constants.SHOULD_UPDATE_USER_SETTINGS] = true}
                v1[Constants.IS_PHONE_VERIFIED] = (navigation.getParam(Constants.IS_PHONE_VERIFIED))
                v1[Constants.OPEN_LEARN_MORE_LINK] = (navigation.getParam(Constants.OPEN_LEARN_MORE_LINK))
                v1.openAmpUpsell = u30
                v1.entryPoint = a1.entryPoint

                replace(ContactsList, v1)
            else
                props.updateUserSettings()
                props.navigation.pop()
            end

            return Promise.resolve()
        end)):catch(a1.failedToUpload)
    end

    function a1.checkDiscoverability(a1_2) -- Line: 122; upvalues: a1 (val), Constants (upval)
        local v1 = a1.props.navigation.getParam(Constants.IS_PHONE_VERIFIED)
        return a1_2 and v1
    end

    function a1.onConnectContacts() -- Line: 128; upvalues: a1 (val), Analytics (upval)
        local isDiscoverabilityUnset = a1.props.navigation.getParam("isDiscoverabilityUnset")
        a1.fireAnalyticsEvent(Analytics.EventNames.ContactImportModalContinue)

        if a1.checkDiscoverability(isDiscoverabilityUnset) then
            a1.navigateToDiscoverabilityModal()
            return
        end

        a1.permissionsFlowToContactImporter()
    end

    function a1.navigateToDiscoverabilityModal() -- Line: 140; upvalues: a1 (val), EnumScreens (upval)
        local props = a1.props
        local navigation = props.navigation

        ;(props.getUserSettingsMetadata()):andThen(function()
            -- Line: 144
            -- upvalues: navigation (val), EnumScreens (upval), a1 (upval)
            navigation.replace(
                EnumScreens.DiscoverabilityOverlay,
                {entryPoint = a1.entryPoint}
            )
        end)
    end

    function a1.onAddFriendsActivated() -- Line: 151; upvalues: a1 (val), Analytics (upval), EnumScreens (upval)
        local props = a1.props
        a1.fireAnalyticsEvent(Analytics.EventNames.ContactImportModalAddFriends)
        props.navigation.replace(EnumScreens.AddFriendsPage)
    end

    function a1.onCloseClicked() -- Line: 158; upvalues: a1 (val), Analytics (upval)
        local props = a1.props
        a1.fireAnalyticsEvent(Analytics.EventNames.ContactImportModalClose)
        props.navigation.pop()
    end

    function a1.onLearnMoreClick() -- Line: 164; upvalues: a1 (val)
        a1.props.openLearnMoreLink()
    end
end

function v1.didMount(a1)
    -- Line: 171
    -- upvalues: Analytics (val), contactImporterModalInfoUpdater (val), AppStorageService (val)
    a1.fireAnalyticsEvent(Analytics.EventNames.ContactImportModalPageLoad)
    contactImporterModalInfoUpdater:addSeenCount(AppStorageService, a1.props.localUserId)
    contactImporterModalInfoUpdater:updateTimestamp(AppStorageService, a1.props.localUserId, (DateTime.now()).UnixTimestampMillis)
end

function v1.render(a1) -- Line: 183; upvalues: Constants (val), Roact (val), ContactsImporterOverlay (val)
    local props = a1.props
    local navigation = props.navigation

    return Roact.createElement(
        ContactsImporterOverlay,
        {
            screenSize = props.screenSize,
            onCloseClicked = a1.onCloseClicked,
            onAddFriendsActivated = a1.onAddFriendsActivated,
            onConnectContacts = a1.onConnectContacts,
            onLearnMoreClick = a1.onLearnMoreClick,
            isFromAddFriendsPage = navigation.getParam(Constants.IS_FROM_ADD_FRIENDS_PAGE, false),
            isFromSignup = if not (navigation.getParam(Constants.IS_FROM_SOCIAL_ONBOARDING_BUTTONS)) then
                (a1.props.navigation.getParam(Constants.IS_FROM_SIGNUP))
            else
                true,
        }
    )
end

return RoactRodux.connect(
    function(a1) -- Line: 201; upvalues: Selectors (val)
        return {
            contacts = Selectors.sortContacts(a1),
            localUserId = a1.LocalUserId,
            screenSize = a1.ScreenSize,
        }
    end,
    mapDispatchToProps
)(v1)