-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ContactImporter.ContactImporter.ContactsList.Components.ContactsList.ContactsListContainer
-- Decompile time: 13.80 ms

local Parent = script.Parent.Parent.Parent.Parent
local dependencies = require(Parent.dependencies)
local Roact = dependencies.Roact
local RoactRodux = dependencies.RoactRodux

require(Parent.Common.LocalTypes)

local Constants = require(Parent.Common.Constants)
local Promise = dependencies.Promise
local Analytics = require(Parent.Analytics)
local FieldNames = Analytics.FieldNames
local EventNames = Analytics.EventNames
local setupFireAnalyticsEvents = require(Parent.Analytics.setupFireAnalyticsEvents)
local formatContacts = require(Parent.Utils.formatContacts)
local ContactsProtocol = dependencies.ContactsProtocol
local Dash = dependencies.Dash
local EnumScreens = dependencies.SocialModalsCommon.EnumScreens
local AmpApiProvider = dependencies.AmpUpsell.AmpApiProvider
local AccessResponseEnum = dependencies.AmpUpsell.AmpEnums.AccessResponseEnum
local getFFlagFindFriendsClickedEventEnabled = require(Parent.Flags.getFFlagFindFriendsClickedEventEnabled)
local ContactsList = require(script.Parent.ContactsList)
local ContactsListMapDispatchToProps = require(script.Parent.ContactsListMapDispatchToProps)
local ContactsListMapStateToProps = require(script.Parent.ContactsListMapStateToProps)
local getDeepValue = dependencies.SocialLibraries.Dictionary.getDeepValue
local UploadContactsSources = require(Parent.Analytics.Enums.UploadContactsSources)
local getFIntContactImporterUploadContactsMin = require(Parent.Flags.getFIntContactImporterUploadContactsMin)
local DiscoverabilityAnalytics = dependencies.DiscoverabilityAnalytics
local v1 = Roact.PureComponent:extend("ContactsListContainer")
v1.defaultProps = {contactsProtocol = ContactsProtocol.default}

