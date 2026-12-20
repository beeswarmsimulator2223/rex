-- Script path: game:GetService("CoreGui").RobloxGui.Modules.PublishAssetPrompt.MakeupPreviewUtils
-- Decompile time: 14.88 ms

local AssetService = game:GetService("AssetService")
local CorePackages = game:GetService("CorePackages")
local Players = game:GetService("Players")
local Thumbnailing = require(CorePackages.Packages.Thumbnailing)
local FFlagSharedMakeupThumbnailCamera = Thumbnailing.FFlagSharedMakeupThumbnailCamera
local Constants = require(script.Parent.Constants)
local u27 = BrickColor.new(194)

local function makeCameraCFrame(a1, a2) -- Line: 21; types: a1: vector, a2: vector
    return CFrame.lookAt(a1, a1 + a2)
end

local u32 = CFrame.lookAt(Vector3.new(0, 0.09362129867076874, -15.755899429321289), (Vector3.new(0, 0.09362129867076874, -14.755899429321289)))
local u33 = {[Enum.AvatarAssetType.FaceMakeup] = u32}
u33[Enum.AvatarAssetType.LipMakeup] = (CFrame.lookAt(Vector3.new(0, -0.2991415858268738, -6.413480281829834), (Vector3.new(0, -0.2991415858268738, -5.413480281829834))))
u33[Enum.AvatarAssetType.EyeMakeup] = (CFrame.lookAt(Vector3.new(0, 0.10852961242198944, -9.357427597045898), (Vector3.new(0, 0.10852961242198944, -8.357427597045898))))
u33[Enum.AvatarAssetType.EyebrowAccessory] = (CFrame.lookAt(Vector3.new(4.592892646789551, 0.3791741728782654, -7.37427282333374), (Vector3.new(4.046112537384033, 0.3595225214958191, -6.537227153778076))))
u33[Enum.AvatarAssetType.EyelashAccessory] = (CFrame.lookAt(Vector3.new(4.593966007232666, 0.2791934013366699, -7.375917911529541), (Vector3.new(4.047185897827148, 0.25954174995422363, -6.538872241973877))))
local u55 = {}

function u55.getHeadPreviewCameraData(a1) -- Line: 52; types: a1: userdata
    local Head = a1:FindFirstChild("Head")

    if Head and Head:IsA("MeshPart") and not a1:FindFirstChild("HumanoidRootPart") then
        return Head.CFrame, Head.Size
    end

    return nil, nil
end

function u55.setupMakeupThumbnailCamera(a1, a2, a3)
    -- Line: 62
    -- upvalues: FFlagSharedMakeupThumbnailCamera (val), Thumbnailing (val), u32 (val), u33 (val)
    -- types: a1: userdata, a2: userdata
    local Head = a1:FindFirstChild("Head")

    if Head and Head:IsA("MeshPart") then
        if FFlagSharedMakeupThumbnailCamera then
            Thumbnailing.MakeupCameraUtility.SetupCamera(a2, Head.CFrame, if not a3 then nil else a3.Value)
            return true
        end

        local v1 = u32

        if a3 then
            v1 = u33[a3] or v1
        end

        a2.CFrame = Head.CFrame * v1
        a2.Focus = Head.CFrame
        a2.FieldOfView = 5

        return true
    end

    return false
end

function u55.isMakeupAssetType(a1) -- Line: 87; upvalues: Constants (val)
    return Constants.MakeupAssetTypes[a1] == true
end

local u59 = {}
u59[Enum.AvatarAssetType.FaceMakeup] = Enum.MakeupType.Face
u59[Enum.AvatarAssetType.LipMakeup] = Enum.MakeupType.Lip
u59[Enum.AvatarAssetType.EyeMakeup] = Enum.MakeupType.Eye
local u66 = {}
u66[Enum.AvatarAssetType.EyebrowAccessory] = Enum.AccessoryType.Eyebrow
u66[Enum.AvatarAssetType.EyelashAccessory] = Enum.AccessoryType.Eyelash
local u71 = {
    [Enum.AccessoryType.Hat] = true,
    [Enum.AccessoryType.Hair] = true,
    [Enum.AccessoryType.Face] = true,
    [Enum.AccessoryType.Eyebrow] = true,
    [Enum.AccessoryType.Eyelash] = true,
}

