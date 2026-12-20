-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarWorkshop.AvatarWorkshop.Utils.HumanoidDescriptionAssets
-- Decompile time: 25.71 ms

local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local Parent = AvatarWorkshop.Parent

require(Parent.DataHydration.AvatarInventory)

local AvatarAssetTypeMappings = require(AvatarWorkshop.Constants.AvatarAssetTypeMappings)
local assetTypeToAccessoryType = AvatarAssetTypeMappings.assetTypeToAccessoryType
local layeredClothingOrder = AvatarAssetTypeMappings.layeredClothingOrder
local assetTypeToMakeupType = AvatarAssetTypeMappings.assetTypeToMakeupType
local layeredMakeupOrder = AvatarAssetTypeMappings.layeredMakeupOrder
local spawnEffectAssetType = AvatarAssetTypeMappings.spawnEffectAssetType
local u19 = {
    Enum.AvatarAssetType.Shirt,
    Enum.AvatarAssetType.Pants,
    Enum.AvatarAssetType.TShirt,
    Enum.AvatarAssetType.Face,
    Enum.AvatarAssetType.Head,
    Enum.AvatarAssetType.Torso,
    Enum.AvatarAssetType.LeftArm,
    Enum.AvatarAssetType.RightArm,
    Enum.AvatarAssetType.LeftLeg,
    Enum.AvatarAssetType.RightLeg,
    Enum.AvatarAssetType.IdleAnimation,
    Enum.AvatarAssetType.WalkAnimation,
    Enum.AvatarAssetType.RunAnimation,
    Enum.AvatarAssetType.JumpAnimation,
    Enum.AvatarAssetType.FallAnimation,
    Enum.AvatarAssetType.ClimbAnimation,
    Enum.AvatarAssetType.SwimAnimation,
    Enum.AvatarAssetType.MoodAnimation,
}

local function getPropertyAsset(a1, a2) -- Line: 63; types: a1: userdata
    if a2 == Enum.AvatarAssetType.Shirt then
        return a1.Shirt
    end

    if a2 == Enum.AvatarAssetType.Pants then
        return a1.Pants
    end

    if a2 == Enum.AvatarAssetType.TShirt then
        return a1.GraphicTShirt
    end

    if a2 == Enum.AvatarAssetType.Face then
        return a1.Face
    end

    if a2 ~= Enum.AvatarAssetType.Head and a2 ~= Enum.AvatarAssetType.DynamicHead then
        if a2 == Enum.AvatarAssetType.Torso then
            return a1.Torso
        end

        if a2 == Enum.AvatarAssetType.LeftArm then
            return a1.LeftArm
        end

        if a2 == Enum.AvatarAssetType.RightArm then
            return a1.RightArm
        end

        if a2 == Enum.AvatarAssetType.LeftLeg then
            return a1.LeftLeg
        end

        if a2 == Enum.AvatarAssetType.RightLeg then
            return a1.RightLeg
        end

        if a2 == Enum.AvatarAssetType.IdleAnimation then
            return a1.IdleAnimation
        end

        if a2 == Enum.AvatarAssetType.WalkAnimation then
            return a1.WalkAnimation
        end

        if a2 == Enum.AvatarAssetType.RunAnimation then
            return a1.RunAnimation
        end

        if a2 == Enum.AvatarAssetType.JumpAnimation then
            return a1.JumpAnimation
        end

        if a2 == Enum.AvatarAssetType.FallAnimation then
            return a1.FallAnimation
        end

        if a2 == Enum.AvatarAssetType.ClimbAnimation then
            return a1.ClimbAnimation
        end

        if a2 == Enum.AvatarAssetType.SwimAnimation then
            return a1.SwimAnimation
        end

        if a2 == Enum.AvatarAssetType.MoodAnimation then
            return a1.MoodAnimation
        end

        return nil
    end

    return a1.Head
end

