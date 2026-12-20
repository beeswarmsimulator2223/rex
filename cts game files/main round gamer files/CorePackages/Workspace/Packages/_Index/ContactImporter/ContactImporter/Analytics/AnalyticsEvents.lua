-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ContactImporter.ContactImporter.Analytics.AnalyticsEvents
-- Decompile time: 3.66 ms

local Parent_2 = script.Parent.Parent
local Parent = Parent_2.Parent
local dependencies = require(Parent_2.dependencies)
local EventNames = require(script.Parent.Enums.EventNames)
local SocialLuaAnalytics = require(Parent.SocialLuaAnalytics)
local Dash = dependencies.Dash
local Enums = SocialLuaAnalytics.Analytics.Enums
local Contexts = Enums.Contexts
local EventTypes = Enums.EventTypes
local BtnValues = require(script.Parent.Enums.BtnValues)
local FieldNames = require(script.Parent.FieldNames)
local getFIntContactImporterUploadContactsMax = require(Parent_2.Flags.getFIntContactImporterUploadContactsMax)
local getFIntContactImporterUploadContactsMin = require(Parent_2.Flags.getFIntContactImporterUploadContactsMin)
local identity = Dash.identity
local v1 = {}
v1[EventNames.ContactImportModalPageLoad] = {context = Contexts.ContactImport, eventType = EventTypes.ContactImportModalPageLoad}
v1[EventNames.ContactImportModalContinue] = {
    context = Contexts.ContactImport,
    eventType = EventTypes.ContactImportModalClick,
    additionalInfo = {btn = BtnValues.ContactImporter},
}
v1[EventNames.ContactImportModalAddFriends] = {
    context = Contexts.ContactImport,
    eventType = EventTypes.ContactImportModalClick,
    additionalInfo = {btn = BtnValues.AddFriends},
    formatRulesForAdditionalInfo = {isLoaded = identity, loadingTime = identity},
}
v1[EventNames.ContactImportModalClose] = {
    context = Contexts.ContactImport,
    eventType = EventTypes.ContactImportModalClick,
    additionalInfo = {btn = BtnValues.Close},
    formatRulesForAdditionalInfo = {isLoaded = identity, loadingTime = identity},
}
v1[EventNames.ContactsListLoaded] = {
    context = Contexts.ContactImport,
    eventType = EventTypes.ContactsListLoaded,
    formatRulesForAdditionalInfo = {
        [FieldNames.NumTotalContactsImported] = identity,
        [FieldNames.NumMatchedContacts] = identity,
        ["didBypassFetchContacts"] = identity,
        [FieldNames.NumTotalContactsOnDevice] = identity,
        [FieldNames.NumMaxContacts] = getFIntContactImporterUploadContactsMax,
        [FieldNames.NumMinContacts] = getFIntContactImporterUploadContactsMin,
    },
}
v1[EventNames.RequestFriendship] = {
    context = Contexts.ContactImport,
    eventType = EventTypes.ButtonClick,
    additionalInfo = {btn = BtnValues.RequestFriendship},
    formatRulesForAdditionalInfo = {requestedId = identity},
}
v1[EventNames.InviteContact] = {
    context = Contexts.ContactImport,
    eventType = EventTypes.ButtonClick,
    additionalInfo = {isShortUrlEnabled = true, btn = BtnValues.InviteContact},
    formatRulesForAdditionalInfo = {offNetworkFriendRequestLinkId = identity},
}
v1[EventNames.CloseContactListButton] = {
    context = Contexts.ContactImport,
    eventType = EventTypes.ButtonClick,
    additionalInfo = {btn = BtnValues.CloseContactListButton},
    formatRulesForAdditionalInfo = {isLoading = identity, loadingTime = identity},
}
v1[EventNames.CloseContactListCross] = {
    context = Contexts.ContactImport,
    eventType = EventTypes.ButtonClick,
    additionalInfo = {btn = BtnValues.CloseContactListCross},
    formatRulesForAdditionalInfo = {isLoading = identity, loadingTime = identity},
}
v1[EventNames.ContactImportingTime] = {
    context = Contexts.ContactImport,
    eventType = EventTypes.ContactImportingTime,
    formatRulesForAdditionalInfo = {
        isSuccessfulUpload = identity,
        failedStep = identity,
        [FieldNames.NumTotalContactsImported] = identity,
        [FieldNames.NumMatchedContacts] = identity,
        ["loadingTime"] = identity,
        ["didBypassFetchContacts"] = identity,
        [FieldNames.NumTotalContactsOnDevice] = identity,
        [FieldNames.NumMaxContacts] = getFIntContactImporterUploadContactsMax,
        [FieldNames.NumMinContacts] = getFIntContactImporterUploadContactsMin,
    },
}
v1[EventNames.PhoneVerificationWebview] = {context = Contexts.ContactImport, eventType = EventTypes.NavigateToPhoneVerification}
v1[EventNames.PhoneVerificationClose] = {
    context = Contexts.ContactImport,
    eventType = EventTypes.PhoneVerificationClose,
    formatRulesForAdditionalInfo = {isPhoneVerified = identity},
}
v1[EventNames.FindFriendsButtonClicked] = {
    context = Contexts.ContactImport,
    eventType = EventTypes.ButtonClick,
    additionalInfo = {btn = BtnValues.FindFriendsButton},
}

return v1