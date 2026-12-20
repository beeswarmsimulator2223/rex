-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.validationFolders.SurfaceAppearanceOpacityValid.SurfaceAppearanceOpacityValid
-- Decompile time: 3.86 ms

local Parent = script.Parent.Parent.Parent
require(Parent.util.Types)

local ValidationEnums = require(Parent.validationSystem.ValidationEnums)
local ErrorSourceStrings = require(Parent.validationSystem.ErrorSourceStrings)
local FetchAllDesiredData = require(Parent.validationSystem.dataFetchModules.FetchAllDesiredData)
local u21 = {ColorMap = true, NormalMap = true}
local v1 = {
    categories = {ValidationEnums.UploadCategory.RIGID_ACCESSORY},
    requiredData = {},
    conditionalData = {ValidationEnums.SharedDataMember.meshTextures},
    expectedFailures = {},
}

local function getIsOpaque(a1) -- Line: 26; types: a1: userdata
    local v1
    local v2 = a1:ReadPixelsBuffer(Vector2.new(0, 0), a1.Size)
    local v3 = buffer.len(v2) - 1

    for i = 0, v3, 4 do
        v1 = i + 3

        if (buffer.readu8(v2, v1)) < 255 then
            return false
        end
    end

    return true
end

function v1.run(a1, a2)
    -- Line: 37
    -- upvalues: FetchAllDesiredData (val), ErrorSourceStrings (val), u21 (val), getIsOpaque (val)
    local rootInstance = a2.rootInstance
    local meshTextures = a2.meshTextures

    if meshTextures and meshTextures ~= FetchAllDesiredData.DATA_FETCH_FAILURE then
        local SurfaceAppearance, v1, v2
        local Descendants = rootInstance:GetDescendants()

        table.insert(Descendants, rootInstance)

        local v3 = nil
        local v4 = nil
        local v5 = a1

        for i, j in Descendants, v3, v4 do
            if j:IsA("MeshPart") then
                SurfaceAppearance = j:FindFirstChildWhichIsA("SurfaceAppearance")

                if SurfaceAppearance then
                    if SurfaceAppearance.AlphaMode ~= Enum.AlphaMode.Overlay then
                        v5:fail(
                            ErrorSourceStrings.Keys.SAOpacity_InvalidAlphaMode,
                            {FullName = j:GetFullName()},
                            SurfaceAppearance
                        )
                    end

                    v1 = meshTextures[j.Name]

                    if v1 and v1.isPBR then
                        for k, n in u21 do
                            v2 = v1[k]

                            if v2 then
                                if not v2.editable then
                                    v5:fail(
                                        ErrorSourceStrings.Keys.SAOpacity_FailedToLoadTexture,
                                        {
                                            FullName = SurfaceAppearance:GetFullName(),
                                            FieldName = k,
                                        },
                                        SurfaceAppearance
                                    )
                                elseif not getIsOpaque(v2.editable) then
                                    v5:fail(
                                        ErrorSourceStrings.Keys.SAOpacity_TextureNotOpaque,
                                        {
                                            FullName = (SurfaceAppearance:GetFullName()) .. "." .. k,
                                        },
                                        SurfaceAppearance
                                    )
                                end
                            end
                        end
                    end
                end
            end
        end

        return
    end

    a1:fetchError("Failed to load texture data for surface appearance opacity check")
end

return v1