function v1.init(a1)
    -- Line: 68
    -- upvalues: setupFireAnalyticsEvents (val), Analytics (val), getDeepValue (val), AmpApiProvider (val)
    -- upvalues: Promise (val), EventNames (val), FieldNames (val), formatContacts (val), UploadContactsSources (val)
    -- upvalues: getFIntContactImporterUploadContactsMin (val), Constants (val), AccessResponseEnum (val)
    -- upvalues: EnumScreens (val), DiscoverabilityAnalytics (val), getFFlagFindFriendsClickedEventEnabled (val)
    -- upvalues: Dash (val)
    a1.entryPoint = a1.props.navigation.getParam("entryPoint")
    a1.fireAnalyticsEvent = setupFireAnalyticsEvents({
        analytics = Analytics.AnalyticsService,
        defaultAnalyticsInfo = {entry = a1.entryPoint},
    })
    a1.state = {hasUploadError = false, isFetching = true, showMatchedContacts = false}

    function a1.getPropOrParam(a1_2) -- Line: 85; upvalues: a1 (val), getDeepValue (upval)
        if a1.props.navigation and a1.props.navigation.getParam(a1_2) then
            return a1.props.navigation.getParam(a1_2)
        end

        if a1.props.navigation then
            return a1.props.navigation.getParam(a1_2)
        end

        return getDeepValue(a1.props, a1_2)
    end

    a1.contactsCount = nil
    a1.numTotalNumbersOnDevice = nil
    a1.numTotalContactsOnDevice = nil
    a1.numContactsWithMultipleNumbers = nil
    a1.startTime = os.clock()
    a1.ampApiProvider = if a1.props.ampApiProvider == nil then
        AmpApiProvider
    else
        a1.props.ampApiProvider

    local function makeErrorFunction(a1_2) -- Line: 101; upvalues: Promise (upval), a1 (val); types: a1_2: string
        return function(a1_3) -- Line: 102; upvalues: Promise (upval), a1 (upval), a1_2 (val)
            if type(a1_3) == "table" and a1_3.hasAlreadyErrored then
                return Promise.reject({hasAlreadyErrored = true})
            end

            a1:setState({hasUploadError = true, isFetching = false})

            a1.fireAnalyticsEvent(
                a1_2,
                {failedStep = a1_2}
            )

            a1.fireContactImportingTimeEvent({isSuccessfulUpload = false, failedStep = a1_2})

            return Promise.reject({hasAlreadyErrored = true})
        end
    end

    local function v1(a1) -- Line: 125; upvalues: getDeepValue (upval)
        local v1 = getDeepValue(
            a1 or {},
            "responseBody.userContactsEntities"
        )

        if v1 then
            return #v1
        end

        return 0
    end

    local function v2() -- Line: 131; upvalues: a1 (val)
        if a1.props.navigation then
            a1.props.navigation.pop()
            return
        end

        if a1.props.onClose then
            a1.props.onClose()
        end
    end

    function a1.requestFriendship(a1_2) -- Line: 139; upvalues: a1 (val), EventNames (upval)
        local props = a1.props
        a1.fireAnalyticsEvent(
            EventNames.RequestFriendship,
            {requestedId = a1_2}
        )

        ;(props.requestFriendship({currentUserId = props.localUserId, contactId = a1_2})):andThen(function()
            -- Line: 151
            -- upvalues: props (val), a1_2 (val)
            props.requestSent(a1_2)
        end)
    end

    function a1.fireContactImportingTimeEvent(a1_2)
        -- Line: 156
        -- upvalues: a1 (val), EventNames (upval), FieldNames (upval)
        -- types: a1_2: table
        local fireAnalyticsEvent = a1.fireAnalyticsEvent
        local ContactImportingTime = EventNames.ContactImportingTime
        local v1 = {}
        v1[FieldNames.NumTotalContactsImported] = a1.contactsCount
        v1[FieldNames.NumMatchedContacts] = a1_2.numMatchedContacts
        v1[FieldNames.NumTotalContactsOnDevice] = a1.numTotalContactsOnDevice
        v1[FieldNames.NumMaxContacts] = true
        v1[FieldNames.NumMinContacts] = true
        v1[FieldNames.NumTotalNumbersOnDevice] = a1.numTotalNumbersOnDevice
        v1[FieldNames.NumContactsWithMultipleNumbers] = a1.numContactsWithMultipleNumbers
        v1.loadingTime = os.clock() - a1.startTime
        v1.isSuccessfulUpload = a1_2.isSuccessfulUpload

        fireAnalyticsEvent(ContactImportingTime, v1)
    end

    function a1.getContactsFromDevice() -- Line: 174; upvalues: a1 (val), Promise (upval)
        local props = a1.props
        return ((props.contactsProtocol:supportsContacts()):andThen(function(a1)
            -- Line: 179
            -- upvalues: Promise (upval), props (val)
            if not a1 then
                return Promise.reject()
            end

            return props.contactsProtocol:getContacts()
        end)):catch(function() -- Line: 186; upvalues: Promise (upval)
            return Promise.reject()
        end)
    end

    function a1.formatContactsFromDevice(a1_2) -- Line: 191; upvalues: a1 (val), formatContacts (upval)
        local v1
        local props = a1.props
        local contacts = a1_2.contacts or {}

        if #contacts == 0 then
            return {contactsCount = 0, contacts = {}}
        end

        props.deviceContactsReceived(a1_2.contacts)

        local v2 = formatContacts(a1_2)
        a1.contactsCount = #v2.contacts
        a1.numTotalContactsOnDevice = v2.contactsCount
        local v3 = 0
        local v4 = 0

        for i, v in ipairs(a1_2.contacts) do
            v1 = #v.phonenumber

            if v1 > 1 then
                v4 = v4 + 1
            end

            v3 = v3 + v1
        end

        a1.numTotalNumbersOnDevice = v3
        a1.numContactsWithMultipleNumbers = v4

        return v2
    end

    function a1.uploadDeviceContacts(a1_2)
        -- Line: 224
        -- upvalues: UploadContactsSources (upval), a1 (val), getFIntContactImporterUploadContactsMin (upval)
        -- upvalues: Promise (upval), EventNames (upval)
        a1_2.source = UploadContactsSources.CI
        local props = a1.props

        if #a1_2.contacts ~= 0
            and not (#a1_2.contacts < getFIntContactImporterUploadContactsMin()) then
            return (props.uploadContacts(a1_2)):andThen(
                function() -- Line: 235; upvalues: Promise (upval)
                    return Promise.resolve({shouldFindContacts = true})
                end,
                function() -- Line: 237; upvalues: a1 (upval), EventNames (upval), Promise (upval)
                    a1.fireAnalyticsEvent(
                        EventNames.FailedUploadContactsFromDevice,
                        {failedStep = EventNames.FailedUploadContactsFromDevice}
                    )

                    a1.fireContactImportingTimeEvent({
                        isSuccessfulUpload = false,
                        failedStep = EventNames.FailedUploadContactsFromDevice,
                    })

                    return Promise.resolve({shouldFindContacts = true})
                end
            )
        end

        return Promise.resolve({shouldFindContacts = false})
    end

    function a1.findContacts(a1_2) -- Line: 251; upvalues: a1 (val), Promise (upval)
        local props = a1.props

        if a1_2.shouldFindContacts then
            return props.findContacts()
        end

        return Promise.resolve()
    end

    function a1.getContactEntities(a1_2) -- Line: 260; upvalues: a1 (val), Promise (upval)
        local props = a1.props

        if a1_2 then
            return props.getContactEntities(a1_2)
        end

        return Promise.resolve()
    end

    function a1.fireHasLoaded(a1_2)
        -- Line: 270
        -- upvalues: getDeepValue (upval), a1 (val), EventNames (upval), FieldNames (upval), Promise (upval)
        local v1 = getDeepValue(
            a1_2 or {},
            "responseBody.userContactsEntities"
        )
        local v2 = if not v1 then 0 else #v1
        local fireAnalyticsEvent = a1.fireAnalyticsEvent
        local ContactsListLoaded = EventNames.ContactsListLoaded
        local v3 = {}
        v3[FieldNames.NumTotalContactsImported] = a1.contactsCount
        v3[FieldNames.NumMatchedContacts] = v2
        v3[FieldNames.NumMaxContacts] = true
        v3[FieldNames.NumMinContacts] = true
        v3[FieldNames.NumTotalContactsOnDevice] = a1.numTotalContactsOnDevice

        fireAnalyticsEvent(ContactsListLoaded, v3)
        a1:setState({isFetching = false})
        a1.fireContactImportingTimeEvent({isSuccessfulUpload = true, nummatchedContacts = v2})

        return Promise.resolve()
    end

    function a1.failedToUpload(a1_2) -- Line: 292; upvalues: a1 (val)
        a1:setState({hasUploadError = true, isFetching = false})
        a1.fireContactImportingTimeEvent({isSuccessfulUpload = false})
    end

    function a1.getContacts()
        -- Line: 301
        -- upvalues: a1 (val), Constants (upval), AccessResponseEnum (upval), EventNames (upval), Promise (upval)
        a1:setState({isFetching = true})

        local v1 = a1.ampApiProvider.getFeatureAccess({Constants.SHOW_MATCHED_CONTACTS})
        local access = if not (#v1.featureAccessList > 0) then
            AccessResponseEnum.Actionable
        else
            v1.featureAccessList[1].access
        local v2 = access == AccessResponseEnum.Granted

        a1:setState({showMatchedContacts = v2})

        local v3 = a1.getContactsFromDevice()
        local formatContactsFromDevice = a1.formatContactsFromDevice
        local FailedGetContactsFromDevice = EventNames.FailedGetContactsFromDevice
        v3 = v3:andThen(
            formatContactsFromDevice,
            function(a1_2) -- Line: 102; upvalues: Promise (upval), a1 (upval), FailedGetContactsFromDevice (val)
                if type(a1_2) == "table" and a1_2.hasAlreadyErrored then
                    return Promise.reject({hasAlreadyErrored = true})
                end

                a1:setState({hasUploadError = true, isFetching = false})

                a1.fireAnalyticsEvent(
                    FailedGetContactsFromDevice,
                    {failedStep = FailedGetContactsFromDevice}
                )

                a1.fireContactImportingTimeEvent({isSuccessfulUpload = false, failedStep = FailedGetContactsFromDevice})

                return Promise.reject({hasAlreadyErrored = true})
            end
        )
        local uploadDeviceContacts = a1.uploadDeviceContacts
        local FailedFormatContactsFromDevice = EventNames.FailedFormatContactsFromDevice
        v3 = v3:andThen(
            uploadDeviceContacts,
            function(a1_2) -- Line: 102; upvalues: Promise (upval), a1 (upval), FailedFormatContactsFromDevice (val)
                if type(a1_2) == "table" and a1_2.hasAlreadyErrored then
                    return Promise.reject({hasAlreadyErrored = true})
                end

                a1:setState({hasUploadError = true, isFetching = false})

                a1.fireAnalyticsEvent(
                    FailedFormatContactsFromDevice,
                    {failedStep = FailedFormatContactsFromDevice}
                )

                a1.fireContactImportingTimeEvent({isSuccessfulUpload = false, failedStep = FailedFormatContactsFromDevice})

                return Promise.reject({hasAlreadyErrored = true})
            end
        )
        local findContacts = a1.findContacts
        local FailedUploadContactsFromDevice = EventNames.FailedUploadContactsFromDevice
        v3 = v3:andThen(
            findContacts,
            function(a1_2) -- Line: 102; upvalues: Promise (upval), a1 (upval), FailedUploadContactsFromDevice (val)
                if type(a1_2) == "table" and a1_2.hasAlreadyErrored then
                    return Promise.reject({hasAlreadyErrored = true})
                end

                a1:setState({hasUploadError = true, isFetching = false})

                a1.fireAnalyticsEvent(
                    FailedUploadContactsFromDevice,
                    {failedStep = FailedUploadContactsFromDevice}
                )

                a1.fireContactImportingTimeEvent({isSuccessfulUpload = false, failedStep = FailedUploadContactsFromDevice})

                return Promise.reject({hasAlreadyErrored = true})
            end
        )
        local getContactEntities = a1.getContactEntities
        local FailedFindContacts = EventNames.FailedFindContacts
        v3 = v3:andThen(
            getContactEntities,
            function(a1_2) -- Line: 102; upvalues: Promise (upval), a1 (upval), FailedFindContacts (val)
                if type(a1_2) == "table" and a1_2.hasAlreadyErrored then
                    return Promise.reject({hasAlreadyErrored = true})
                end

                a1:setState({hasUploadError = true, isFetching = false})

                a1.fireAnalyticsEvent(
                    FailedFindContacts,
                    {failedStep = FailedFindContacts}
                )

                a1.fireContactImportingTimeEvent({isSuccessfulUpload = false, failedStep = FailedFindContacts})

                return Promise.reject({hasAlreadyErrored = true})
            end
        )
        local fireHasLoaded = a1.fireHasLoaded
        local FailedGetContactEntities = EventNames.FailedGetContactEntities
        v3 = v3:andThen(
            fireHasLoaded,
            function(a1_2) -- Line: 102; upvalues: Promise (upval), a1 (upval), FailedGetContactEntities (val)
                if type(a1_2) == "table" and a1_2.hasAlreadyErrored then
                    return Promise.reject({hasAlreadyErrored = true})
                end

                a1:setState({hasUploadError = true, isFetching = false})

                a1.fireAnalyticsEvent(
                    FailedGetContactEntities,
                    {failedStep = FailedGetContactEntities}
                )

                a1.fireContactImportingTimeEvent({isSuccessfulUpload = false, failedStep = FailedGetContactEntities})

                return Promise.reject({hasAlreadyErrored = true})
            end
        )

        v3:catch(a1.failedToUpload)
    end

    function a1.closeModal(a1_2) -- Line: 323; upvalues: a1 (val)
        a1.fireAnalyticsEvent(
            a1_2,
            {
                isLoading = a1.state.isFetching,
                loadingTime = if not a1.state.isFetching then nil else os.clock() - a1.startTime,
            }
        )

        if a1.props.navigation then
            a1.props.navigation.pop()
            return
        end

        if a1.props.onClose then
            a1.props.onClose()
        end
    end

    function a1.onAddFriendsActivated() -- Line: 334; upvalues: a1 (val), EnumScreens (upval)
        a1.props.navigation.replace(EnumScreens.AddFriendsPage)
    end

    a1.isFetching = nil

    function a1.openDiscoverabilityModal()
        -- Line: 343
        -- upvalues: a1 (val), EnumScreens (upval), DiscoverabilityAnalytics (upval), Constants (upval)
        -- upvalues: AccessResponseEnum (upval), getFFlagFindFriendsClickedEventEnabled (upval), EventNames (upval)
        -- upvalues: Dash (upval)
        local navigation = a1.props.navigation
        navigation.replace(
            EnumScreens.DiscoverabilityOverlay,
            {
                isStandaloneDiscoverabilityModal = true,
                entryPoint = DiscoverabilityAnalytics.EntryPoints.ContactsList,
                navigateOnActivated = function()
                    -- Line: 350
                    -- upvalues: navigation (val), EnumScreens (upval), Constants (upval), a1 (upval)
                    local replace = navigation.replace
                    local ContactsList = EnumScreens.ContactsList
                    local v1 = {[Constants.SHOULD_UPDATE_USER_SETTINGS] = true}
                    v1[Constants.IS_PHONE_VERIFIED] = (a1.getPropOrParam(Constants.IS_PHONE_VERIFIED))
                    v1.openAmpUpsell = a1.getPropOrParam(Constants.OPEN_AMP_UPSELL)
                    v1.entryPoint = a1.entryPoint

                    replace(ContactsList, v1)
                end,
            }
        )

        local u16 = a1.getPropOrParam(Constants.OPEN_AMP_UPSELL)
        a1.openAmpUpsell = if not u16 then
            Dash.noop
        else
            function()
                -- Line: 363
                -- upvalues: AccessResponseEnum (upval), a1 (upval), getFFlagFindFriendsClickedEventEnabled (upval)
                -- upvalues: EventNames (upval), u16 (val), Constants (upval)
                if getFFlagFindFriendsClickedEventEnabled() then
                    a1.fireAnalyticsEvent(EventNames.FindFriendsButtonClicked)
                end

                u16(
                    Constants.SHOW_MATCHED_CONTACTS,
                    function(a1_2, a2) -- Line: 364; upvalues: AccessResponseEnum (upval), a1 (upval)
                        if a1_2 == AccessResponseEnum.Granted then
                            a1.getContacts()
                            a1.openDiscoverabilityModal()
                        end
                    end
                )
            end
    end
end

function v1.didMount(a1) -- Line: 380
    a1.getContacts()
end

function v1.render(a1) -- Line: 384; upvalues: Roact (val), ContactsList (val), Analytics (val)
    local props = a1.props
    return Roact.createElement(
        ContactsList,
        {
            deviceContacts = props.deviceContacts,
            matchedContacts = props.matchedContacts,
            isFetching = a1.state.isFetching,
            requestFriendship = a1.requestFriendship,
            screenSize = props.screenSize,
            hasUploadError = a1.state.hasUploadError,
            onAddFriendsActivated = a1.onAddFriendsActivated,
            closeModal = a1.closeModal,
            showAddFriendsButton = a1.entryPoint == Analytics.EntryPoints.HomePage,
            openProfilePeekView = a1.props.openProfilePeekView,
            showMatchedContacts = a1.state.showMatchedContacts,
            openAmpUpsell = a1.openAmpUpsell,
        }
    )
end

return RoactRodux.connect(ContactsListMapStateToProps, ContactsListMapDispatchToProps)(v1)