local function setPropertyAsset(a1, a2, a3) -- Line: 105; types: a1: userdata, a3: number
    if a2 == Enum.AvatarAssetType.Shirt then
        a1.Shirt = a3
        return true
    end

    if a2 == Enum.AvatarAssetType.Pants then
        a1.Pants = a3
        return true
    end

    if a2 == Enum.AvatarAssetType.TShirt then
        a1.GraphicTShirt = a3
        return true
    end

    if a2 == Enum.AvatarAssetType.Face then
        a1.Face = a3
        return true
    end

    if a2 ~= Enum.AvatarAssetType.Head and a2 ~= Enum.AvatarAssetType.DynamicHead then
        if a2 == Enum.AvatarAssetType.Torso then
            a1.Torso = a3
            return true
        end

        if a2 == Enum.AvatarAssetType.LeftArm then
            a1.LeftArm = a3
            return true
        end

        if a2 == Enum.AvatarAssetType.RightArm then
            a1.RightArm = a3
            return true
        end

        if a2 == Enum.AvatarAssetType.LeftLeg then
            a1.LeftLeg = a3
            return true
        end

        if a2 == Enum.AvatarAssetType.RightLeg then
            a1.RightLeg = a3
            return true
        end

        if a2 == Enum.AvatarAssetType.IdleAnimation then
            a1.IdleAnimation = a3
            return true
        end

        if a2 == Enum.AvatarAssetType.WalkAnimation then
            a1.WalkAnimation = a3
            return true
        end

        if a2 == Enum.AvatarAssetType.RunAnimation then
            a1.RunAnimation = a3
            return true
        end

        if a2 == Enum.AvatarAssetType.JumpAnimation then
            a1.JumpAnimation = a3
            return true
        end

        if a2 == Enum.AvatarAssetType.FallAnimation then
            a1.FallAnimation = a3
            return true
        end

        if a2 == Enum.AvatarAssetType.ClimbAnimation then
            a1.ClimbAnimation = a3
            return true
        end

        if a2 == Enum.AvatarAssetType.SwimAnimation then
            a1.SwimAnimation = a3
            return true
        end

        if a2 ~= Enum.AvatarAssetType.MoodAnimation then
            return false
        end

        a1.MoodAnimation = a3

        return true
    end

    a1.Head = a3

    return true
end

local function addChildAsset(a1, a2, a3, a4)
    -- Line: 171
    -- upvalues: assetTypeToMakeupType (val), layeredMakeupOrder (val), spawnEffectAssetType (val)
    -- types: a1: userdata, a3: number, a4: number?
    local v1 = assetTypeToMakeupType[a2]

    if v1 then
        local MakeupDescription = Instance.new("MakeupDescription")
        MakeupDescription.MakeupType = v1
        MakeupDescription.AssetId = a3
        MakeupDescription.Order = a4 or layeredMakeupOrder[a2]
        MakeupDescription.Parent = a1

        return true
    end

    if spawnEffectAssetType ~= nil and a2 == spawnEffectAssetType then
        local AvatarEffectDescription = Instance.new("AvatarEffectDescription")
        AvatarEffectDescription.AssetId = a3
        AvatarEffectDescription.EffectType = Enum.AvatarEffectType.Spawn
        AvatarEffectDescription.Parent = a1

        return true
    end

    return false
end

local function isChildAssetType(a1) -- Line: 196; upvalues: assetTypeToMakeupType (val), spawnEffectAssetType (val)
    local v1 = true

    if assetTypeToMakeupType[a1] == nil then
        v1 = false

        if spawnEffectAssetType ~= nil then
            v1 = a1 == spawnEffectAssetType
        end
    end

    return v1
end

local function getChildAssetIdOfType(a1, a2)
    -- Line: 203
    -- upvalues: assetTypeToMakeupType (val), spawnEffectAssetType (val)
    -- types: a1: userdata
    if a1:IsA("MakeupDescription") then
        if a1.MakeupType == assetTypeToMakeupType[a2] then
            return a1.AssetId
        end

        return nil
    end

    if not a1:IsA("AvatarEffectDescription") then
        return nil
    end

    local v1 = false

    if a2 == spawnEffectAssetType then
        v1 = a1.EffectType == Enum.AvatarEffectType.Spawn
    end

    if v1 then
        return a1.AssetId
    end

    return nil
