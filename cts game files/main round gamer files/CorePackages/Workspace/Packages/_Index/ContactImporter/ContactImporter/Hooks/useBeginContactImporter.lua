-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ContactImporter.ContactImporter.Hooks.useBeginContactImporter
-- Decompile time: 9.22 ms

local Parent = script:FindFirstAncestor("ContactImporter").Parent
local IXPService = game:GetService("IXPService")
local MessageBusService = game:GetService("MessageBusService")
local React = require(Parent.React)
local useNavigation = require(Parent.Navigation).useNavigation
local SocialModalsCommon = require(Parent.SocialModalsCommon)
local Promise = require(Parent.Promise)
local PermissionsProtocol = require(Parent.PermissionsProtocol).PermissionsProtocol
local AppUserLayers = require(Parent.ExperimentLayers).AppUserLayers
local RoactAppExperiment = require(Parent.RoactAppExperiment)
local useAppPolicy = require(Parent.UniversalAppPolicy).useAppPolicy
local getDeepValue = require(Parent.LuaSocialLibrariesDeps).SocialLibraries.config({}).Dictionary.getDeepValue
local default = PermissionsProtocol.default
local u54 = {PermissionsProtocol.Permissions.CONTACTS_ACCESS}
local EnumScreens = SocialModalsCommon.EnumScreens
local SettingsRoute = require(Parent.LinkingProtocol).Enums.SettingsRoute
local SharedFlags = require(Parent.SharedFlags)
local FFlagCIDeeplinkEnabledForAll = SharedFlags.FFlagCIDeeplinkEnabledForAll
local FFlagCiDeprecateFindFriendsModal = SharedFlags.FFlagCiDeprecateFindFriendsModal
local FFlagAddFriendsPageFAEUpsell = SharedFlags.FFlagAddFriendsPageFAEUpsell
local autoPromptStatus = require(script.Parent.Parent.Signals.autoPromptStatus)
local MessageId = MessageBusService:GetMessageId("Realtime", "appResume")

