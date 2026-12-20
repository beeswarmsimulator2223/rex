-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.util.BundlesMetadata
-- Decompile time: 1.94 ms

local HttpRbxApiService = game:GetService("HttpRbxApiService")
local HttpService = game:GetService("HttpService")
local Parent = script.Parent.Parent
local Promise = require(Parent.Parent.Promise)
local APIUtil = require(Parent.util.APIUtil)

return {
    fetch = function() -- Line: 42; upvalues: Promise (val), HttpService (val), HttpRbxApiService (val), APIUtil (val)
        return Promise.try(function()
            -- Line: 43
            -- upvalues: HttpService (upval), HttpRbxApiService (upval), APIUtil (upval)
            return HttpService:JSONDecode((HttpRbxApiService:GetAsyncFullUrl((("https://itemconfiguration.%*/v1/bundles/metadata"):format((APIUtil.getBaseDomain()))))))
        end)
    end,
    mock = function() -- Line: 50
        return {
            isBundlesControllerEnabled = true,
            isBundlesCreationEnabled = true,
            isBundlesPublishingEnabled = true,
            allowedBundleTypeSettings = {
                Body = {
                    marketplaceFeePercentage = 30,
                    allowedAssetTypeSettings = {
                        DynamicHead = {
                            minimumQuantity = 1,
                            maximumQuantity = 1,
                            isEligibleForUpload = true,
                            allowedFileExtensions = {".rbxm"},
                        },
                        EyebrowAccessory = {
                            minimumQuantity = 0,
                            maximumQuantity = 1,
                            isEligibleForUpload = true,
                            allowedFileExtensions = {".rbxm"},
                        },
                        EyelashAccessory = {
                            minimumQuantity = 0,
                            maximumQuantity = 1,
                            isEligibleForUpload = true,
                            allowedFileExtensions = {".rbxm"},
                        },
                        HairAccessory = {
                            minimumQuantity = 0,
                            maximumQuantity = 1,
                            isEligibleForUpload = true,
                            allowedFileExtensions = {".rbxm"},
                        },
                        LeftArm = {
                            minimumQuantity = 1,
                            maximumQuantity = 1,
                            isEligibleForUpload = true,
                            allowedFileExtensions = {".rbxm"},
                        },
                        LeftLeg = {
                            minimumQuantity = 1,
                            maximumQuantity = 1,
                            isEligibleForUpload = true,
                            allowedFileExtensions = {".rbxm"},
                        },
                        RightArm = {
                            minimumQuantity = 1,
                            maximumQuantity = 1,
                            isEligibleForUpload = true,
                            allowedFileExtensions = {".rbxm"},
                        },
                        RightLeg = {
                            minimumQuantity = 1,
                            maximumQuantity = 1,
                            isEligibleForUpload = true,
                            allowedFileExtensions = {".rbxm"},
                        },
                        Torso = {
                            minimumQuantity = 1,
                            maximumQuantity = 1,
                            isEligibleForUpload = true,
                            allowedFileExtensions = {".rbxm"},
                        },
                    },
                    allowedPriceRange = {minimumPrice = 0, maximumPrice = 10000},
                },
                DynamicHead = {
                    marketplaceFeePercentage = 30,
                    allowedAssetTypeSettings = {
                        DynamicHead = {
                            minimumQuantity = 1,
                            maximumQuantity = 1,
                            isEligibleForUpload = true,
                            allowedFileExtensions = {".rbxm"},
                        },
                        EyebrowAccessory = {
                            minimumQuantity = 0,
                            maximumQuantity = 1,
                            isEligibleForUpload = true,
                            allowedFileExtensions = {".rbxm"},
                        },
                        EyelashAccessory = {
                            minimumQuantity = 0,
                            maximumQuantity = 1,
                            isEligibleForUpload = true,
                            allowedFileExtensions = {".rbxm"},
                        },
                    },
                    allowedPriceRange = {minimumPrice = 0, maximumPrice = 10000},
                },
            },
        }
    end,
}