-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.util.fixUpPreValidation
-- Decompile time: 5.18 ms

local Parent = script.Parent.Parent
local getEngineFeatureEngineSplitHumanoidRigDescriptionInUpload = require(Parent.flags.getEngineFeatureEngineSplitHumanoidRigDescriptionInUpload)
local getFFlagUGCValidationStripAccessoryHandleAttributes = require(Parent.flags.getFFlagUGCValidationStripAccessoryHandleAttributes)
local SplitHumanoidRigDescriptionForUpload = require(Parent.util.SplitHumanoidRigDescriptionForUpload)

return function(a1)
    -- Line: 17
    -- upvalues: getEngineFeatureEngineSplitHumanoidRigDescriptionInUpload (val)
    -- upvalues: SplitHumanoidRigDescriptionForUpload (val), getFFlagUGCValidationStripAccessoryHandleAttributes (val)
    -- types: a1: userdata
    local v1
    local v2 = a1:Clone()

    if getEngineFeatureEngineSplitHumanoidRigDescriptionInUpload() then
        SplitHumanoidRigDescriptionForUpload.fixUploadInstance(v2)
    end

    local Descendants = v2:GetDescendants()
    table.insert(Descendants, v2)

    local v3 = nil
    local v4 = nil

    for i, j in Descendants, v3, v4 do
        if j.Parent == nil then
            if j:IsA("BasePart") then
                j.Velocity = Vector3.new(0, 0, 0)
                j.RotVelocity = Vector3.new(0, 0, 0)
            end

            v1 = if not j.Parent then false else j.Parent:IsA("Accessory")

            if j:IsA("MeshPart")
                and not v1
                and j.TextureID == ""
                and not j:FindFirstChildWhichIsA("SurfaceAppearance") then
                Instance.new("SurfaceAppearance").Parent = j
            end

            if getFFlagUGCValidationStripAccessoryHandleAttributes() then
                if j:IsA("MeshPart") then
                    if j.Name == "Handle" and v1 then
                        for k in j:GetAttributes() do
                            j:SetAttribute(k, nil)
                        end
                    end
                elseif j:IsA("Part") and j.Name == "Handle" and v1 then
                    for n in j:GetAttributes() do
                        j:SetAttribute(n, nil)
                    end
                end
            end
        elseif j:IsA("Motor6D") or j.Name == "OriginalSize" or j.Name == "OriginalPosition" then
            j:Destroy()
        elseif not j:IsA("Weld") then
            if not getEngineFeatureEngineSplitHumanoidRigDescriptionInUpload() then
                if j:IsA("BasePart") then
                    j.Velocity = Vector3.new(0, 0, 0)
                    j.RotVelocity = Vector3.new(0, 0, 0)
                end

                v1 = if not j.Parent then false else j.Parent:IsA("Accessory")

                if j:IsA("MeshPart")
                    and not v1
                    and j.TextureID == ""
                    and not j:FindFirstChildWhichIsA("SurfaceAppearance") then
                    Instance.new("SurfaceAppearance").Parent = j
                end

                if getFFlagUGCValidationStripAccessoryHandleAttributes() then
                    if j:IsA("MeshPart") then
                        if j.Name == "Handle" and v1 then
                            for m in j:GetAttributes() do
                                j:SetAttribute(m, nil)
                            end
                        end
                    elseif j:IsA("Part") and j.Name == "Handle" and v1 then
                        for i5 in j:GetAttributes() do
                            j:SetAttribute(i5, nil)
                        end
                    end
                end
            elseif j:IsA("Constraint") then
                j:Destroy()
            elseif not j:isA("NoCollisionConstraint") then
                if j:IsA("BasePart") then
                    j.Velocity = Vector3.new(0, 0, 0)
                    j.RotVelocity = Vector3.new(0, 0, 0)
                end

                v1 = if not j.Parent then false else j.Parent:IsA("Accessory")

                if j:IsA("MeshPart")
                    and not v1
                    and j.TextureID == ""
                    and not j:FindFirstChildWhichIsA("SurfaceAppearance") then
                    Instance.new("SurfaceAppearance").Parent = j
                end

                if getFFlagUGCValidationStripAccessoryHandleAttributes() then
                    if j:IsA("MeshPart") then
                        if j.Name == "Handle" and v1 then
                            for i6 in j:GetAttributes() do
                                j:SetAttribute(i6, nil)
                            end
                        end
                    elseif j:IsA("Part") and j.Name == "Handle" and v1 then
                        for i7 in j:GetAttributes() do
                            j:SetAttribute(i7, nil)
                        end
                    end
                end
            else
                j:Destroy()
            end
        elseif j.Name == "AccessoryWeld" then
            j:Destroy()
        elseif not getEngineFeatureEngineSplitHumanoidRigDescriptionInUpload() then
            if j:IsA("BasePart") then
                j.Velocity = Vector3.new(0, 0, 0)
                j.RotVelocity = Vector3.new(0, 0, 0)
            end

            v1 = if not j.Parent then false else j.Parent:IsA("Accessory")

            if j:IsA("MeshPart")
                and not v1
                and j.TextureID == ""
                and not j:FindFirstChildWhichIsA("SurfaceAppearance") then
                Instance.new("SurfaceAppearance").Parent = j
            end

            if getFFlagUGCValidationStripAccessoryHandleAttributes() then
                if j:IsA("MeshPart") then
                    if j.Name == "Handle" and v1 then
                        for i8 in j:GetAttributes() do
                            j:SetAttribute(i8, nil)
                        end
                    end
                elseif j:IsA("Part") and j.Name == "Handle" and v1 then
                    for i9 in j:GetAttributes() do
                        j:SetAttribute(i9, nil)
                    end
                end
            end
        elseif j:IsA("Constraint") then
            j:Destroy()
        elseif not j:isA("NoCollisionConstraint") then
            if j:IsA("BasePart") then
                j.Velocity = Vector3.new(0, 0, 0)
                j.RotVelocity = Vector3.new(0, 0, 0)
            end

            v1 = if not j.Parent then false else j.Parent:IsA("Accessory")

            if j:IsA("MeshPart")
                and not v1
                and j.TextureID == ""
                and not j:FindFirstChildWhichIsA("SurfaceAppearance") then
                Instance.new("SurfaceAppearance").Parent = j
            end

            if getFFlagUGCValidationStripAccessoryHandleAttributes() then
                if j:IsA("MeshPart") then
                    if j.Name == "Handle" and v1 then
                        for i10 in j:GetAttributes() do
                            j:SetAttribute(i10, nil)
                        end
                    end
                elseif j:IsA("Part") and j.Name == "Handle" and v1 then
                    for i11 in j:GetAttributes() do
                        j:SetAttribute(i11, nil)
                    end
                end
            end
        else
            j:Destroy()
        end
    end

    return v2
end