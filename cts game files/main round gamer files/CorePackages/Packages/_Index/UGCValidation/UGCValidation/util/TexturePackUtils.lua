-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.util.TexturePackUtils
-- Decompile time: 7.10 ms

local UGCValidationService = game:GetService("UGCValidationService")
local Parent = script.Parent.Parent
local util = Parent.util
local ParseContentIds = require(util.ParseContentIds)
local flags = Parent.flags
local getFFlagUGCValidateEmptySurfaceAppearance = require(flags.getFFlagUGCValidateEmptySurfaceAppearance)
local v1 = {}

local function findSurfaceAppearances(a1, a2)
    -- Line: 17
    -- upvalues: UGCValidationService (val), ParseContentIds (val), getFFlagUGCValidateEmptySurfaceAppearance (val)
    -- types: a1: userdata, a2: boolean
    local EmissiveMaskContent, PropertyValue
    local v1 = {}
    local v2 = {}
    local Descendants = a1:GetDescendants()

    table.insert(Descendants, a1)

    local v3 = nil
    local v4 = nil

    for i, j in Descendants, v3, v4 do
        if j:IsA("SurfaceAppearance") then
            PropertyValue = UGCValidationService:GetPropertyValue(j, "TexturePack")

            if if not PropertyValue then nil else ParseContentIds.tryGetAssetIdFromContentId(PropertyValue) then
                table.insert(v1, j)
            elseif not getFFlagUGCValidateEmptySurfaceAppearance() then
                table.insert(v2, j)
            else
                if j.ColorMap then
                    EmissiveMaskContent = true

                    if j.ColorMap == "" then
                        if j.MetalnessMap then
                            EmissiveMaskContent = true

                            if j.MetalnessMap == "" then
                                if j.NormalMap then
                                    EmissiveMaskContent = true

                                    if j.NormalMap == "" then
                                        if not j.RoughnessMap then
                                            EmissiveMaskContent = j.EmissiveMaskContent

                                            if EmissiveMaskContent then
                                                EmissiveMaskContent = false

                                                if j.EmissiveMaskContent.SourceType
                                                    == Enum.ContentSourceType.Uri then
                                                    EmissiveMaskContent = j.EmissiveMaskContent.Uri
                                                        and j.EmissiveMaskContent.Uri ~= ""
                                                end
                                            end
                                        else
                                            EmissiveMaskContent = true

                                            if j.RoughnessMap == "" then
                                                EmissiveMaskContent = j.EmissiveMaskContent

                                                if EmissiveMaskContent then
                                                    EmissiveMaskContent = false

                                                    if j.EmissiveMaskContent.SourceType
                                                        == Enum.ContentSourceType.Uri then
                                                        EmissiveMaskContent = j.EmissiveMaskContent.Uri
                                                            and j.EmissiveMaskContent.Uri ~= ""
                                                    end
                                                end
                                            end
                                        end
                                    end
                                elseif not j.RoughnessMap then
                                    EmissiveMaskContent = j.EmissiveMaskContent

                                    if EmissiveMaskContent then
                                        EmissiveMaskContent = false

                                        if j.EmissiveMaskContent.SourceType
                                            == Enum.ContentSourceType.Uri then
                                            EmissiveMaskContent = j.EmissiveMaskContent.Uri
                                                and j.EmissiveMaskContent.Uri ~= ""
                                        end
                                    end
                                else
                                    EmissiveMaskContent = true

                                    if j.RoughnessMap == "" then
                                        EmissiveMaskContent = j.EmissiveMaskContent

                                        if EmissiveMaskContent then
                                            EmissiveMaskContent = false

                                            if j.EmissiveMaskContent.SourceType
                                                == Enum.ContentSourceType.Uri then
                                                EmissiveMaskContent = j.EmissiveMaskContent.Uri
                                                    and j.EmissiveMaskContent.Uri ~= ""
                                            end
                                        end
                                    end
                                end
                            end
                        elseif j.NormalMap then
                            EmissiveMaskContent = true

                            if j.NormalMap == "" then
                                if not j.RoughnessMap then
                                    EmissiveMaskContent = j.EmissiveMaskContent

                                    if EmissiveMaskContent then
                                        EmissiveMaskContent = false

                                        if j.EmissiveMaskContent.SourceType
                                            == Enum.ContentSourceType.Uri then
                                            EmissiveMaskContent = j.EmissiveMaskContent.Uri
                                                and j.EmissiveMaskContent.Uri ~= ""
                                        end
                                    end
                                else
                                    EmissiveMaskContent = true

                                    if j.RoughnessMap == "" then
                                        EmissiveMaskContent = j.EmissiveMaskContent

                                        if EmissiveMaskContent then
                                            EmissiveMaskContent = false

                                            if j.EmissiveMaskContent.SourceType
                                                == Enum.ContentSourceType.Uri then
                                                EmissiveMaskContent = j.EmissiveMaskContent.Uri
                                                    and j.EmissiveMaskContent.Uri ~= ""
                                            end
                                        end
                                    end
                                end
                            end
                        elseif not j.RoughnessMap then
                            EmissiveMaskContent = j.EmissiveMaskContent

                            if EmissiveMaskContent then
                                EmissiveMaskContent = false

                                if j.EmissiveMaskContent.SourceType == Enum.ContentSourceType.Uri then
                                    EmissiveMaskContent = j.EmissiveMaskContent.Uri
                                        and j.EmissiveMaskContent.Uri ~= ""
                                end
                            end
                        else
                            EmissiveMaskContent = true

                            if j.RoughnessMap == "" then
                                EmissiveMaskContent = j.EmissiveMaskContent

                                if EmissiveMaskContent then
                                    EmissiveMaskContent = false

                                    if j.EmissiveMaskContent.SourceType
                                        == Enum.ContentSourceType.Uri then
                                        EmissiveMaskContent = j.EmissiveMaskContent.Uri
                                            and j.EmissiveMaskContent.Uri ~= ""
                                    end
                                end
                            end
                        end
                    end
                elseif j.MetalnessMap then
                    EmissiveMaskContent = true

                    if j.MetalnessMap == "" then
                        if j.NormalMap then
                            EmissiveMaskContent = true

                            if j.NormalMap == "" then
                                if not j.RoughnessMap then
                                    EmissiveMaskContent = j.EmissiveMaskContent

                                    if EmissiveMaskContent then
                                        EmissiveMaskContent = false

                                        if j.EmissiveMaskContent.SourceType
                                            == Enum.ContentSourceType.Uri then
                                            EmissiveMaskContent = j.EmissiveMaskContent.Uri
                                                and j.EmissiveMaskContent.Uri ~= ""
                                        end
                                    end
                                else
                                    EmissiveMaskContent = true

                                    if j.RoughnessMap == "" then
                                        EmissiveMaskContent = j.EmissiveMaskContent

                                        if EmissiveMaskContent then
                                            EmissiveMaskContent = false

                                            if j.EmissiveMaskContent.SourceType
                                                == Enum.ContentSourceType.Uri then
                                                EmissiveMaskContent = j.EmissiveMaskContent.Uri
                                                    and j.EmissiveMaskContent.Uri ~= ""
                                            end
                                        end
                                    end
                                end
                            end
                        elseif not j.RoughnessMap then
                            EmissiveMaskContent = j.EmissiveMaskContent

                            if EmissiveMaskContent then
                                EmissiveMaskContent = false

                                if j.EmissiveMaskContent.SourceType == Enum.ContentSourceType.Uri then
                                    EmissiveMaskContent = j.EmissiveMaskContent.Uri
                                        and j.EmissiveMaskContent.Uri ~= ""
                                end
                            end
                        else
                            EmissiveMaskContent = true

                            if j.RoughnessMap == "" then
                                EmissiveMaskContent = j.EmissiveMaskContent

                                if EmissiveMaskContent then
                                    EmissiveMaskContent = false

                                    if j.EmissiveMaskContent.SourceType
                                        == Enum.ContentSourceType.Uri then
                                        EmissiveMaskContent = j.EmissiveMaskContent.Uri
                                            and j.EmissiveMaskContent.Uri ~= ""
                                    end
                                end
                            end
                        end
                    end
                elseif j.NormalMap then
                    EmissiveMaskContent = true

                    if j.NormalMap == "" then
                        if not j.RoughnessMap then
                            EmissiveMaskContent = j.EmissiveMaskContent

                            if EmissiveMaskContent then
                                EmissiveMaskContent = false

                                if j.EmissiveMaskContent.SourceType == Enum.ContentSourceType.Uri then
                                    EmissiveMaskContent = j.EmissiveMaskContent.Uri
                                        and j.EmissiveMaskContent.Uri ~= ""
                                end
                            end
                        else
                            EmissiveMaskContent = true

                            if j.RoughnessMap == "" then
                                EmissiveMaskContent = j.EmissiveMaskContent

                                if EmissiveMaskContent then
                                    EmissiveMaskContent = false

                                    if j.EmissiveMaskContent.SourceType
                                        == Enum.ContentSourceType.Uri then
                                        EmissiveMaskContent = j.EmissiveMaskContent.Uri
                                            and j.EmissiveMaskContent.Uri ~= ""
                                    end
                                end
                            end
                        end
                    end
                elseif not j.RoughnessMap then
                    EmissiveMaskContent = j.EmissiveMaskContent

                    if EmissiveMaskContent then
                        EmissiveMaskContent = false

                        if j.EmissiveMaskContent.SourceType == Enum.ContentSourceType.Uri then
                            EmissiveMaskContent = j.EmissiveMaskContent.Uri
                                and j.EmissiveMaskContent.Uri ~= ""
                        end
                    end
                else
                    EmissiveMaskContent = true

                    if j.RoughnessMap == "" then
                        EmissiveMaskContent = j.EmissiveMaskContent

                        if EmissiveMaskContent then
                            EmissiveMaskContent = false

                            if j.EmissiveMaskContent.SourceType == Enum.ContentSourceType.Uri then
                                EmissiveMaskContent = j.EmissiveMaskContent.Uri
                                    and j.EmissiveMaskContent.Uri ~= ""
                            end
                        end
                    end
                end

                if EmissiveMaskContent or not a2 then
                    table.insert(v2, j)
                end
            end
        end
    end

    return v1, v2
end

function v1.findSurfaceAppearancesMissingTexturePacks(a1, a2)
    -- Line: 60
    -- upvalues: findSurfaceAppearances (val)
    -- types: a1: userdata, a2: boolean
    local v1
    _, v1 = findSurfaceAppearances(a1, a2)

    return v1
end

function v1.findSurfaceAppearancesWithTexturePacks(a1)
    -- Line: 68
    -- upvalues: findSurfaceAppearances (val)
    -- types: a1: userdata
    return (findSurfaceAppearances(a1, false))
end

return v1