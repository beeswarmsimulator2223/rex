-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ContactImporter.ContactImporter.Networking.FetchContactImporterParams
-- Decompile time: 4.98 ms

local Parent = script.Parent.Parent
local dependencies = require(Parent.dependencies)
local NetworkingUserSettings = dependencies.NetworkingUserSettings
local NetworkingAccountInformation = dependencies.NetworkingAccountInformation
local PermissionsProtocol = dependencies.PermissionsProtocol
local Promise = dependencies.Promise
local llama = dependencies.llama
local contactImporterModalInfo = require(Parent.Utils.contactImporterModalInfo)
local updateOptedInUsers = dependencies.SocialModalsCommon.Utils.updateOptedInUsers
local contactImporterOSPermissions = require(Parent.Utils.contactImporterOSPermissions)
local Constants = require(Parent.Common.Constants)
local SetContactImporterDisplayLogic = require(Parent.Actions.SetContactImporterDisplayLogic)

local function u30(a1) -- Line: 14
end

return function(a1, a2, a3)
    -- Line: 18
    -- upvalues: NetworkingUserSettings (val), Promise (val), u30 (val), NetworkingAccountInformation (val)
    -- upvalues: PermissionsProtocol (val), updateOptedInUsers (val), llama (val), contactImporterModalInfo (val)
    -- upvalues: Constants (val), SetContactImporterDisplayLogic (val), contactImporterOSPermissions (val)
    -- types: a1: string
    return function(a1_2)
        -- Line: 19
        -- upvalues: NetworkingUserSettings (upval), Promise (upval), u30 (upval), NetworkingAccountInformation (upval)
        -- upvalues: a2 (val), PermissionsProtocol (upval), updateOptedInUsers (upval), a3 (val), llama (upval)
        -- upvalues: contactImporterModalInfo (upval), a1 (val), Constants (upval)
        -- upvalues: SetContactImporterDisplayLogic (upval), contactImporterOSPermissions (upval)
        local v1 = {
            (a1_2:dispatch(
                (NetworkingUserSettings.GetUserSettings.API({}))
            )):andThen(function(a1) -- Line: 22; upvalues: Promise (upval), u30 (upval)
                return Promise.resolve(
                    {
                        phoneNumberDiscoverability = a1.responseBody.phoneNumberDiscoverability,
                    },
                    u30
                )
            end),
            (a1_2:dispatch((NetworkingAccountInformation.GetPhoneInformation.API()))):andThen(function(a1)
                -- Line: 27
                -- upvalues: Promise (upval), u30 (upval)
                return Promise.resolve(
                    {isPhoneVerified = a1.responseBody.isVerified},
                    u30
                )
            end),
            ((a2:hasPermissions({PermissionsProtocol.Permissions.CONTACTS_ACCESS})):andThen(
                function(a1)
                    -- Line: 32
                    -- upvalues: PermissionsProtocol (upval), updateOptedInUsers (upval), a3 (upval), Promise (upval)
                    local v1 = a1 and a1.status == PermissionsProtocol.Status.AUTHORIZED

                    if not v1 then
                        updateOptedInUsers:clearLocalStorage(a3)
                    end

                    return Promise.resolve({hasOSPermissions = v1})
                end,
                u30
            )),
        }
        ;((Promise.all(v1)):andThen(function(a1_3)
            -- Line: 41
            -- upvalues: llama (upval), contactImporterModalInfo (upval), a3 (upval), a1 (upval), Constants (upval)
            -- upvalues: a1_2 (val), SetContactImporterDisplayLogic (upval), contactImporterOSPermissions (upval)
            local v1 = {}

            for i, j in a1_3 do
                v1 = llama.Dictionary.join(v1, j)
            end

            local v2 = contactImporterModalInfo:isUserOptedInLocalStorage(a3, a1)
            local v3 = contactImporterModalInfo:shouldUserSeeModalPotentiallyAgain(a3, a1)
            v1[Constants.SHOULD_SHOW_CONTACT_IMPORTER_UPSELL_AGAIN] = v3
            v1[Constants.IS_USER_OPTED_IN_LOCAL_STORAGE] = v2

            a1_2:dispatch((SetContactImporterDisplayLogic(v1)))
            contactImporterOSPermissions:getLastOSPermissionSettings(a3)
            contactImporterOSPermissions:updateOSPermissionSettings(a3, v1.hasOSPermissions)
        end)):catch(function() -- Line: 64
        end)
    end
end