return function(a1)
    -- Line: 39
    -- upvalues: useNavigation (val), React (val), useAppPolicy (val), getDeepValue (val), EnumScreens (val)
    -- upvalues: FFlagCIDeeplinkEnabledForAll (val), RoactAppExperiment (val), AppUserLayers (val)
    -- upvalues: PermissionsProtocol (val), FFlagAddFriendsPageFAEUpsell (val), autoPromptStatus (val), default (val)
    -- upvalues: u54 (val), Promise (val), FFlagCiDeprecateFindFriendsModal (val), SettingsRoute (val), IXPService (val)
    -- upvalues: MessageBusService (val), MessageId (val)
    -- types: a1: table
    local entryPoint
    local u2 = useNavigation()
    local u6, u7 = React.useState(false)
    local u10 = useAppPolicy(function(a1) -- Line: 43
        return a1.getContactImporterEnabled()
    end)

    if not a1 then
        entryPoint = nil
    else
        entryPoint = a1.entryPoint

        if not entryPoint then
            entryPoint = nil
        end
    end

    local v1 = getDeepValue(u2, "state.routeName") or {}
    local u24 = v1 == EnumScreens.ContactImporter
    local u27 = useAppPolicy(function(a1) -- Line: 51
        return a1.getContactImporterEncouraged()
    end)
    local u38 = nil

    if not FFlagCIDeeplinkEnabledForAll then
        u38 = RoactAppExperiment.useUserExperiment(
            {AppUserLayers.ContactImporterDevicePermissionNeededModalExposure},
            function(a1) -- Line: 61; upvalues: AppUserLayers (upval)
                local v1 = a1[AppUserLayers.ContactImporterDevicePermissionNeededModalExposure] or {}
                return v1.systemSettingsDeeplinkEnabled
            end,
            false
        )
    end

    local u40 = not u27
    local v2 = {u2, entryPoint}
    local u59 = React.useCallback(
        function(a1)
            -- Line: 70
            -- upvalues: PermissionsProtocol (upval), u7 (val), u2 (val), EnumScreens (upval), entryPoint (val)
            local v1
            u7(a1.status == PermissionsProtocol.Status.AUTHORIZED)

            if v1 then
                u2.navigate(
                    EnumScreens.ContactsList,
                    {shouldUpdateUserSettings = true, entrypoint = entryPoint}
                )
            end
        end,
        v2
    )
    local v3 = {u59, u27}
    local u66 = React.useCallback(
        function(a1)
            -- Line: 82
            -- upvalues: PermissionsProtocol (upval), u7 (val), FFlagAddFriendsPageFAEUpsell (upval)
            -- upvalues: autoPromptStatus (upval), u27 (val), default (upval), u54 (upval), u59 (val), Promise (upval)
            local status = a1.status

            if status == PermissionsProtocol.Status.AUTHORIZED then
                u7(true)

                if FFlagAddFriendsPageFAEUpsell then
                    autoPromptStatus.setStatus(false)
                end
            elseif status ~= PermissionsProtocol.Status.DENIED or not u27 then
                if FFlagAddFriendsPageFAEUpsell then
                    autoPromptStatus.setStatus(false)
                end
            elseif not FFlagAddFriendsPageFAEUpsell then
                (default:requestPermissions(u54)):andThen(u59)
            else
                local u19 = os.clock()
                ;((default:requestPermissions(u54)):andThen(function(a1)
                    -- Line: 101
                    -- upvalues: u19 (val), PermissionsProtocol (upval), autoPromptStatus (upval)
                    local v1 = true

                    if not (0.5 <= os.clock() - u19) then
                        v1 = a1.status == PermissionsProtocol.Status.AUTHORIZED
                    end

                    autoPromptStatus.setStatus(v1)

                    return a1
                end)):andThen(u59)
            end

            return Promise.resolve(a1.status)
        end,
        v3
    )
    local v4 = {u6, u10, u27, u40, entryPoint, u38}
    v2 = React.useCallback(
        function()
            -- Line: 121
            -- upvalues: FFlagCiDeprecateFindFriendsModal (upval), u24 (val), default (upval), u54 (upval)
            -- upvalues: PermissionsProtocol (upval), u7 (val), u2 (val), EnumScreens (upval), entryPoint (val)
            -- upvalues: SettingsRoute (upval), u27 (val), u6 (val), FFlagCIDeeplinkEnabledForAll (upval)
            -- upvalues: IXPService (upval), AppUserLayers (upval), u38 (ref), u40 (val)
            if FFlagCiDeprecateFindFriendsModal and u24 then
                (default:requestPermissions(u54)):andThen(function(a1)
                    -- Line: 123
                    -- upvalues: PermissionsProtocol (upval), u7 (upval), u2 (upval), EnumScreens (upval)
                    -- upvalues: entryPoint (upval), SettingsRoute (upval)
                    if a1.status ~= PermissionsProtocol.Status.AUTHORIZED then
                        u2.replace(
                            EnumScreens.SettingsPermissionInteractiveAlert,
                            {settingsRoute = SettingsRoute.Contacts}
                        )
                        return
                    end

                    u7(true)

                    u2.replace(
                        EnumScreens.ContactsList,
                        {entrypoint = entryPoint}
                    )
                end)
                return
            end

            if not u27 then
                if u40 then
                    (default:requestPermissions(u54)):andThen(function(a1)
                        -- Line: 154
                        -- upvalues: PermissionsProtocol (upval), u2 (upval), EnumScreens (upval), entryPoint (upval)
                        -- upvalues: FFlagCIDeeplinkEnabledForAll (upval), IXPService (upval), AppUserLayers (upval)
                        -- upvalues: u38 (upval), SettingsRoute (upval)
                        if a1.status == PermissionsProtocol.Status.AUTHORIZED then
                            u2.navigate(
                                EnumScreens.ContactsList,
                                {entrypoint = entryPoint}
                            )
                            return
                        end

                        if not FFlagCIDeeplinkEnabledForAll then
                            IXPService:LogUserLayerExposure(AppUserLayers.ContactImporterDevicePermissionNeededModalExposure)
                        end

                        if not u38 and not FFlagCIDeeplinkEnabledForAll then
                            u2.navigate(EnumScreens.ContactsRevokedAccessDialog)
                            return
                        end

                        u2.navigate(
                            EnumScreens.SettingsPermissionInteractiveAlert,
                            {settingsRoute = SettingsRoute.Contacts}
                        )
                    end)
                    return
                end

                return
            end

            if u6 then
                u2.navigate(
                    EnumScreens.ContactsList,
                    {entrypoint = entryPoint}
                )
                return
            end

            if not FFlagCIDeeplinkEnabledForAll then
                IXPService:LogUserLayerExposure(AppUserLayers.ContactImporterDevicePermissionNeededModalExposure)
            end

            if not u38 and not FFlagCIDeeplinkEnabledForAll then
                u2.navigate(EnumScreens.ContactsRevokedAccessDialog)
                return
            end

            u2.navigate(
                EnumScreens.SettingsPermissionInteractiveAlert,
                {settingsRoute = SettingsRoute.Contacts}
            )
        end,
        v4
    )
    local v5 = {u10, u27, u40}

    React.useEffect(
        function()
            -- Line: 189
            -- upvalues: FFlagAddFriendsPageFAEUpsell (upval), autoPromptStatus (upval), default (upval), u54 (upval)
            -- upvalues: u10 (val), u27 (val), u40 (val), u66 (val)
            if FFlagAddFriendsPageFAEUpsell then
                autoPromptStatus.setStatus(nil)
            end

            local v1 = default:hasPermissions(u54)

            if not u10 then
                if FFlagAddFriendsPageFAEUpsell then
                    autoPromptStatus.setStatus(false)
                end
            elseif u27 or u40 then
                v1:andThen(u66)
            elseif FFlagAddFriendsPageFAEUpsell then
                autoPromptStatus.setStatus(false)
            end

            if FFlagAddFriendsPageFAEUpsell then
                return function() -- Line: 203; upvalues: autoPromptStatus (upval)
                    autoPromptStatus.setStatus(nil)
                end
            end

            return nil
        end,
        v5
    )

    v5 = {u38}
    React.useEffect(
        function()
            -- Line: 211
            -- upvalues: u38 (ref), FFlagCIDeeplinkEnabledForAll (upval), MessageBusService (upval), MessageId (upval)
            -- upvalues: default (upval), u54 (upval), PermissionsProtocol (upval), u7 (val)
            if not u38 and not FFlagCIDeeplinkEnabledForAll then
                return nil
            end

            local u10 = MessageBusService:Subscribe(
                MessageId,
                function()
                    -- Line: 213
                    -- upvalues: default (upval), u54 (upval), PermissionsProtocol (upval), u7 (upval)
                    (default:hasPermissions(u54)):andThen(function(a1)
                        -- Line: 214
                        -- upvalues: PermissionsProtocol (upval), u7 (upval)
                        if a1 and a1.status == PermissionsProtocol.Status.AUTHORIZED then
                            u7(true)
                        end
                    end)
                end,
                false,
                true
            )

            return function() -- Line: 221; upvalues: u10 (val)
                u10:Disconnect()
            end
        end,
        v5
    )

    if not u10 then
        return nil, nil
    end

    if not u27 and not u40 then
        return nil, nil
    end

    return u6, v2
end