local function removeMatchingChildren(a1, a2) -- Line: 112; types: a1: userdata, a2: function
    for i, v in ipairs(a1:GetChildren()) do
        if a2(v) then
            v:Destroy()
        end
    end
end

local function addAssetToDescription(a1, a2, a3)
    -- Line: 121
    -- upvalues: u59 (val), u66 (val), removeMatchingChildren (val)
    -- types: a1: userdata, a2: userdata
    local v1 = a3 and u59[a3]
    local u9 = a3

    if u9 then
        u9 = u66[a3]
    end

    if v1 then
        removeMatchingChildren(
            a1,
            function(a1) -- Line: 126
                return a1:IsA("MakeupDescription")
            end
        )

        local MakeupDescription = Instance.new("MakeupDescription")
        MakeupDescription.MakeupType = v1
        MakeupDescription.Instance = a2
        MakeupDescription.Parent = a1

        return
    end

    if u9 then
        removeMatchingChildren(
            a1,
            function(a1) -- Line: 134; upvalues: u9 (val)
                return a1:IsA("AccessoryDescription") and a1.AccessoryType == u9
            end
        )

        local AccessoryDescription = Instance.new("AccessoryDescription")
        AccessoryDescription.AccessoryType = u9
        AccessoryDescription.Instance = a2
        AccessoryDescription.IsLayered = true
        AccessoryDescription.Parent = a1
    end
end

function u55.stripToHead(a1) -- Line: 151; upvalues: u71 (val); types: a1: userdata
    local Head = a1:FindFirstChild("Head")

    if not Head then
        return
    end

    for i, v in ipairs(a1:GetChildren()) do
        if not v:IsA("BasePart") then
            if v:IsA("Accessory") and not u71[v.AccessoryType] then
                v:Destroy()
            end
        elseif v ~= Head then
            v:Destroy()
        end
    end
end

function u55.anchorRigidPreviewParts(a1) -- Line: 172; types: a1: userdata
    local v1

    for i, v in ipairs(a1:GetDescendants()) do
        if v:IsA("BasePart") then
            v1 = v:FindFirstAncestorWhichIsA("Accessory")

            if not v1 or not (v1:FindFirstChildWhichIsA("WrapLayer", true) ~= nil) then
                v.Anchored = true
            end
        end
    end
end

function u55.getFolderAccessories(a1, a2) -- Line: 190; types: a1: userdata, a2: table?
    local assetType
    local v1 = {}
    local v2 = a2

    for i, v in ipairs(a1:GetChildren()) do
        if v:IsA("Accessory") then
            assetType = if not v2 then nil else if not v2[i] then nil else v2[i].assetType
            table.insert(
                v1,
                {asset = v, assetType = assetType}
            )
        end
    end

    return v1
end

local function createHeadWithAsset(a1, a2, a3, a4)
    -- Line: 204
    -- upvalues: addAssetToDescription (val), Players (val), u55 (val)
    -- types: a1: userdata, a2: userdata?, a4: table?
    if a2 then
        addAssetToDescription(a1, a2, a3)
    end

    if a4 then
        for i, v in ipairs(a4) do
            addAssetToDescription(a1, v.asset, v.assetType)
        end
    end

    local u29 = nil

    if pcall(function() -- Line: 221; upvalues: u29 (ref), Players (upval), a1 (val)
            u29 = Players:CreateHumanoidModelFromDescriptionAsync(a1, Enum.HumanoidRigType.R15)
        end)
        and u29 then
        u29.Parent = workspace
        u29:GetBoundingBox()

        u29.Parent = nil
        u55.stripToHead(u29)
        u55.anchorRigidPreviewParts(u29)

        return u29
    end

    return nil
end

