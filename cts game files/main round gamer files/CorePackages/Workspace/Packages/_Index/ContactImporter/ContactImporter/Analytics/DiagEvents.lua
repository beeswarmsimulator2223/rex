-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ContactImporter.ContactImporter.Analytics.DiagEvents
-- Decompile time: 1.41 ms

local EventNames = require(script.Parent.Enums.EventNames)
local v1 = {}
v1[EventNames.ContactImportModalPageLoad] = {name = game:DefineFastString("ContactImportModalPageLoadCounter", "ContactImportModalPageLoad")}
v1[EventNames.ContactImportModalClose] = {name = game:DefineFastString("ContactImportModalCloseCounter", "ContactImportModalClose")}
v1[EventNames.ContactImportModalContinue] = {name = game:DefineFastString("ContactImportModalContinueCounter", "ContactImportModalContinue")}
v1[EventNames.ContactImportModalAddFriends] = {
    name = game:DefineFastString("ContactImportModalAddFriendsCounter", "ContactImportModalAddFriends"),
}
v1[EventNames.ContactsListLoaded] = {name = game:DefineFastString("ContactsListLoadedCounter", "ContactsListLoaded")}
v1[EventNames.RequestFriendship] = {
    name = game:DefineFastString("ContactImporterRequestFriendshipCounter", "ContactImporterFriendshipRequest"),
}
v1[EventNames.InviteContact] = {
    name = game:DefineFastString("ContactImporterInviteContactCounter", "ContactImporterInviteContact"),
}
v1[EventNames.ContactImportingTime] = {name = game:DefineFastString("ContactImportingTimeStat", "ContactImportingTime")}
v1[EventNames.CloseContactListButton] = {name = game:DefineFastString("CloseContactListButtonCounter", "CloseContactListButton")}
v1[EventNames.CloseContactListCross] = {name = game:DefineFastString("CloseContactListCrossCounter", "CloseContactListCross")}
v1[EventNames.PhoneVerificationWebview] = {name = game:DefineFastString("PhoneVerificationWebviewCounter", "PhoneVerificationWebview")}
v1[EventNames.PhoneVerificationClose] = {name = game:DefineFastString("PhoneVerificationCloseCounter", "PhoneVerificationCloseWebview")}
v1[EventNames.FailedGetContactsFromDevice] = {name = game:DefineFastString("FailedGetContactsFromDeviceCounter", "FailedGetContactsFromDevice")}
v1[EventNames.FailedFormatContactsFromDevice] = {
    name = game:DefineFastString("FailedFormatContactsFromDeviceCounter", "FailedFormatContactsFromDevice"),
}
v1[EventNames.FailedUploadContactsFromDevice] = {
    name = game:DefineFastString("FailedUploadContactsFromDeviceCounter", "FailedUploadContactsFromDevice"),
}
v1[EventNames.FailedFindContacts] = {name = game:DefineFastString("FailedFindContactsCounter", "FailedFindContacts")}
v1[EventNames.FailedGetContactEntities] = {name = game:DefineFastString("FailedGetContactEntitiesCounter", "FailedGetContactEntities")}
v1[EventNames.FindFriendsButtonClicked] = {name = game:DefineFastString("FindFriendsButtonClickedCounter", "FindFriendsButtonClicked")}

return v1