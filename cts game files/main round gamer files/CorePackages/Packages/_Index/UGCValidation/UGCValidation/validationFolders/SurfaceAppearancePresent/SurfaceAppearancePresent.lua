-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.validationFolders.SurfaceAppearancePresent.SurfaceAppearancePresent
-- Decompile time: 3.33 ms

local Parent = script.Parent.Parent.Parent
require(Parent.util.Types)

local ValidationEnums = require(Parent.validationSystem.ValidationEnums)
local ErrorSourceStrings = require(Parent.validationSystem.ErrorSourceStrings)
local u16 = {InExpServer = true, InExpClient = true}

return {
    categories = {
        ValidationEnums.UploadCategory.TORSO_AND_LIMBS,
        ValidationEnums.UploadCategory.DYNAMIC_HEAD,
        ValidationEnums.UploadCategory.RIGID_ACCESSORY,
    },
    requiredData = {},
    expectedFailures = {},
    run = function(a1, a2) -- Line: 32; upvalues: u16 (val), ErrorSourceStrings (val)
        local SurfaceAppearance, TextureContent, v1, v2
        local rootInstance = a2.rootInstance
        local v3 = u16[a2.consumerConfig.source] == true
        local Descendants = rootInstance:GetDescendants()

        table.insert(Descendants, rootInstance)

        local v4 = nil
        local v5 = nil
        local v6 = a1

        for i, j in Descendants, v4, v5 do
            if j:IsA("MeshPart") then
                v1 = j.TextureID ~= ""

                if v3 and not v1 then
                    TextureContent = j.TextureContent

                    if TextureContent.Uri == nil then
                        v2 = TextureContent.Object ~= nil
                    else
                        v2 = true

                        if TextureContent.Uri == "" then
                            v2 = TextureContent.Object ~= nil
                        end
                    end

                    v1 = v2
                end

                SurfaceAppearance = j:FindFirstChildWhichIsA("SurfaceAppearance")

                if not v1 then
                    if not SurfaceAppearance then
                        v6:fail(
                            ErrorSourceStrings.Keys.SurfaceAppearance_MissingSA,
                            {MeshPartFullName = j:GetFullName()},
                            j
                        )
                    end
                elseif SurfaceAppearance then
                    v6:fail(
                        ErrorSourceStrings.Keys.SurfaceAppearance_TextureAndSABothDefined,
                        {MeshPartFullName = j:GetFullName()},
                        j
                    )
                end
            end
        end
    end,
}