function u55.createMakeupHeadPreview(a1, a2, a3)
    -- Line: 251
    -- upvalues: Players (val), createHeadWithAsset (val)
    -- types: a1: userdata?, a3: table?
    local v1 = nil
    local LocalPlayer = Players.LocalPlayer

    if LocalPlayer then
        local success, err = pcall(function() -- Line: 259; upvalues: Players (upval), LocalPlayer (val)
            return Players:GetHumanoidDescriptionFromUserIdAsync(LocalPlayer.UserId)
        end)

        if success and err then
            v1 = err
        end
    end

    if not v1 then
        v1 = Instance.new("HumanoidDescription")
    end

    return (createHeadWithAsset(v1, a1, a2, a3))
end

function u55.createMakeupThumbnailPreview(a1, a2)
    -- Line: 277
    -- upvalues: addAssetToDescription (val), Players (val), u55 (val), u27 (val)
    -- types: a1: userdata
    local v1
    local HumanoidDescription = Instance.new("HumanoidDescription")
    HumanoidDescription.Head = 103273511207307

    if a1 then
        addAssetToDescription(HumanoidDescription, a1, a2)
    end

    local u11 = nil

    if not pcall(function() -- Line: 221; upvalues: u11 (ref), Players (upval), HumanoidDescription (val)
        u11 = Players:CreateHumanoidModelFromDescriptionAsync(HumanoidDescription, Enum.HumanoidRigType.R15)
    end) then
        v1 = nil
    elseif u11 then
        u11.Parent = workspace
        u11:GetBoundingBox()

        u11.Parent = nil
        u55.stripToHead(u11)
        u55.anchorRigidPreviewParts(u11)

        v1 = u11
    else
        v1 = nil
    end

    if not v1 then
        return nil
    end

    local BodyColors = v1:FindFirstChildOfClass("BodyColors")

    if BodyColors then
        BodyColors.HeadColor = u27
    end

    local Head = v1:FindFirstChild("Head")

    if Head then
        Head.Color = u27.Color
    end

    return v1
end

function u55.compositeMakeupFolder(a1, a2)
    -- Line: 305
    -- upvalues: AssetService (val)
    -- types: a1: userdata, a2: table?
    local Object, Overwrite, err, success, v1, v2, v3, v4
    local v5 = {}

    for i, v in ipairs(a1:GetChildren()) do
        if v:IsA("Decal") then
            table.insert(v5, v)
        end
    end

    if #v5 == 0 then
        return nil
    end

    local TextureContent = v5[1].TextureContent and v5[1].TextureContent.Object

    if not TextureContent then
        return nil
    end

    if a2 then
        table.sort(
            v5,
            function(a1, a2_2) -- Line: 323; upvalues: a2 (val)
                return (a2[a1.Name] or 0) < (a2[a2_2.Name] or 0)
            end
        )
    end

    local Size = TextureContent.Size
    local v6 = Vector2.new(Size.X, Size.Y)
    local Decal = Instance.new("Decal")

    for i2, i3 in ipairs({"TextureContent", "RoughnessMapContent", "MetalnessMapContent", "NormalMapContent"}) do
        v1 = false

        for i4, j in ipairs(v5) do
            v4 = j[i3]

            if v4 then
                if not v4.Object and not v4.Uri then
                    continue
                end

                v1 = true
                break
            end
        end

        if v1 then
            v2 = AssetService:CreateEditableImage({Size = v6})
            v3 = false

            for i5, k in ipairs(v5) do
                local u140 = k[i3]

                if u140 then
                    Object = u140.Object

                    if not Object and u140.Uri and u140.Uri ~= "" then
                        success, err = pcall(function() -- Line: 362; upvalues: AssetService (upval), u140 (val)
                            return AssetService:CreateEditableImageAsync(u140)
                        end)

                        if success then
                            Object = err
                        end
                    end

                    if Object then
                        Overwrite = if v3 then
                            Enum.ImageCombineType.AlphaBlend
                        else
                            Enum.ImageCombineType.Overwrite
                        v2:DrawImage(Vector2.new(0, 0), Object, Overwrite)

                        v3 = true
                    end
                end
            end

            Decal[i3] = (Content.fromObject(v2))
        end
    end

    local WrapTextureTransfer = v5[1]:FindFirstChildWhichIsA("WrapTextureTransfer")

    if WrapTextureTransfer then
        WrapTextureTransfer:Clone().Parent = Decal
    end

    return Decal
end

return u55