-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InGameAssetReporting.InGameAssetReporting.Analysis.extractAssetIdsFromInstance
-- Decompile time: 9.86 ms

local InGameAssetReporting = script:FindFirstAncestor("InGameAssetReporting")
require(InGameAssetReporting.Analysis.Types)

function extractAssetIdsFromInstance(a1) -- Line: 5; types: a1: userdata
    local v1 = {
        Package = {},
        Model = {},
        Image = {},
        Mesh = {},
        Text = {},
        Video = {},
    }

    if a1:IsA("PackageLink") and a1.PackageId ~= "" and 0 < a1.VersionNumber then
        table.insert(
            v1.Package,
            {id = a1.PackageId, version = a1.VersionNumber}
        )
        return v1
    end

    if a1:IsA("Model") and 0 < a1.SourceAssetId then
        table.insert(v1.Model, (tostring(a1.SourceAssetId)))
        return v1
    end

    if a1:IsA("MeshPart") and a1.MeshId ~= "" then
        table.insert(v1.Mesh, a1.MeshId)

        if a1.TextureID == "" then
            return v1
        end

        table.insert(v1.Image, a1.TextureID)

        return v1
    end

    if a1.ClassName == "FileMesh" then
        if a1.MeshId ~= "" then
            table.insert(v1.Mesh, a1.MeshId)

            if a1.TextureId == "" then
                return v1
            end

            table.insert(v1.Image, a1.TextureId)

            return v1
        end

        if a1:IsA("ImageLabel") and a1.Image ~= "" then
            table.insert(v1.Image, a1.Image)
            return v1
        end

        if a1:IsA("ImageButton") then
            if a1.Image ~= "" then
                table.insert(v1.Image, a1.Image)
            end

            if a1.HoverImage ~= "" then
                table.insert(v1.Image, a1.HoverImage)
            end

            if a1.PressedImage == "" then
                return v1
            end

            table.insert(v1.Image, a1.PressedImage)

            return v1
        end

        if a1:IsA("Decal") and a1.Texture ~= "" then
            table.insert(v1.Image, a1.Texture)
            return v1
        end

        if a1:IsA("SurfaceAppearance") and a1.ColorMap ~= "" then
            table.insert(v1.Image, a1.ColorMap)
            return v1
        end

        if a1:IsA("TextLabel")
            and a1.Text ~= ""
            and game:GetEngineFeature("ExperienceStateCaptureExperienceChatSupport") then
            table.insert(v1.Text, a1.Text)
            return v1
        end

        if a1:IsA("TextButton")
            and a1.Text ~= ""
            and game:GetEngineFeature("ExperienceStateCaptureExperienceChatSupport") then
            table.insert(v1.Text, a1.Text)
            return v1
        end

        if a1:IsA("TextBox") and game:GetEngineFeature("ExperienceStateCaptureExperienceChatSupport") then
            if a1.Text ~= "" then
                table.insert(v1.Text, a1.Text)
                return v1
            end

            if a1.PlaceholderText == "" then
                return v1
            end

            table.insert(v1.Text, a1.PlaceholderText)

            return v1
        end

        if a1:IsA("VideoFrame") then
            if a1.Video == "" then
                return v1
            end

            table.insert(v1.Video, a1.Video)

            return v1
        end

        return nil
    end

    if a1.ClassName == "SpecialMesh"
        and a1.MeshType == Enum.MeshType.FileMesh
        and a1.MeshId ~= "" then
        table.insert(v1.Mesh, a1.MeshId)

        if a1.TextureId == "" then
            return v1
        end

        table.insert(v1.Image, a1.TextureId)

        return v1
    end

    if a1:IsA("ImageLabel") and a1.Image ~= "" then
        table.insert(v1.Image, a1.Image)
        return v1
    end

    if a1:IsA("ImageButton") then
        if a1.Image ~= "" then
            table.insert(v1.Image, a1.Image)
        end

        if a1.HoverImage ~= "" then
            table.insert(v1.Image, a1.HoverImage)
        end

        if a1.PressedImage == "" then
            return v1
        end

        table.insert(v1.Image, a1.PressedImage)

        return v1
    end

    if a1:IsA("Decal") and a1.Texture ~= "" then
        table.insert(v1.Image, a1.Texture)
        return v1
    end

    if a1:IsA("SurfaceAppearance") and a1.ColorMap ~= "" then
        table.insert(v1.Image, a1.ColorMap)
        return v1
    end

    if a1:IsA("TextLabel")
        and a1.Text ~= ""
        and game:GetEngineFeature("ExperienceStateCaptureExperienceChatSupport") then
        table.insert(v1.Text, a1.Text)
        return v1
    end

    if a1:IsA("TextButton")
        and a1.Text ~= ""
        and game:GetEngineFeature("ExperienceStateCaptureExperienceChatSupport") then
        table.insert(v1.Text, a1.Text)
        return v1
    end

    if a1:IsA("TextBox") and game:GetEngineFeature("ExperienceStateCaptureExperienceChatSupport") then
        if a1.Text ~= "" then
            table.insert(v1.Text, a1.Text)
            return v1
        end

        if a1.PlaceholderText == "" then
            return v1
        end

        table.insert(v1.Text, a1.PlaceholderText)

        return v1
    end

    if not a1:IsA("VideoFrame") then
        return nil
    end

    if a1.Video == "" then
        return v1
    end

    table.insert(v1.Video, a1.Video)

    return v1
end

return extractAssetIdsFromInstance