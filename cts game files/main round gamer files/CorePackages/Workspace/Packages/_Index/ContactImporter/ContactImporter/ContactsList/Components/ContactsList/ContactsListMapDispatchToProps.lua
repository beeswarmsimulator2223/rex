-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ContactImporter.ContactImporter.ContactsList.Components.ContactsList.ContactsListMapDispatchToProps
-- Decompile time: 1.31 ms

local Parent_2 = script.Parent.Parent.Parent.Parent
local Parent = Parent_2.Parent
local dependencies = require(Parent_2.dependencies)

require(Parent_2.Common.LocalTypes)

local NetworkingContacts = dependencies.NetworkingContacts
local RoduxContacts = dependencies.RoduxContacts
local Promise = dependencies.Promise
local llama = dependencies.llama
local friendsStoreChallengeNetwork = require(Parent_2.Networking.friendsStoreChallengeNetwork)
local u27 = require(Parent.DataHydration).Friends.FriendsStore.get()

return function(a1)
    -- Line: 13
    -- upvalues: u27 (val), friendsStoreChallengeNetwork (val), NetworkingContacts (val), llama (val), Promise (val)
    -- upvalues: RoduxContacts (val)
    return {
        requestFriendship = function(a1) -- Line: 15; upvalues: u27 (upval), friendsStoreChallengeNetwork (upval)
            return u27.RequestFriendship(
                a1.contactId,
                nil,
                {isContact = true},
                friendsStoreChallengeNetwork
            )
        end,
        findContacts = function() -- Line: 23; upvalues: a1 (val), NetworkingContacts (upval)
            return a1(NetworkingContacts.FindContactFriends.API()):andThen(function(a1) -- Line: 24
                return a1.responseBody.userContactIds
            end)
        end,
        getContactEntities = function(a1_2) -- Line: 28; upvalues: llama (upval), Promise (upval), a1 (val), NetworkingContacts (upval)
            if not llama.isEmpty(a1_2) and a1_2 then
                return a1(NetworkingContacts.GetContactEntitiesByContactId.API(a1_2))
            end

            return Promise.resolve()
        end,
        uploadContacts = function(a1_2) -- Line: 35; upvalues: a1 (val), NetworkingContacts (upval)
            return a1(NetworkingContacts.UploadContactsByUser.API(a1_2))
        end,
        deviceContactsReceived = function(a1_2) -- Line: 38; upvalues: a1 (val), RoduxContacts (upval)
            return a1(RoduxContacts.Actions.DeviceContactsReceived(a1_2))
        end,
        requestSent = function(a1_2) -- Line: 41; upvalues: a1 (val), RoduxContacts (upval)
            return a1(
                RoduxContacts.Actions.RequestSent({id = a1_2})
            )
        end,
    }
end