-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ContactImporter.ContactImporter.ContactsList.Components.ContactsList.ContactsListMapStateToProps
-- Decompile time: 1.51 ms

local ContactImporter = script:FindFirstAncestor("ContactImporter")
local dependencies = require(ContactImporter.dependencies)
local RODUX_KEY = require(ContactImporter.Common.Constants).RODUX_KEY
local NetworkStatus = dependencies.RoduxNetworking.Enum.NetworkStatus
local NetworkingFriends = dependencies.NetworkingFriends
local NetworkingContacts = dependencies.NetworkingContacts
local Selectors = dependencies.RoduxContacts.Selectors
local memoize = dependencies.memoize
local getDeepValue = dependencies.SocialLibraries.Dictionary.getDeepValue
local getDeviceContacts = require(script.Parent.getDeviceContacts)
local decorateMatchedContact = require(script.Parent.decorateMatchedContact)

return function(a1)
    -- Line: 16
    -- upvalues: getDeepValue (val), RODUX_KEY (val), memoize (val), getDeviceContacts (val)
    -- upvalues: decorateMatchedContact (val), Selectors (val), NetworkingFriends (val), NetworkStatus (val)
    -- upvalues: NetworkingContacts (val)
    local LocalUserId = a1.LocalUserId
    local v1 = getDeepValue(a1, RODUX_KEY .. ".Contacts")
    local v2 = memoize(getDeviceContacts)(v1)
    local v3 = decorateMatchedContact(Selectors.sortContacts(a1), v1)
    local v4 = true

    if (NetworkingFriends.RequestFriendshipFromContactId.getStatus(a1, LocalUserId))
        ~= NetworkStatus.Fetching then
        v4 = true

        if (NetworkingContacts.FindContactFriends.getStatus(a1, LocalUserId))
            ~= NetworkStatus.Fetching then
            v4 = true

            if (NetworkingContacts.GetContactEntitiesByContactId.getStatus(a1, LocalUserId))
                ~= NetworkStatus.Fetching then
                v4 = (NetworkingContacts.UploadContactsByUser.getStatus(a1, LocalUserId))
                    == NetworkStatus.Fetching
            end
        end
    end

    return {
        localUserId = a1.LocalUserId,
        matchedContacts = v3,
        deviceContacts = v2,
        screenSize = a1.ScreenSize,
        isFetching = v4,
    }
end