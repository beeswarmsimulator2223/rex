-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.validationFolders.CurveAnimBonesAllowed.CurveAnimBonesAllowed
-- Decompile time: 4.08 ms

local Parent = script.Parent.Parent.Parent
local HttpService = game:GetService("HttpService")

require(Parent.util.Types)

local ValidationEnums = require(Parent.validationSystem.ValidationEnums)
local ErrorSourceStrings = require(Parent.validationSystem.ErrorSourceStrings)
local APIUtil = require(Parent.util.APIUtil)
local v1 = {
    categories = {
        ValidationEnums.UploadCategory.EMOTE_ANIMATION,
        ValidationEnums.UploadCategory.ANIMATION,
    },
    requiredData = {ValidationEnums.SharedDataMember.consumerConfig},
    conditionalData = {ValidationEnums.SharedDataMember.curveAnimBoneData},
    expectedFailures = {},
    prereqTests = {ValidationEnums.ValidationModule.CurveAnimDataAvailable},
}

local function checkTrustedCreatorPermission() -- Line: 20; upvalues: APIUtil (val), HttpService (val)
    local v1, u10 = APIUtil.requestAndRetryGet((string.format("https://itemconfiguration.%s/v1/permissions/action-allowed-for-item-type?trustedCreatorCheck=true&action=1&assetType=61", APIUtil.getBaseDomain())))

    if not v1 then
        return false, "Failed to check trusted creator permission: " .. tostring(u10)
    end

    local success, err = pcall(function() -- Line: 31; upvalues: HttpService (upval), u10 (val)
        return HttpService:JSONDecode(u10)
    end)

    if not success then
        return false, "Failed to decode permission response"
    end

    return err.isActionAllowed == true, nil
end

function v1.run(a1, a2)
    -- Line: 41
    -- upvalues: ValidationEnums (val), ErrorSourceStrings (val), checkTrustedCreatorPermission (val)
    local validationEnv = a2.consumerConfig.validationEnv

    if validationEnv == ValidationEnums.ValidationEnv.IEC then
        a1:fail(ErrorSourceStrings.Keys.CurveAnim_BonesNotAllowed)
        return
    end

    if validationEnv == ValidationEnums.ValidationEnv.Backend then
        if not a2.consumerConfig.backendConfigs.isUserInTrustedCreatorProgram then
            a1:fail(ErrorSourceStrings.Keys.CurveAnim_BonesNotAllowed)
        end

        return
    end

    local v1, v2 = checkTrustedCreatorPermission()

    if v2 then
        a1:forceError(v2)
    end

    if not v1 then
        a1:fail(ErrorSourceStrings.Keys.CurveAnim_BonesNotAllowed)
    end
end

return v1