-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.LegallySensitiveContent.LegallySensitiveContent.Utils.AuditUtils
-- Decompile time: 4.05 ms

local Parent = script.Parent.Parent
local CryptoUtils = require(script.Parent.CryptoUtils)
local LegallySensitiveContentConstants = require(Parent.Constants.LegallySensitiveContentConstants)
local Base64 = (require(Parent.dependencies)).Base64
local ConsentName = require(Parent.Enums.ConsentName)

require(Parent.Types.LegallySensitiveContentTypes)

local function getAuditDataForConsent(a1, a2)
    -- Line: 18
    -- upvalues: ConsentName (val), LegallySensitiveContentConstants (val)
    -- types: a2: table
    local v1 = {}
    v1[ConsentName.phoneNumberDiscoverabilityUpsell] = {
        {
            consentStringTemplate = a2.phoneNumberDiscoverabilityUpsellNotNow,
            sourceContentId = LegallySensitiveContentConstants.phoneNumberDiscoverabilityUpsell.notNowSourceContentId,
        },
        {
            consentStringTemplate = a2.phoneNumberDiscoverabilityUpsellTurnOn,
            sourceContentId = LegallySensitiveContentConstants.phoneNumberDiscoverabilityUpsell.turnOnSourceContentId,
        },
        {
            consentStringTemplate = a2.phoneNumberDiscoverabilityUpsellTitle,
            sourceContentId = LegallySensitiveContentConstants.phoneNumberDiscoverabilityUpsell.titleSourceContentId,
        },
        {
            consentStringTemplate = a2.phoneNumberDiscoverabilityUpsellContent,
            sourceContentId = LegallySensitiveContentConstants.phoneNumberDiscoverabilityUpsell.contentSourceContentId,
        },
    }
    v1[ConsentName.PhotoToAvatar] = {
        {
            consentStringTemplate = a2.photoToAvatarTitle,
            sourceContentId = LegallySensitiveContentConstants.photoToAvatar.titleSourceContentId,
        },
        {
            consentStringTemplate = a2.photoToAvatarBodyText,
            sourceContentId = LegallySensitiveContentConstants.photoToAvatar.bodyTextSourceContentId,
        },
        {
            consentStringTemplate = a2.photoToAvatarPrivacyLinkText,
            sourceContentId = LegallySensitiveContentConstants.photoToAvatar.privacyLinkTextSourceContentId,
        },
        {
            consentStringTemplate = a2.photoToAvatarAgreeButton,
            sourceContentId = LegallySensitiveContentConstants.photoToAvatar.agreeButtonSourceContentId,
        },
        {
            consentStringTemplate = a2.photoToAvatarCancelButton,
            sourceContentId = LegallySensitiveContentConstants.photoToAvatar.cancelButtonSourceContentId,
        },
    }
    v1[ConsentName.allowMarketingEmailCheckboxAccountUpgrade] = {
        {
            consentStringTemplate = a2.allowMarketingEmailCheckboxAccountUpgradeConsent,
            sourceContentId = LegallySensitiveContentConstants.allowMarketingEmailCheckboxAccountUpgrade.consentSourceContentId,
        },
    }
    v1[ConsentName.allowMarketingEmailAutoOptInAccountUpgrade] = {}
    local v2 = v1[a1]

    if v2 then
        return v2
    end

    return {}
end

local function getAuditHeaderValue(a1, a2, a3)
    -- Line: 108
    -- upvalues: CryptoUtils (val)
    -- types: a1: table, a2: string, a3: table?
    local v1
    local v2 = {}
    local v3, v4 = a2, a3

    for i, v in ipairs(a1) do
        v1 = {hash = CryptoUtils.hashStringWithFnv1a32(v.consentStringTemplate)}

        if v.vars ~= nil then
            for k, i2 in pairs(v.vars) do
                v1[k] = i2
            end
        end

        v2[v.sourceContentId] = v1
    end

    local v5 = {surface = v3}
    v5.content = if next(v2) == nil then nil else v2

    if v4 then
        for k2, j in pairs(v4) do
            v5[k2] = j
        end
    end

    return (game:GetService("HttpService")):JSONEncode(v5)
end

return {
    getAuditDataForConsent = getAuditDataForConsent,
    getAuditHeaderValue = getAuditHeaderValue,
    getEncodedAuditHeader = function(a1, a2, a3, a4)
        -- Line: 149
        -- upvalues: getAuditDataForConsent (val), getAuditHeaderValue (val), Base64 (val)
        -- types: a2: table, a3: string, a4: table?
        return (Base64.EncodeUrl((getAuditHeaderValue(getAuditDataForConsent(a1, a2), a3, a4))))
    end,
}