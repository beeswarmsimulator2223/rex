-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.validationSystem.dataFetchModules.FetchContentIds
-- Decompile time: 2.96 ms

local Parent = script.Parent.Parent.Parent
local Constants = require(Parent.Constants)
local ParseContentIds = require(Parent.util.ParseContentIds)

require(Parent.util.Types)

local getFFlagUGCValidateVersionedContentIds = require(Parent.flags.getFFlagUGCValidateVersionedContentIds)

return {
    getData = function(a1)
        -- Line: 11
        -- upvalues: Constants (val), getFFlagUGCValidateVersionedContentIds (val), ParseContentIds (val)
        local v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11
        local rootInstance = a1.rootInstance
        local v12 = {}
        local Descendants = rootInstance:GetDescendants()

        table.insert(Descendants, rootInstance)

        local v13 = nil
        local v14 = nil

        for i, j in Descendants, v13, v14 do
            v11 = Constants.CONTENT_ID_FIELDS[j.ClassName]

            if v11 then
                v2 = nil
                v3 = nil

                for k, n in v11, v2, v3 do
                    v5 = j[n]

                    if v5 ~= "" then
                        v7 = nil

                        if not getFFlagUGCValidateVersionedContentIds() then
                            v6 = ParseContentIds.tryGetAssetIdFromContentId(v5)
                        else
                            v8, v9 = ParseContentIds.tryParseContentId(v5)
                            v6 = v8
                            v7 = v9
                        end

                        if v6 ~= nil then
                            if v12[v6] == nil then
                                v12[v6] = {}
                            end

                            table.insert(
                                v12[v6],
                                {fieldName = n, instance = j, version = v7}
                            )
                        end
                    end
                end

                v1 = Constants.CONTENT_FIELDS_WITHOUT_CONTENTID[j.ClassName]

                if v1 then
                    v3 = nil
                    v4 = nil

                    for m, i5 in v1, v3, v4 do
                        v6 = j[i5]

                        if v6.SourceType == Enum.ContentSourceType.Uri then
                            v8 = nil

                            if not getFFlagUGCValidateVersionedContentIds() then
                                v7 = ParseContentIds.tryGetAssetIdFromContentId(v6.Uri)
                            else
                                v9, v10 = ParseContentIds.tryParseContentId(v6.Uri)
                                v7 = v9
                                v8 = v10
                            end

                            if v7 ~= nil then
                                if v12[v7] == nil then
                                    v12[v7] = {}
                                end

                                table.insert(
                                    v12[v7],
                                    {fieldName = i5, instance = j, version = v8}
                                )
                            end
                        end
                    end
                end
            end
        end

        return v12
    end,
}