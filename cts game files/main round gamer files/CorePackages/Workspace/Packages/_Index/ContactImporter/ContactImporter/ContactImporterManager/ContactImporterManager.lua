-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ContactImporter.ContactImporter.ContactImporterManager.ContactImporterManager
-- Decompile time: 6.88 ms

local Parent = script.Parent.Parent
local AppStorageService = game:GetService("AppStorageService")
local MessageBusService = game:GetService("MessageBusService")
local Parent_2 = Parent.Parent
local dependencies = require(Parent.dependencies)
local React = require(Parent_2.React)
local Dash = require(Parent_2.Dash)
local RobloxAppHooks = require(Parent_2.RobloxAppHooks)
local SocialCommon = require(Parent_2.SocialCommon)
local SocialLuaAnalytics = require(Parent_2.SocialLuaAnalytics)
local AnalyticsFactory = SocialLuaAnalytics.Analytics.AnalyticsFactory
local DefaultAnalyticsService = SocialLuaAnalytics.Analytics.DefaultAnalyticsService
local EventTypes = SocialLuaAnalytics.Analytics.Enums.EventTypes
local Contexts = SocialLuaAnalytics.Analytics.Enums.Contexts
local useFetchContactImporterInfoOnce = require(Parent.Utils).useFetchContactImporterInfoOnce
local useAutoSyncContacts = require(Parent.Utils).useAutoSyncContacts
local userIdExists = SocialCommon.Utils.userIdExists
local PermissionsProtocol = require(Parent_2.PermissionsProtocol).PermissionsProtocol
local UserProfiles = require(Parent_2.UserProfiles)
local useLocalUserId = RobloxAppHooks.useLocalUserId
local UniversalAppPolicy = dependencies.UniversalAppPolicy
local getAppFeaturePolicies = require(Parent_2.UniversalAppPolicy).getAppFeaturePolicies
local u70 = game:DefineFastFlag("EarlierFetchTimeForFriendsCarousel_v1", false)
local u76 = game:DefineFastFlag("PrefetchProfileNamesOnStartup_v2", false)
local FFlagRegisterQRCodeKeyInEngine = (require(Parent_2.SharedFlags)).FFlagRegisterQRCodeKeyInEngine
local useSignalState = require(Parent_2.SignalsReact).useSignalState
local u91 = require(Parent_2.DataHydration).Friends.FriendsStore.get()
local UnseenRequestsStore = require(Parent_2.DataHydration.FriendsRequests).UnseenRequestsStore
local FriendsRecommendations = require(Parent_2.DataHydration.FriendsRecommendations)
local FriendsRecommendationsStore = FriendsRecommendations.FriendsRecommendationsStore
local DataSource = FriendsRecommendations.Enums.DataSource
local u105 = if not FFlagRegisterQRCodeKeyInEngine then
    "ScreenshotEventTracking"
else
    "ProfileQrCodeCameraSettingsModalSeen"
local MessageId = MessageBusService:GetMessageId("Realtime", "appResume")
local u118 = if not u76 then nil else UserProfiles.Stores.UserProfileStore.get()
local u119 = {}
u119.ProfileQRCodeCameraSettingsModalSeen = {
    context = Contexts.ProfileQRCode,
    eventType = EventTypes.SettingsModalSeenSinceLastAppStart,
    formatRulesForAdditionalInfo = {cameraPermissionResponseStatus = Dash.identity},
}

