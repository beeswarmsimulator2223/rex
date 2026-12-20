-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.validationSystem.dataFetchModules.FetchHSRAssets
-- Decompile time: 2.43 ms

local Parent = script.Parent.Parent.Parent
local ParseContentIds = require(Parent.util.ParseContentIds)
local ValidationEnums = require(Parent.validationSystem.ValidationEnums)

require(Parent.util.Types)

local getFFlagUGCValidateVersionedContentIds = require(Parent.flags.getFFlagUGCValidateVersionedContentIds)

return {
    getData = function(a1, a2)
        -- Line: 11
        -- upvalues: ValidationEnums (val), getFFlagUGCValidateVersionedContentIds (val), ParseContentIds (val)
        -- types: a1: userdata
        local err, success, v1, v2, v3

        if a2.consumerEnv == ValidationEnums.ConsumerEnv.IEC then
            return {}
        end

        local v4 = {}
        local Descendants = a1:GetDescendants()

        table.insert(Descendants, a1)

        local v5 = nil
        local v6 = nil

        for i, j in Descendants, v5, v6 do
            if j:IsA("WrapLayer") then
                local HSRAssetId = j.HSRAssetId

                if HSRAssetId and HSRAssetId ~= "" then
                    if not getFFlagUGCValidateVersionedContentIds() then
                        v1 = ParseContentIds.tryGetAssetIdFromContentId(HSRAssetId)
                    else
                        v2, v3 = ParseContentIds.tryParseContentId(HSRAssetId)
                        v1 = if not v2 then nil else ParseContentIds.getReferenceKey(v2, v3)
                    end

                    if v1 and not v4[v1] then
                        v2 = a2.preloadedHsrAssets[v1]

                        if not v2 then
                            success, err = pcall(function() -- Line: 57; upvalues: HSRAssetId (val)
                                return game:GetObjectsAllOrNone(HSRAssetId)
                            end)

                            if not success then
                                return nil
                            end

                            v4[v1] = err or {}
                        else
                            v4[v1] = v2
                        end
                    end
                end
            end
        end

        return v4
    end,
}