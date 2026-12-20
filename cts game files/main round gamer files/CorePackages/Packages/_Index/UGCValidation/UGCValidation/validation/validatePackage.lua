-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.validation.validatePackage
-- Decompile time: 1.38 ms

local Parent = script.Parent.Parent
local Analytics = require(Parent.Analytics)
local Constants = require(Parent.Constants)
local validateSingleInstance = require(Parent.validation.validateSingleInstance)
local validateAssetCreator = require(Parent.validation.validateAssetCreator)
local ParseContentIds = require(Parent.util.ParseContentIds)

require(Parent.util.Types)

return function(a1)
    -- Line: 12
    -- upvalues: validateSingleInstance (val), ParseContentIds (val), Constants (val), Analytics (val)
    -- upvalues: validateAssetCreator (val)
    assert(a1.instances ~= nil, "instances required in validationContext for validatePackage")

    local instances = a1.instances
    local restrictedUserIds = a1.restrictedUserIds
    local v1, v2 = validateSingleInstance(instances, a1)

    if not v1 then
        return v1, v2
    end

    local v3 = instances[1]
    local v4 = {}

    if restrictedUserIds and #restrictedUserIds ~= 0 then
        if ParseContentIds.parseWithErrorCheck(
            {},
            v4,
            v3,
            Constants.PACKAGE_CONTENT_ID_FIELDS,
            nil,
            a1
        ) then
            return validateAssetCreator(v4, a1)
        end

        Analytics.reportFailure(Analytics.ErrorType.validatePackage_FailedToParse, nil, a1)

        return false,
            {
                string.format("Failed to parse package data for model '%s'. Make sure the packageId is valid and try again.", v3:GetFullName()),
            }
    end

    return true
end