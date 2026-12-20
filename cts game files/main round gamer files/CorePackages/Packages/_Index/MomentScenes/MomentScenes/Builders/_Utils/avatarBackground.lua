-- Script path: game:GetService("CorePackages").Packages._Index.MomentScenes.MomentScenes.Builders._Utils.avatarBackground
-- Decompile time: 5.51 ms

local loadAsset = require(script.Parent.loadAsset)
local u9 = CFrame.Angles(0, 3.141592653589793, 0)

local function findBackgroundFolder(a1) -- Line: 42; types: a1: userdata
    local AvatarBackground = a1:FindFirstChild("AvatarBackground")

    if AvatarBackground ~= nil then
        return AvatarBackground
    end

    if a1:FindFirstChild("ImageId") ~= nil and a1:FindFirstChild("Color") ~= nil then
        return a1
    end

    for i, j in a1:GetChildren() do
        if j:FindFirstChild("ImageId") ~= nil and j:FindFirstChild("Color") ~= nil then
            return j
        end
    end

    return nil
end

local function readBackgroundData(a1) -- Line: 58; upvalues: findBackgroundFolder (val); types: a1: userdata
    local v1 = findBackgroundFolder(a1)

    if v1 == nil then
        return nil
    end

    local ImageId = v1:FindFirstChild("ImageId")
    local Color = v1:FindFirstChild("Color")

    if ImageId ~= nil and ImageId:IsA("IntValue") then
        if Color ~= nil and Color:IsA("Color3Value") then
            return {imageId = ImageId.Value, backgroundColor = Color.Value}
        end

        return nil
    end

    return nil
end

local function hasMeshes(a1) -- Line: 77; types: a1: userdata
    local v1 = false

    if a1:FindFirstChild("texture_mesh") ~= nil then
        v1 = a1:FindFirstChild("color_mesh") ~= nil
    end

    return v1
end

local function extractCycloramaModel(a1) -- Line: 81; types: a1: userdata
    local v1
    local AvatarCyclorama = a1:FindFirstChild("AvatarCyclorama")

    if AvatarCyclorama ~= nil and AvatarCyclorama:IsA("Model") then
        local v2 = false

        if AvatarCyclorama:FindFirstChild("texture_mesh") ~= nil then
            v2 = AvatarCyclorama:FindFirstChild("color_mesh") ~= nil
        end

        if v2 then
            return AvatarCyclorama
        end
    end

    local Model = a1:FindFirstChildWhichIsA("Model")

    if Model ~= nil then
        v1 = false

        if Model:FindFirstChild("texture_mesh") ~= nil then
            v1 = Model:FindFirstChild("color_mesh") ~= nil
        end

        if v1 then
            return Model
        end
    end

    if a1:IsA("Model") then
        v1 = false

        if a1:FindFirstChild("texture_mesh") ~= nil then
            v1 = a1:FindFirstChild("color_mesh") ~= nil
        end

        if v1 then
            return a1
        end
    end

    return nil
end

local function loadCyclorama() -- Line: 98; upvalues: loadAsset (val), extractCycloramaModel (val)
    local success, err = pcall(loadAsset.loadAsset, 94967210842404)

    if not success then
        warn((("avatarBackground: cyclorama %* failed to load: %*"):format(94967210842404, err)))
        return nil
    end

    if err ~= nil and typeof(err) == "Instance" then
        local v1 = extractCycloramaModel(err)

        if v1 == nil then
            warn((("avatarBackground: cyclorama %* has no Model holding both texture_mesh and color_mesh"):format(94967210842404)))
            err:Destroy()

            return nil
        end

        if v1 ~= err then
            v1.Parent = nil
            err:Destroy()
        end

        v1.Name = "AvatarCyclorama"

        return v1
    end

    warn((("avatarBackground: cyclorama %* loaded a %*, expected an Instance"):format(94967210842404, (typeof(err)))))

    return nil
end

local function loadBackgroundData(a1)
    -- Line: 125
    -- upvalues: loadAsset (val), readBackgroundData (val)
    -- types: a1: number
    local success, err = pcall(loadAsset.loadAsset, a1)

    if not success then
        warn((("avatarBackground: background %* failed to load: %*"):format(a1, err)))
        return nil
    end

    if err ~= nil and typeof(err) == "Instance" then
        local v1 = readBackgroundData(err)

        if v1 == nil then
            warn((("avatarBackground: background %* has no folder with an ImageId IntValue and a Color Color3Value"):format(a1)))
        end

        err:Destroy()

        return v1
    end

    warn((("avatarBackground: background %* loaded a %*, expected an Instance"):format(a1, (typeof(err)))))

    return nil
end

local function applyTexture(a1, a2) -- Line: 143; types: a1: userdata, a2: number
    local u6 = ("rbxassetid://%*"):format(a2)

    if a1:IsA("MeshPart") then
        a1.TextureID = u6
    end

    local success, err = pcall(function() -- Line: 149; upvalues: a1 (val), u6 (val)
        a1.TextureContent = Content.fromUri(u6)
    end)

    if not success then
        warn((("avatarBackground: TextureContent assignment failed for %*: %*"):format(a2, err)))
    end
end

local function applyBackground(a1, a2) -- Line: 158; upvalues: applyTexture (val); types: a1: userdata, a2: table
    local texture_mesh = a1:FindFirstChild("texture_mesh")
    local color_mesh = a1:FindFirstChild("color_mesh")

    if texture_mesh ~= nil and texture_mesh:IsA("BasePart") then
        texture_mesh.Anchored = true
        texture_mesh.Transparency = 0.015

        applyTexture(texture_mesh, a2.imageId)
    end

    if color_mesh ~= nil and color_mesh:IsA("BasePart") then
        color_mesh.Anchored = true
        color_mesh.Transparency = 0
        color_mesh.Color = a2.backgroundColor
    end
end

return {
    CYCLORAMA_ASSET_ID = 94967210842404,
    DEFAULT_ASSET_ID = 121199209890990,
    FRONT_VISIBLE_TRANSPARENCY = 0.015,
    attach = function(a1, a2)
        -- Line: 190
        -- upvalues: loadCyclorama (val), loadBackgroundData (val), applyBackground (val), u9 (val)
        -- types: a1: userdata
        local v1

        if (if a2 == false then
            nil
        else
            if a2 ~= "none" then
                if type(a2) ~= "number" then 121199209890990 else if not (a2 <= 0) then a2 else nil
            else
                nil)
            == nil then
            return nil
        end

        local v2 = loadCyclorama()

        if v2 == nil then
            return nil
        end

        local v3 = loadBackgroundData(v1)

        if v3 == nil then
            v2:Destroy()
            return nil
        end

        applyBackground(v2, v3)
        v2:PivotTo((CFrame.new()) * u9)

        v2.Parent = a1
        v2.WorldPivot = a1:GetPivot()

        return v2
    end,
    pinToParent = function(a1, a2) -- Line: 35; types: a1: userdata, a2: userdata
        a1.WorldPivot = a2:GetPivot()
    end,
    REST = u9,
    applyBackground = applyBackground,
    resolveAssetId = function(a1) -- Line: 177
        if a1 ~= false and a1 ~= "none" then
            if type(a1) ~= "number" then
                return 121199209890990
            end

            if a1 <= 0 then
                return nil
            end

            return a1
        end

        return nil
    end,
}