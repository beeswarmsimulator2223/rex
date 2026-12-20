-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.validationFolders.TexturePackConsistent.TexturePackConsistent
-- Decompile time: 3.14 ms

local UGCValidationService = game:GetService("UGCValidationService")
local Parent = script.Parent.Parent.Parent

require(Parent.util.Types)

local ValidationEnums = require(Parent.validationSystem.ValidationEnums)
local ErrorSourceStrings = require(Parent.validationSystem.ErrorSourceStrings)
local TexturePackUtils = require(Parent.util.TexturePackUtils)
local getFFlagUGCValidateTexturePack = require(Parent.flags.getFFlagUGCValidateTexturePack)
local getFFlagUGCValidateTexturePackOnRCCOnly = require(Parent.flags.getFFlagUGCValidateTexturePackOnRCCOnly)
local getFFlagUGCValidationAllowFullVaas = require(Parent.flags.getFFlagUGCValidationAllowFullVaas)
local u37 = {Publish = true, Backend = true, InExpServer = true, Internal = true}
local u38 = {InExpServer = true, InExpClient = true}

return {
    categories = {
        ValidationEnums.UploadCategory.TORSO_AND_LIMBS,
        ValidationEnums.UploadCategory.DYNAMIC_HEAD,
        ValidationEnums.UploadCategory.LAYERED_CLOTHING,
        ValidationEnums.UploadCategory.EYEBROW_EYELASH,
        ValidationEnums.UploadCategory.RIGID_ACCESSORY,
    },
    requiredData = {},
    expectedFailures = {},
    run = function(a1, a2)
        -- Line: 47
        -- upvalues: getFFlagUGCValidateTexturePack (val), u38 (val), getFFlagUGCValidationAllowFullVaas (val)
        -- upvalues: ValidationEnums (val), u37 (val), getFFlagUGCValidateTexturePackOnRCCOnly (val)
        -- upvalues: TexturePackUtils (val), ErrorSourceStrings (val), UGCValidationService (val)
        local err, success

        if not getFFlagUGCValidateTexturePack() then
            return
        end

        local rootInstance = a2.rootInstance
        local consumerConfig = a2.consumerConfig

        if u38[consumerConfig.source] == true then
            return
        end

        local isVaaS = getFFlagUGCValidationAllowFullVaas() and consumerConfig.isVaaS
        local v1 = if not isVaaS then
            u37[consumerConfig.source] == true
        else
            consumerConfig.validationEnv == ValidationEnums.ValidationEnv.Backend
        local uploadCategory = a2.uploadCategory
        local v2 = true

        if uploadCategory ~= ValidationEnums.UploadCategory.TORSO_AND_LIMBS then
            v2 = uploadCategory == ValidationEnums.UploadCategory.DYNAMIC_HEAD
        end

        if not getFFlagUGCValidateTexturePackOnRCCOnly() then
            for i, j in (TexturePackUtils.findSurfaceAppearancesMissingTexturePacks(rootInstance, v2)) do
                a1:fail(
                    ErrorSourceStrings.Keys.TexturePackInvalidURL,
                    {SurfaceAppearanceName = j:GetFullName()},
                    j
                )
            end
        elseif v1 then
            for k, n in (TexturePackUtils.findSurfaceAppearancesMissingTexturePacks(rootInstance, v2)) do
                a1:fail(
                    ErrorSourceStrings.Keys.TexturePackInvalidURL,
                    {SurfaceAppearanceName = n:GetFullName()},
                    n
                )
            end
        end

        local v3 = a1

        for m, i5 in TexturePackUtils.findSurfaceAppearancesWithTexturePacks(rootInstance) do
            success, err = pcall(function() -- Line: 94; upvalues: UGCValidationService (upval), i5 (val)
                return UGCValidationService:DoesSurfaceAppearanceMatchTexturePackAsync(i5)
            end)

            if not success then
                if v1 then
                    v3:forceError((("Failed to download TexturePack for SurfaceAppearance '%*'."):format((i5:GetFullName()))))
                end

                v3:fail(
                    ErrorSourceStrings.Keys.TexturePack_DownloadFailed,
                    {SurfaceAppearanceName = i5:GetFullName()},
                    i5
                )
            elseif not err then
                v3:fail(
                    ErrorSourceStrings.Keys.TexturePack_Mismatch,
                    {SurfaceAppearanceName = i5:GetFullName()},
                    i5
                )
            end
        end
    end,
}