end

local function setEquippedEmotes(a1, a2) -- Line: 215; types: a1: userdata, a2: table
    local v1
    local v2 = {}
    local v3 = {}

    for i, j in a2 do
        v1 = tostring(j.assetId)
        v2[v1] = {j.assetId}

        table.insert(
            v3,
            {Name = v1, Slot = j.position}
        )
    end

    a1:SetEmotes(v2)
    a1:SetEquippedEmotes(v3)
end

local function getEquippedEmotes(a1) -- Line: 228; types: a1: userdata
    local v1
    local Emotes = a1:GetEmotes()
    local v2 = {}

    for i, j in a1:GetEquippedEmotes() do
        v1 = Emotes[j.Name]

        if v1 and v1[1] then
            v2[j.Slot] = v1[1]
        end
    end

    return v2
end

local function setEquippedEmotesBySlot(a1, a2)
    -- Line: 241
    -- upvalues: setEquippedEmotes (val)
    -- types: a1: userdata, a2: table
    local v1 = {}

    for i in a2 do
        table.insert(v1, i)
    end

    table.sort(v1)

    local v2 = {}

    for j, k in v1 do
        table.insert(
            v2,
            {assetId = a2[k], position = k}
        )
    end

    setEquippedEmotes(a1, v2)
end

local function keepOneMakeupPerOtherType(a1, a2)
    -- Line: 360
    -- upvalues: layeredMakeupOrder (val), assetTypeToMakeupType (val)
    -- types: a1: userdata
    local v1, v2
    local v3 = nil
    local v4 = nil
    local v5, v6 = a2, a1

    for i, j in layeredMakeupOrder, v3, v4 do
        if i ~= v5 then
            v1 = assetTypeToMakeupType[i]
            v2 = nil

            for k, n in v6:GetChildren() do
                if n:IsA("MakeupDescription") and n.MakeupType == v1 then
                    if v2 == nil then
                        v2 = n
                    elseif v2.Order < n.Order then
                        v2:Destroy()

                        v2 = n
                    elseif n.Order ~= v2.Order or not (n.AssetId < v2.AssetId) then
                        n:Destroy()
                    else
                        v2:Destroy()

                        v2 = n
                    end
                end
            end

            if v2 then
                v2.Order = j
            end
        end
    end
end