return UniversalAppPolicy.connect(function(a1) -- Line: 186
    return {isContactImporterPolicyEnabled = a1.getContactImporterEnabled()}
end)(function(a1)
    -- Line: 83
    -- upvalues: useLocalUserId (val), getAppFeaturePolicies (val), useFetchContactImporterInfoOnce (val), u70 (val)
    -- upvalues: React (val), u91 (val), useSignalState (val), u76 (val), userIdExists (val), u118 (val)
    -- upvalues: FriendsRecommendationsStore (val), DataSource (val), useAutoSyncContacts (val)
    -- upvalues: UnseenRequestsStore (val), MessageBusService (val), MessageId (val), AnalyticsFactory (val), u119 (val)
    -- upvalues: DefaultAnalyticsService (val), AppStorageService (val), u105 (val), PermissionsProtocol (val)
    -- types: a1: table
    local v1
    local u2 = useLocalUserId()
    local isContactImporterPolicyEnabled = a1.isContactImporterPolicyEnabled
        or getAppFeaturePolicies().getContactImporterEnabled()

    useFetchContactImporterInfoOnce({policyIsEnabled = isContactImporterPolicyEnabled})

    local v2 = nil

    if u70 then
        local v3 = useSignalState(
            (React.useMemo(
                function() -- Line: 95; upvalues: u91 (upval)
                    return u91.GetAllFriends()
                end,
                {}
            ))
        )
        v2 = v3 and v3.friends or nil

        React.useEffect(
            function() -- Line: 102; upvalues: u91 (upval)
                u91.GetOnlineFriends()
            end,
            {}
        )
    end

    if u76 then
        local u33 = v2
        v1 = {u2, u33}

        React.useEffect(
            function() -- Line: 111; upvalues: userIdExists (upval), u2 (val), u33 (val), u118 (upval)
                if userIdExists(u2) then
                    local v1 = {(tostring(u2))}

                    if u33 then
                        for i, j in u33 do
                            if j and j.id then
                                table.insert(v1, (tostring(j.id)))
                            end
                        end
                    end

                    u118.fetchNamesByUserIds(v1)
                end
            end,
            v1
        )
    end

    local v4 = {u2}
    React.useEffect(
        function()
            -- Line: 128
            -- upvalues: getAppFeaturePolicies (upval), FriendsRecommendationsStore (upval), DataSource (upval)
            if getAppFeaturePolicies().getSocialGraphSyncEnabled() then
                FriendsRecommendationsStore.get().getFriendsRecommendations(DataSource.HomepageFriendsCarousel)
            end
        end,
        v4
    )

    useAutoSyncContacts(isContactImporterPolicyEnabled)

    v4 = {u2}
    React.useEffect(
        function() -- Line: 136; upvalues: userIdExists (upval), u2 (val), u91 (upval)
            if userIdExists(u2) then
                u91.GetFriendsCountByUserId((tostring(u2)))
            end
        end,
        v4
    )

    v4 = {u2}
    React.useEffect(
        function()
            -- Line: 142
            -- upvalues: userIdExists (upval), u2 (val), UnseenRequestsStore (upval), MessageBusService (upval)
            -- upvalues: MessageId (upval)
            if not userIdExists(u2) then
                return function() -- Line: 152
                end
            end

            UnseenRequestsStore.get().getUnseenRequestCount()

            local u15 = MessageBusService:Subscribe(
                MessageId,
                function() -- Line: 145; upvalues: UnseenRequestsStore (upval)
                    UnseenRequestsStore.get().refetchUnseenRequestCount()
                end,
                false,
                true
            )

            return function() -- Line: 148; upvalues: u15 (val)
                u15:Disconnect()
            end
        end,
        v4
    )

    local u75 = React.useMemo(
        function() -- Line: 155; upvalues: AnalyticsFactory (upval), u119 (upval), DefaultAnalyticsService (upval)
            return AnalyticsFactory.setUpAnalyticsFactory({
                eventLists = {EventStream = u119},
                analyticsImpl = {EventStream = DefaultAnalyticsService.EventStream},
            })()
        end,
        {}
    )
    v1 = {u2, u75}

    React.useEffect(
        function()
            -- Line: 165
            -- upvalues: AppStorageService (upval), u105 (upval), PermissionsProtocol (upval), u75 (val)
            if AppStorageService:GetItem(u105) == "true" then
                (PermissionsProtocol.default:checkOrRequestPermissions({PermissionsProtocol.Permissions.CAMERA_ACCESS})):andThen(function(a1)
                    -- Line: 173
                    -- upvalues: u75 (upval)
                    u75.fireAnalyticsEvent(
                        "ProfileQRCodeCameraSettingsModalSeen",
                        {cameraPermissionResponseStatus = a1}
                    )
                end)

                AppStorageService:SetItem(u105, "false")
                AppStorageService:Flush()
            end
        end,
        v1
    )

    return nil
end)