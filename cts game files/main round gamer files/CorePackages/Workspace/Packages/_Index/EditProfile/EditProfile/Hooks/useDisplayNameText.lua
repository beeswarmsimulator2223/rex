-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.EditProfile.EditProfile.Hooks.useDisplayNameText
-- Decompile time: 1.46 ms

local EditProfile = script:FindFirstAncestor("EditProfile")
local Parent = EditProfile.Parent
local TextKeys = require(EditProfile.Common.TextKeys)
local RealNamesInDisplayNamesIXP = require(EditProfile.Flags.RealNamesInDisplayNamesIXP)
local FFlagEditProfileDisplayNameUseUnder17Description = require(EditProfile.Flags.FFlagEditProfileDisplayNameUseUnder17Description)
local useRealNamesInDisplayNamesEnabled = require(script.Parent.useRealNamesInDisplayNamesEnabled)
local useLocalization = (require(Parent.Localization)).Hooks.useLocalization
local u28 = {
    displayNameCaption = TextKeys.DisplayNameCaption,
    displayNameChangeError = TextKeys.DisplayNameError,
    displayNameChangeMixedCharactersError = TextKeys.DisplayNameError,
    displayNameModalCaption = TextKeys.DisplayNameModalCaption,
    displayNameCoolDownMessage = TextKeys.DisplayNameRecently,
    displayNameTooShortError = TextKeys.DisplayNameTooShort,
    displayNameUpdatedMessage = TextKeys.DisplayNameUpdated,
    displayNameEditMessage = TextKeys.EditDisplayName,
    displayNameTitle = TextKeys.DisplayName,
    nameTooShortError = TextKeys.NameTooShortError,
    nameTooLongError = TextKeys.NameTooLongError,
    nameUnsupportedCharsError = TextKeys.NameUnsupportedCharsError,
    nameInappropriateError = TextKeys.NameInappropriateError,
    nameHasChangedError = TextKeys.NameHasChangedError,
    nameNotAvailableError = TextKeys.NameNotAvailableError,
    searchForFriendsPrompt = TextKeys.SearchForFriendPrompt,
}
local u45 = {
    displayNameCaption = TextKeys.AgedUpDisplayNameConnectionsCaption,
    displayNameChangeError = TextKeys.AgedUpDisplayNameError,
    displayNameChangeMixedCharactersError = TextKeys.AgedUpDisplayNameMixedCharactersError,
    displayNameModalCaption = TextKeys.AgedUpDisplayNameModalCaption,
    displayNameCoolDownMessage = TextKeys.AgedUpDisplayNameRecently,
    displayNameTooShortError = TextKeys.AgedUpDisplayNameTooShort,
    displayNameUpdatedMessage = TextKeys.AgedUpDisplayNameUpdated,
    displayNameEditMessage = TextKeys.EditAgedUpDisplayName,
    displayNameTitle = TextKeys.AgedUpDisplayName,
    nameTooShortError = TextKeys.AgedUpNameTooShortError,
    nameTooLongError = TextKeys.AgedUpNameTooLongError,
    nameUnsupportedCharsError = TextKeys.AgedUpNameUnsupportedCharsError,
    nameInappropriateError = TextKeys.AgedUpNameInappropriateError,
    nameHasChangedError = TextKeys.AgedUpNameHasChangedError,
    nameNotAvailableError = TextKeys.AgedUpNameNotAvailableError,
    searchForFriendsPrompt = TextKeys.AgedUpSearchForFriendsPrompt,
}

return function()
    -- Line: 55
    -- upvalues: useRealNamesInDisplayNamesEnabled (val), RealNamesInDisplayNamesIXP (val), u45 (val), u28 (val)
    -- upvalues: FFlagEditProfileDisplayNameUseUnder17Description (val), useLocalization (val)
    local v1 = useRealNamesInDisplayNamesEnabled()
    local v2 = if not RealNamesInDisplayNamesIXP.useIsExperimentEnabled({isExposureEnabled = true}) then
        u28
    else
        if not v1 then u28 else u45

    if FFlagEditProfileDisplayNameUseUnder17Description then
        local v3
        v2 = table.clone(v3)
        v2.displayNameCaption = u28.displayNameCaption
        v2.displayNameModalCaption = u28.displayNameModalCaption
    end

    return useLocalization(v2)
end