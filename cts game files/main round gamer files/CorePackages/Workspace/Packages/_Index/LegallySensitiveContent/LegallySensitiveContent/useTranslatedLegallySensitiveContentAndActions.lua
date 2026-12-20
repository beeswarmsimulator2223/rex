-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.LegallySensitiveContent.LegallySensitiveContent.useTranslatedLegallySensitiveContentAndActions
-- Decompile time: 3.12 ms

local LegallySensitiveContent = script:FindFirstAncestor("LegallySensitiveContent")
local Parent = LegallySensitiveContent.Parent

require(Parent.React)

local updateUserSetting = (require(LegallySensitiveContent.Services.userSettingsService)).updateUserSetting
local grantOneTimeUserConsent = (require(LegallySensitiveContent.Services.usersConsentsService)).grantOneTimeUserConsent
local useLocalization = require(LegallySensitiveContent.dependencies).Localization.Hooks.useLocalization
local LegallySensitiveContentConstants = require(LegallySensitiveContent.Constants.LegallySensitiveContentConstants)
local getEncodedAuditHeader = (require(LegallySensitiveContent.Utils.AuditUtils)).getEncodedAuditHeader
local ConsentName = require(LegallySensitiveContent.Enums.ConsentName)

require(LegallySensitiveContent.Types.LegallySensitiveContentTypes)

return function(a1, a2)
    -- Line: 31
    -- upvalues: useLocalization (val), LegallySensitiveContentConstants (val), ConsentName (val)
    -- upvalues: getEncodedAuditHeader (val), updateUserSetting (val), grantOneTimeUserConsent (val)
    -- types: a2: string
    local v1 = {
        phoneNumberDiscoverabilityUpsellNotNow = LegallySensitiveContentConstants.phoneNumberDiscoverabilityUpsell.notNow,
        phoneNumberDiscoverabilityUpsellTurnOn = LegallySensitiveContentConstants.phoneNumberDiscoverabilityUpsell.turnOn,
        phoneNumberDiscoverabilityUpsellTitle = LegallySensitiveContentConstants.phoneNumberDiscoverabilityUpsell.title,
        phoneNumberDiscoverabilityUpsellContent = LegallySensitiveContentConstants.phoneNumberDiscoverabilityUpsell.content,
        photoToAvatarTitle = LegallySensitiveContentConstants.photoToAvatar.title,
        photoToAvatarBodyText = LegallySensitiveContentConstants.photoToAvatar.bodyText,
        photoToAvatarPrivacyLinkText = LegallySensitiveContentConstants.photoToAvatar.privacyLinkText,
        photoToAvatarAgreeButton = LegallySensitiveContentConstants.photoToAvatar.agreeButton,
        photoToAvatarCancelButton = LegallySensitiveContentConstants.photoToAvatar.cancelButton,
    }
    v1.allowMarketingEmailCheckboxAccountUpgradeConsent = if a1
        ~= ConsentName.allowMarketingEmailCheckboxAccountUpgrade then
        nil
    else
        if LegallySensitiveContentConstants.allowMarketingEmailCheckboxAccountUpgrade.consentSourceContentId
            == "" then
            nil
        else
            LegallySensitiveContentConstants.allowMarketingEmailCheckboxAccountUpgrade.consent
    local u45 = useLocalization(v1)
    v1 = {}
    v1[ConsentName.phoneNumberDiscoverabilityUpsell] = {
        wordsOfConsent = {
            notNow = u45.phoneNumberDiscoverabilityUpsellNotNow,
            turnOn = u45.phoneNumberDiscoverabilityUpsellTurnOn,
            title = u45.phoneNumberDiscoverabilityUpsellTitle,
            content = u45.phoneNumberDiscoverabilityUpsellContent,
        },
    }
    v1[ConsentName.allowMarketingEmailCheckboxAccountUpgrade] = {wordsOfConsent = {consent = u45.allowMarketingEmailCheckboxAccountUpgradeConsent}}
    v1[ConsentName.allowMarketingEmailAutoOptInAccountUpgrade] = {wordsOfConsent = {}}

    return v1[a1],
        {
            getBase64EncodedAuditHeader = function(a1_2)
                -- Line: 118
                -- upvalues: getEncodedAuditHeader (upval), a1 (val), u45 (val), a2 (val)
                -- types: a1_2: table?
                return getEncodedAuditHeader(a1, u45, a2, a1_2)
            end,
            updateSettingWithAuditing = function(a1_2, a2_2, a3)
                -- Line: 102
                -- upvalues: getEncodedAuditHeader (upval), a1 (val), u45 (val), a2 (val), updateUserSetting (upval)
                -- types: a1_2: string, a3: table?
                local u8 = getEncodedAuditHeader(a1, u45, a2, a3)
                local success, err = pcall(function()
                    -- Line: 109
                    -- upvalues: updateUserSetting (upval), a1_2 (val), a2_2 (val), u8 (val)
                    updateUserSetting(a1_2, a2_2, u8)
                end)

                if not success then
                    warn("Failed to update setting with auditing:", err)
                end
            end,
            grantOneTimeUserConsentWithAuditing = function(a1_2, a2_2)
                -- Line: 122
                -- upvalues: getEncodedAuditHeader (upval), a1 (val), u45 (val), a2 (val)
                -- upvalues: grantOneTimeUserConsent (upval)
                -- types: a1_2: number?, a2_2: table?
                local u7 = getEncodedAuditHeader(a1, u45, a2, a2_2)
                local success, err = pcall(function()
                    -- Line: 128
                    -- upvalues: grantOneTimeUserConsent (upval), a1 (upval), a1_2 (val), u7 (val)
                    grantOneTimeUserConsent(a1, a1_2, u7)
                end)

                if not success then
                    warn("Failed to grant one time user consent with auditing:", err)
                end
            end,
        }
end