return {
    addChildAsset = addChildAsset,
    clearAssetTypes = function(a1, a2)
        -- Line: 449
        -- upvalues: assetTypeToAccessoryType (val), assetTypeToMakeupType (val), spawnEffectAssetType (val)
        -- upvalues: getChildAssetIdOfType (val), setPropertyAsset (val)
        -- types: a1: userdata, a2: table
        local v1, v2
        local v3 = {}
        local v4 = nil
        local v5 = nil
        local v6 = a1

        for i, j in a2, v4, v5 do
            v1 = assetTypeToAccessoryType[j]

            if not v1 then
                v2 = true

                if assetTypeToMakeupType[j] == nil then
                    v2 = false

                    if spawnEffectAssetType ~= nil then
                        v2 = j == spawnEffectAssetType
                    end
                end

                if not v2 then
                    setPropertyAsset(v6, j, 0)
                else
                    for k, n in v6:GetChildren() do
                        if getChildAssetIdOfType(n, j) then
                            n:Destroy()
                        end
                    end
                end
            else
                v3[v1] = true
            end
        end

        local v7 = {}
        local Accessories, Accessories_2, Accessories_3 = v6:GetAccessories(true)

        for m, i5 in Accessories, Accessories_2, Accessories_3 do
            if not v3[i5.AccessoryType] then
                table.insert(v7, i5)
            end
        end

        v6:SetAccessories(v7, true)
    end,
    clearEmoteSlot = function(a1, a2)
        -- Line: 266
        -- upvalues: getEquippedEmotes (val), setEquippedEmotesBySlot (val)
        -- types: a1: userdata, a2: number
        local v1 = getEquippedEmotes(a1)

        if v1[a2] == nil then
            return false
        end

        v1[a2] = nil
        setEquippedEmotesBySlot(a1, v1)

        return true
    end,
    createAccessoryInfo = function(a1, a2, a3)
        -- Line: 155
        -- upvalues: assetTypeToAccessoryType (val), layeredClothingOrder (val)
        -- types: a1: number, a3: number?
        local v1 = assetTypeToAccessoryType[a2]

        if v1 == nil then
            return nil
        end

        local v2 = a3 or layeredClothingOrder[a2]

        return {AssetId = a1, AccessoryType = v1, IsLayered = v2 ~= nil, Order = v2}
    end,
    equipAsset = function(a1, a2, a3)
        -- Line: 389
        -- upvalues: assetTypeToMakeupType (val), spawnEffectAssetType (val), getChildAssetIdOfType (val)
        -- upvalues: keepOneMakeupPerOtherType (val), addChildAsset (val), assetTypeToAccessoryType (val)
        -- upvalues: layeredClothingOrder (val), getPropertyAsset (val), setPropertyAsset (val)
        -- types: a1: userdata, a2: number
        local v1
        local v2 = true

        if assetTypeToMakeupType[a3] == nil then
            v2 = false

            if spawnEffectAssetType ~= nil then
                v2 = a3 == spawnEffectAssetType
            end
        end

        if v2 then
            local v3
            v2 = {}

            for m, i5 in a1:GetChildren() do
                v3 = getChildAssetIdOfType(i5, a3)

                if v3 == a2 then
                    return false
                end

                if v3 then
                    table.insert(v2, i5)
                end
            end

            for i6, i7 in v2 do
                i7:Destroy()
            end

            if assetTypeToMakeupType[a3] then
                keepOneMakeupPerOtherType(a1, a3)
            end

            return (addChildAsset(a1, a3, a2))
        end

        local v4 = assetTypeToAccessoryType[a3]

        if v4 ~= nil then
            v1 = layeredClothingOrder[a3]
            v2 = {AssetId = a2, AccessoryType = v4}
            v2.IsLayered = v1 ~= nil
            v2.Order = v1
        else
            v2 = nil
        end

        if v2 == nil then
            if getPropertyAsset(a1, a3) == a2 then
                return false
            end

            return (setPropertyAsset(a1, a3, a2))
        end

        local Accessories = a1:GetAccessories(true)
        v1 = v2.AccessoryType == Enum.AccessoryType.Hat
        local v5 = 0

        for i, j in Accessories do
            if j.AssetId == a2 then
                return false
            end

            if j.AccessoryType == Enum.AccessoryType.Hat then
                v5 = v5 + 1
            end
        end

        local v6 = {}
        local v7 = if not v1 then 0 else math.max(v5 - 3 + 1, 0)
        local v8 = nil
        local v9 = nil

        for k, n in Accessories, v8, v9 do
            if n.AccessoryType ~= v2.AccessoryType then
                table.insert(v6, n)
            elseif v1 then
                if not (v7 > 0) then
                    table.insert(v6, n)
                else
                    v7 = v7 - 1
                end
            end
        end

        table.insert(v6, v2)
        a1:SetAccessories(v6, true)

        return true
    end,
    getAccessories = function(a1) -- Line: 276; types: a1: userdata
        return a1:GetAccessories(true)
    end,
    getEquippedAssetIds = function(a1) -- Line: 300; upvalues: u19 (val), getPropertyAsset (val); types: a1: userdata
        local v1
        local v2 = {}
        local Accessories, Accessories_2, Accessories_3 = a1:GetAccessories(true)

        for i, j in Accessories, Accessories_2, Accessories_3 do
            table.insert(v2, j.AssetId)
        end

        for k, n in u19 do
            v1 = getPropertyAsset(a1, n)

            if v1 and v1 ~= 0 then
                table.insert(v2, v1)
            end
        end

        for m, i5 in a1:GetChildren() do
            if i5:IsA("MakeupDescription") or i5:IsA("AvatarEffectDescription") then
                table.insert(v2, i5.AssetId)
            end
        end

        return v2
    end,
    getEquippedEmotes = getEquippedEmotes,
    getHeadPartDescription = function(a1) -- Line: 290; types: a1: userdata
        for i, j in a1:GetChildren() do
            if j:IsA("BodyPartDescription") and j.BodyPart == Enum.BodyPart.Head then
                return j
            end
        end

        return nil
    end,
    getPropertyAsset = getPropertyAsset,
    getSpawnEffect = function(a1) -- Line: 280; types: a1: userdata
        for i, j in a1:GetChildren() do
            if j:IsA("AvatarEffectDescription") and j.EffectType == Enum.AvatarEffectType.Spawn then
                return j
            end
        end

        return nil
    end,
    setEmoteSlot = function(a1, a2, a3)
        -- Line: 255
        -- upvalues: getEquippedEmotes (val), setEquippedEmotesBySlot (val)
        -- types: a1: userdata, a2: number, a3: number
        local v1 = getEquippedEmotes(a1)

        if v1[a2] == a3 then
            return false
        end

        v1[a2] = a3
        setEquippedEmotesBySlot(a1, v1)

        return true
    end,
    setEquippedEmotes = setEquippedEmotes,
    setPropertyAsset = setPropertyAsset,
    unequipAsset = function(a1, a2, a3)
        -- Line: 476
        -- upvalues: assetTypeToMakeupType (val), spawnEffectAssetType (val), getChildAssetIdOfType (val)
        -- upvalues: assetTypeToAccessoryType (val), getPropertyAsset (val), setPropertyAsset (val)
        -- types: a1: userdata, a2: number
        local v1 = true

        if assetTypeToMakeupType[a3] == nil then
            v1 = false

            if spawnEffectAssetType ~= nil then
                v1 = a3 == spawnEffectAssetType
            end
        end

        if v1 then
            for k, n in a1:GetChildren() do
                if getChildAssetIdOfType(n, a3) == a2 then
                    n:Destroy()
                    return true
                end
            end

            return false
        end

        if assetTypeToAccessoryType[a3] == nil then
            if getPropertyAsset(a1, a3) ~= a2 then
                return false
            end

            return (setPropertyAsset(a1, a3, 0))
        end

        local Accessories = a1:GetAccessories(true)
        local v2 = {}

        for i, j in Accessories do
            if j.AssetId ~= a2 then
                table.insert(v2, j)
            end
        end

        if #v2 == #Accessories then
            return false
        end

        a1:SetAccessories(v2, true)

        return true
    end,
    unequipAssetIds = function(a1, a2)
        -- Line: 324
        -- upvalues: u19 (val), getPropertyAsset (val), setPropertyAsset (val)
        -- types: a1: userdata, a2: table
        local v1
        local v2 = false
        local Accessories = a1:GetAccessories(true)
        local v3 = {}

        for i, j in Accessories do
            if not a2[j.AssetId] then
                table.insert(v3, j)
            end
        end

        if #v3 ~= #Accessories then
            a1:SetAccessories(v3, true)

            v2 = true
        end

        for k, n in u19 do
            v1 = getPropertyAsset(a1, n)

            if v1 and v1 ~= 0 and a2[v1] then
                v2 = setPropertyAsset(a1, n, 0) or v2
            end
        end

        local v4 = a2

        for m, i5 in a1:GetChildren() do
            if i5:IsA("MakeupDescription") then
                if v4[i5.AssetId] then
                    i5:Destroy()

                    v2 = true
                end
            elseif i5:IsA("AvatarEffectDescription") and v4[i5.AssetId] then
                i5:Destroy()

                v2 = true
            end
        end

        return v2
    end,
}