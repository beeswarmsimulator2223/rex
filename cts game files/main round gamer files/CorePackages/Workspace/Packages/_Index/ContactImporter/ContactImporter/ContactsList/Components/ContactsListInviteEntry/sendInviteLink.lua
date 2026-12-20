-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ContactImporter.ContactImporter.ContactsList.Components.ContactsListInviteEntry.sendInviteLink
-- Decompile time: 5.40 ms

local ContactImporter = script:FindFirstAncestor("ContactImporter")
local dependencies = require(ContactImporter.dependencies)
local useDispatch = dependencies.useDispatch
local ShareLinksNetworking = dependencies.ShareLinksNetworking
local ShareLinksRodux = dependencies.ShareLinksRodux
local TextKeys = require(ContactImporter.Common.TextKeys)
local useLocalization = dependencies.useLocalization
local RoduxContacts = dependencies.RoduxContacts
local React = dependencies.React
local Promise = dependencies.Promise
local useAnalytics = require(ContactImporter.Analytics.useAnalytics)
local EventNames = require(ContactImporter.Analytics.Enums.EventNames)

local function v1(a1) -- Line: 20; upvalues: Promise (val); types: a1: table
    return function(a1_2) -- Line: 21; upvalues: a1 (val), Promise (upval)
        return (a1.smsProtocol:supportsSMS()):andThen(function(a1_3)
            -- Line: 22
            -- upvalues: a1 (upval), a1_2 (val), Promise (upval)
            if a1_3 then
                return a1.smsProtocol:sendSMS({address = a1.address, message = a1_2})
            end

            return Promise.reject()
        end)
    end
end

return function(a1)
    -- Line: 32
    -- upvalues: useDispatch (val), React (val), useAnalytics (val), EventNames (val), useLocalization (val)
    -- upvalues: TextKeys (val), ShareLinksNetworking (val), ShareLinksRodux (val), Promise (val), RoduxContacts (val)
    -- types: a1: table
    local u2 = useDispatch()
    local v1, u7 = React.useState(false)

    local function u8() -- Line: 35; upvalues: u7 (val)
        u7(false)
    end

    local u10 = useAnalytics()
    local u11 = nil

    local function u12() -- Line: 41; upvalues: u10 (val), EventNames (upval), u11 (ref), u7 (val)
        u10.fireAnalyticsEvent(
            EventNames.InviteContact,
            {offNetworkFriendRequestLinkId = u11}
        )

        u7(false)
    end

    local u17 = useLocalization({rootMessage = TextKeys.SMS_DEFAULT_MESSAGE})

    local function v2(a1) -- Line: 51; upvalues: u11 (ref); types: a1: table
        return function(a1_2) -- Line: 52; upvalues: u11 (upval), a1 (val); types: a1_2: table
            local shortUrl = a1_2.responseBody.shortUrl
            u11 = a1_2.responseBody.linkId

            return shortUrl .. "\n\n" .. a1.rootMessage
        end
    end

    return {
        sendInvite = function()
            -- Line: 61
            -- upvalues: u7 (val), u2 (val), ShareLinksNetworking (upval), ShareLinksRodux (upval), u17 (val), u11 (ref)
            -- upvalues: a1 (val), Promise (upval), RoduxContacts (upval), u12 (val), u8 (val)
            u7(true)

            local v1 = u2(
                (ShareLinksNetworking.GenerateLink.API({
                    linkType = ShareLinksRodux.Enums.LinkType.FriendInvite.rawValue(),
                }))
            )
            local u16 = u17
            v1 = v1:andThen(function(a1) -- Line: 52; upvalues: u11 (upval), u16 (val); types: a1: table
                local shortUrl = a1.responseBody.shortUrl
                u11 = a1.responseBody.linkId

                return shortUrl .. "\n\n" .. u16.rootMessage
            end)
            local u21 = a1
            v1 = v1:andThen(function(a1) -- Line: 21; upvalues: u21 (val), Promise (upval)
                return (u21.smsProtocol:supportsSMS()):andThen(function(a1_2)
                    -- Line: 22
                    -- upvalues: u21 (upval), a1 (val), Promise (upval)
                    if a1_2 then
                        return u21.smsProtocol:sendSMS({address = u21.address, message = a1})
                    end

                    return Promise.reject()
                end)
            end)
            v1 = v1:andThen(
                (u2(
                    (RoduxContacts.Actions.RequestSent({id = a1.deviceContactId}))
                ))
            )
            v1 = v1:andThen(u12)

            return v1:catch(u8)
        end,
        isLoading = v1,
    }
end