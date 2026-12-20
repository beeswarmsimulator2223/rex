-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarWorkshop.AvatarWorkshop.Utils.isWearingOutfit
-- Decompile time: 47.18 ms

local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local AvatarAssetTypeMappings = require(AvatarWorkshop.Constants.AvatarAssetTypeMappings)

require(AvatarWorkshop.Stores.AvatarStateTypes)

local HumanoidDescriptionAssets = require(AvatarWorkshop.Utils.HumanoidDescriptionAssets)
require(AvatarWorkshop.Utils.getOutfitKind)

local assetTypeToAccessoryType = AvatarAssetTypeMappings.assetTypeToAccessoryType
local EngineFeature = game:GetEngineFeature("EnableFacsDisableOverride2")
local u27 = {}
u27[assetTypeToAccessoryType[Enum.AvatarAssetType.EyebrowAccessory]] = true
u27[assetTypeToAccessoryType[Enum.AvatarAssetType.EyelashAccessory]] = true

local function isSameNumber(a1, a2) -- Line: 40; types: a1: number?, a2: number?
    if a1 ~= nil and a2 ~= nil then
        return (math.abs(a1 - a2)) < 0.001
    end

    return a1 == a2
end

local function isSameVector(a1, a2) -- Line: 47; types: a1: vector?, a2: vector?
    if a1 ~= nil and a2 ~= nil then
        local v1
        local X = a1.X
        local X_2 = a2.X

        if if X == nil then
            X == X_2
        else
            if X_2 ~= nil then (math.abs(X - X_2)) < 0.001 else X == X_2 then
            local Y = a1.Y
            local Y_2 = a2.Y

            if if Y == nil then
                Y == Y_2
            else
                if Y_2 ~= nil then (math.abs(Y - Y_2)) < 0.001 else Y == Y_2 then
                local Z = a1.Z
                local Z_2 = a2.Z

                if Z ~= nil and Z_2 ~= nil then
                    return (math.abs(Z - Z_2)) < 0.001
                end

                return Z == Z_2
            end
        end

        return v1
    end

    return a1 == a2
end

local function isSameAdjustment(a1, a2) -- Line: 54
    local v1
    local Position = a1.Position
    local Position_2 = a2.Position

    if Position == nil then
        v1 = Position == Position_2
    elseif Position_2 ~= nil then
        local X = Position.X
        local X_2 = Position_2.X
        v1 = if X == nil then
            X == X_2
        else
            if X_2 ~= nil then (math.abs(X - X_2)) < 0.001 else X == X_2

        if v1 then
            local Y = Position.Y
            local Y_2 = Position_2.Y
            v1 = if Y == nil then
                Y == Y_2
            else
                if Y_2 ~= nil then (math.abs(Y - Y_2)) < 0.001 else Y == Y_2

            if v1 then
                local Z = Position.Z
                local Z_2 = Position_2.Z
                v1 = if Z == nil then
                    Z == Z_2
                else
                    if Z_2 ~= nil then (math.abs(Z - Z_2)) < 0.001 else Z == Z_2
            end
        end
    else
        v1 = Position == Position_2
    end

    if v1 then
        local Rotation = a1.Rotation
        local Rotation_2 = a2.Rotation

        if Rotation == nil then
            v1 = Rotation == Rotation_2
        elseif Rotation_2 ~= nil then
            local X_3 = Rotation.X
            local X_4 = Rotation_2.X
            v1 = if X_3 == nil then
                X_3 == X_4
            else
                if X_4 ~= nil then (math.abs(X_3 - X_4)) < 0.001 else X_3 == X_4

            if v1 then
                local Y_3 = Rotation.Y
                local Y_4 = Rotation_2.Y
                v1 = if Y_3 == nil then
                    Y_3 == Y_4
                else
                    if Y_4 ~= nil then (math.abs(Y_3 - Y_4)) < 0.001 else Y_3 == Y_4

                if v1 then
                    local Z_3 = Rotation.Z
                    local Z_4 = Rotation_2.Z
                    v1 = if Z_3 == nil then
                        Z_3 == Z_4
                    else
                        if Z_4 ~= nil then (math.abs(Z_3 - Z_4)) < 0.001 else Z_3 == Z_4
                end
            end
        else
            v1 = Rotation == Rotation_2
        end

        if v1 then
            local Scale = a1.Scale
            local Scale_2 = a2.Scale

            if Scale ~= nil and Scale_2 ~= nil then
                local X_5 = Scale.X
                local X_6 = Scale_2.X

                if if X_5 == nil then
                    X_5 == X_6
                else
                    if X_6 ~= nil then (math.abs(X_5 - X_6)) < 0.001 else X_5 == X_6 then
                    local Y_5 = Scale.Y
                    local Y_6 = Scale_2.Y

                    if if Y_5 == nil then
                        Y_5 == Y_6
                    else
                        if Y_6 ~= nil then (math.abs(Y_5 - Y_6)) < 0.001 else Y_5 == Y_6 then
                        local Z_5 = Scale.Z
                        local Z_6 = Scale_2.Z

                        if Z_5 ~= nil and Z_6 ~= nil then
                            return (math.abs(Z_5 - Z_6)) < 0.001
                        end

                        return Z_5 == Z_6
                    end
                end

                return v1
            end

            return Scale == Scale_2
        end
    end

    return v1
end

local function getWornAssetIds(a1) -- Line: 61; upvalues: HumanoidDescriptionAssets (val)
    local v1 = {}

    for i, j in HumanoidDescriptionAssets.getEquippedAssetIds(a1.humanoidDescription) do
        v1[j] = true
    end

    if a1.gearId then
        v1[a1.gearId] = true
    end

    return v1
end

local function getAccessoriesById(a1) -- Line: 72; upvalues: HumanoidDescriptionAssets (val); types: a1: userdata
    local v1 = {}

    for i, j in HumanoidDescriptionAssets.getAccessories(a1) do
        v1[j.AssetId] = j
    end

    return v1
end

local function getLayeredClothingOrders(a1) -- Line: 80; types: a1: table
    local v1 = {}

    for i, j in a1 do
        if j.IsLayered and j.Order then
            v1[i] = j.Order
        end
    end

    return v1
end

local function getMakeupOrders(a1) -- Line: 90; types: a1: userdata
    local v1 = {}

    for i, j in a1:GetChildren() do
        if j:IsA("MakeupDescription") then
            v1[j.AssetId] = j.Order
        end
    end

    return v1
end

local function getMakeupIds(a1, a2)
    -- Line: 101
    -- upvalues: getMakeupOrders (val), u27 (val)
    -- types: a1: userdata, a2: table
    local v1 = {}

    for i in getMakeupOrders(a1) do
        table.insert(v1, i)
    end

    for j, k in a2 do
        if u27[k.AccessoryType] then
            table.insert(v1, j)
        end
    end

    return v1
end

local function getHeadShape(a1) -- Line: 114; upvalues: HumanoidDescriptionAssets (val); types: a1: userdata
    local v1 = HumanoidDescriptionAssets.getHeadPartDescription(a1)

    if v1 then
        return v1.HeadShape
    end

    return nil
end

local function keepsOrder(a1, a2) -- Line: 122; types: a1: table, a2: table
    local v1, v2
    local v3 = nil
    local v4 = nil
    local v5, v6 = a2, a1

    for i, j in a1, v3, v4 do
        v2 = v5[i]

        if v2 ~= nil then
            for k, n in v6 do
                v1 = v5[k]

                if v1 ~= nil and j < n and v1 < v2 then
                    return false
                end
            end
        end
    end

    return true
end

return function(a1, a2, a3)
    -- Line: 138
    -- upvalues: HumanoidDescriptionAssets (val), EngineFeature (val), keepsOrder (val), getLayeredClothingOrders (val)
    -- upvalues: getMakeupOrders (val), getMakeupIds (val)
    local BodyTypeScale, BodyTypeScale_2, DepthScale, DepthScale_2, HeadScale, HeadScale_2, HeightScale,
        HeightScale_2, Position, Position_2, ProportionScale, ProportionScale_2, Rotation, Rotation_2, Scale, Scale_2,
        WidthScale, WidthScale_2, X, X_2, X_3, X_4, X_5, X_6, Y, Y_2, Y_3, Y_4, Y_5, Y_6, Z, Z_2, Z_3, Z_4, Z_5, Z_6,
        v1, v2
    local humanoidDescription = a1.humanoidDescription
    local humanoidDescription_2 = a3.humanoidDescription
    local v3 = {}

    for i, j in HumanoidDescriptionAssets.getEquippedAssetIds(a1.humanoidDescription) do
        v3[j] = true
    end

    if a1.gearId then
        v3[a1.gearId] = true
    end

    local v4 = {}

    for k, n in HumanoidDescriptionAssets.getEquippedAssetIds(a3.humanoidDescription) do
        v4[n] = true
    end

    if a3.gearId then
        v4[a3.gearId] = true
    end

    for m in v3 do
        if not v4[m] then
            return false
        end
    end

    if a2 == "DynamicHead" then
        return humanoidDescription.Head ~= 0
    end

    local v5 = {}

    for i5, i6 in HumanoidDescriptionAssets.getAccessories(humanoidDescription) do
        v5[i6.AssetId] = i6
    end

    local v6 = {}

    for i7, i8 in HumanoidDescriptionAssets.getAccessories(humanoidDescription_2) do
        v6[i8.AssetId] = i8
    end

    local v7 = v5
    local v8 = nil
    local v9 = nil
    local v10, v11, v12 = a2, a3, a1

    for i9, i10 in v7, v8, v9 do
        v1 = v6[i9]

        if v1 ~= nil then
            Position = i10.Position
            Position_2 = v1.Position

            if Position == nil then
                v2 = Position == Position_2
            elseif Position_2 ~= nil then
                X = Position.X
                X_2 = Position_2.X
                v2 = if X == nil then
                    X == X_2
                else
                    if X_2 ~= nil then (math.abs(X - X_2)) < 0.001 else X == X_2

                if v2 then
                    Y = Position.Y
                    Y_2 = Position_2.Y
                    v2 = if Y == nil then
                        Y == Y_2
                    else
                        if Y_2 ~= nil then (math.abs(Y - Y_2)) < 0.001 else Y == Y_2

                    if v2 then
                        Z = Position.Z
                        Z_2 = Position_2.Z
                        v2 = if Z == nil then
                            Z == Z_2
                        else
                            if Z_2 ~= nil then (math.abs(Z - Z_2)) < 0.001 else Z == Z_2
                    end
                end
            else
                v2 = Position == Position_2
            end

            if v2 then
                Rotation = i10.Rotation
                Rotation_2 = v1.Rotation

                if Rotation == nil then
                    v2 = Rotation == Rotation_2
                elseif Rotation_2 ~= nil then
                    X_3 = Rotation.X
                    X_4 = Rotation_2.X
                    v2 = if X_3 == nil then
                        X_3 == X_4
                    else
                        if X_4 ~= nil then (math.abs(X_3 - X_4)) < 0.001 else X_3 == X_4

                    if v2 then
                        Y_3 = Rotation.Y
                        Y_4 = Rotation_2.Y
                        v2 = if Y_3 == nil then
                            Y_3 == Y_4
                        else
                            if Y_4 ~= nil then (math.abs(Y_3 - Y_4)) < 0.001 else Y_3 == Y_4

                        if v2 then
                            Z_3 = Rotation.Z
                            Z_4 = Rotation_2.Z
                            v2 = if Z_3 == nil then
                                Z_3 == Z_4
                            else
                                if Z_4 ~= nil then
                                    (math.abs(Z_3 - Z_4)) < 0.001
                                else
                                    Z_3 == Z_4
                        end
                    end
                else
                    v2 = Rotation == Rotation_2
                end

                if v2 then
                    Scale = i10.Scale
                    Scale_2 = v1.Scale

                    if Scale == nil then
                        v2 = Scale == Scale_2
                    elseif Scale_2 ~= nil then
                        X_5 = Scale.X
                        X_6 = Scale_2.X
                        v2 = if X_5 == nil then
                            X_5 == X_6
                        else
                            if X_6 ~= nil then (math.abs(X_5 - X_6)) < 0.001 else X_5 == X_6

                        if v2 then
                            Y_5 = Scale.Y
                            Y_6 = Scale_2.Y
                            v2 = if Y_5 == nil then
                                Y_5 == Y_6
                            else
                                if Y_6 ~= nil then
                                    (math.abs(Y_5 - Y_6)) < 0.001
                                else
                                    Y_5 == Y_6

                            if v2 then
                                Z_5 = Scale.Z
                                Z_6 = Scale_2.Z
                                v2 = if Z_5 == nil then
                                    Z_5 == Z_6
                                else
                                    if Z_6 ~= nil then
                                        (math.abs(Z_5 - Z_6)) < 0.001
                                    else
                                        Z_5 == Z_6
                            end
                        end
                    else
                        v2 = Scale == Scale_2
                    end
                end
            end

            if v2 then
                continue
            end
        end

        return false
    end

    if humanoidDescription.Head == 0 then
        if keepsOrder(getLayeredClothingOrders(v5), (getLayeredClothingOrders(v6)))
            and keepsOrder(getMakeupOrders(humanoidDescription), (getMakeupOrders(humanoidDescription_2))) then
            if v10 ~= "EditableAvatar" and v10 ~= "FullyQualifiedOutfit" then
                if v10 == "Makeup" then
                    for i15, i16 in getMakeupIds(humanoidDescription_2, v6) do
                        if not v3[i16] then
                            return false
                        end
                    end
                end

                return true
            end

            if v11.rigType == v12.rigType then
                HeightScale = humanoidDescription_2.HeightScale
                HeightScale_2 = humanoidDescription.HeightScale
                v7 = if HeightScale == nil then
                    HeightScale == HeightScale_2
                else
                    if HeightScale_2 ~= nil then
                        (math.abs(HeightScale - HeightScale_2)) < 0.001
                    else
                        HeightScale == HeightScale_2

                if v7 then
                    WidthScale = humanoidDescription_2.WidthScale
                    WidthScale_2 = humanoidDescription.WidthScale
                    v7 = if WidthScale == nil then
                        WidthScale == WidthScale_2
                    else
                        if WidthScale_2 ~= nil then
                            (math.abs(WidthScale - WidthScale_2)) < 0.001
                        else
                            WidthScale == WidthScale_2

                    if v7 then
                        HeadScale = humanoidDescription_2.HeadScale
                        HeadScale_2 = humanoidDescription.HeadScale
                        v7 = if HeadScale == nil then
                            HeadScale == HeadScale_2
                        else
                            if HeadScale_2 ~= nil then
                                (math.abs(HeadScale - HeadScale_2)) < 0.001
                            else
                                HeadScale == HeadScale_2

                        if v7 then
                            DepthScale = humanoidDescription_2.DepthScale
                            DepthScale_2 = humanoidDescription.DepthScale
                            v7 = if DepthScale == nil then
                                DepthScale == DepthScale_2
                            else
                                if DepthScale_2 ~= nil then
                                    (math.abs(DepthScale - DepthScale_2)) < 0.001
                                else
                                    DepthScale == DepthScale_2

                            if v7 then
                                ProportionScale = humanoidDescription_2.ProportionScale
                                ProportionScale_2 = humanoidDescription.ProportionScale
                                v7 = if ProportionScale == nil then
                                    ProportionScale == ProportionScale_2
                                else
                                    if ProportionScale_2 ~= nil then
                                        (math.abs(ProportionScale - ProportionScale_2)) < 0.001
                                    else
                                        ProportionScale == ProportionScale_2

                                if v7 then
                                    BodyTypeScale = humanoidDescription_2.BodyTypeScale
                                    BodyTypeScale_2 = humanoidDescription.BodyTypeScale
                                    v7 = if BodyTypeScale == nil then
                                        BodyTypeScale == BodyTypeScale_2
                                    else
                                        if BodyTypeScale_2 ~= nil then
                                            (math.abs(BodyTypeScale - BodyTypeScale_2)) < 0.001
                                        else
                                            BodyTypeScale == BodyTypeScale_2

                                    if v7 then
                                        if v10 ~= "EditableAvatar" then
                                            v7 = if not HumanoidDescriptionAssets.getSpawnEffect(humanoidDescription) then
                                                HumanoidDescriptionAssets.getSpawnEffect(humanoidDescription_2)
                                            else
                                                nil

                                            for i18 in v4 do
                                                if not v3[i18] then
                                                    if v7 and i18 == v7.AssetId then
                                                        continue
                                                    end

                                                    return false
                                                end
                                            end

                                            return true
                                        end

                                        v7 = humanoidDescription_2.HeadColor:ToHex()

                                        if v7 == humanoidDescription.HeadColor:ToHex() then
                                            v7 = humanoidDescription_2.TorsoColor:ToHex()

                                            if v7 == humanoidDescription.TorsoColor:ToHex() then
                                                v7 = humanoidDescription_2.LeftArmColor:ToHex()

                                                if v7 == humanoidDescription.LeftArmColor:ToHex() then
                                                    v7 = humanoidDescription_2.RightArmColor:ToHex()

                                                    if v7 == humanoidDescription.RightArmColor:ToHex() then
                                                        v7 = humanoidDescription_2.LeftLegColor:ToHex()

                                                        if v7 == humanoidDescription.LeftLegColor:ToHex() then
                                                            v7 = humanoidDescription_2.RightLegColor:ToHex()

                                                            if v7 == humanoidDescription.RightLegColor:ToHex() then
                                                                v7 = if not HumanoidDescriptionAssets.getSpawnEffect(humanoidDescription) then
                                                                    HumanoidDescriptionAssets.getSpawnEffect(humanoidDescription_2)
                                                                else
                                                                    nil

                                                                for i17 in v4 do
                                                                    if not v3[i17] then
                                                                        if v7 and i17 == v7.AssetId then
                                                                            continue
                                                                        end

                                                                        return false
                                                                    end
                                                                end

                                                                return true
                                                            end
                                                        end
                                                    end
                                                end
                                            end
                                        end

                                        return false
                                    end
                                end
                            end
                        end
                    end
                end
            end

            return false
        end

        return false
    end

    v8 = HumanoidDescriptionAssets.getHeadPartDescription(humanoidDescription)
    local HeadShape = if not v8 then nil else v8.HeadShape
    v9 = HumanoidDescriptionAssets.getHeadPartDescription(humanoidDescription_2)

    if HeadShape ~= (if not v9 then nil else v9.HeadShape) then
        return false
    end

    if EngineFeature
        and humanoidDescription.StaticFacialAnimation ~= humanoidDescription_2.StaticFacialAnimation then
        return false
    end

    if keepsOrder(getLayeredClothingOrders(v5), (getLayeredClothingOrders(v6)))
        and keepsOrder(getMakeupOrders(humanoidDescription), (getMakeupOrders(humanoidDescription_2))) then
        if v10 ~= "EditableAvatar" and v10 ~= "FullyQualifiedOutfit" then
            if v10 == "Makeup" then
                for i11, i12 in getMakeupIds(humanoidDescription_2, v6) do
                    if not v3[i12] then
                        return false
                    end
                end
            end

            return true
        end

        if v11.rigType == v12.rigType then
            HeightScale = humanoidDescription_2.HeightScale
            HeightScale_2 = humanoidDescription.HeightScale
            v7 = if HeightScale == nil then
                HeightScale == HeightScale_2
            else
                if HeightScale_2 ~= nil then
                    (math.abs(HeightScale - HeightScale_2)) < 0.001
                else
                    HeightScale == HeightScale_2

            if v7 then
                WidthScale = humanoidDescription_2.WidthScale
                WidthScale_2 = humanoidDescription.WidthScale
                v7 = if WidthScale == nil then
                    WidthScale == WidthScale_2
                else
                    if WidthScale_2 ~= nil then
                        (math.abs(WidthScale - WidthScale_2)) < 0.001
                    else
                        WidthScale == WidthScale_2

                if v7 then
                    HeadScale = humanoidDescription_2.HeadScale
                    HeadScale_2 = humanoidDescription.HeadScale
                    v7 = if HeadScale == nil then
                        HeadScale == HeadScale_2
                    else
                        if HeadScale_2 ~= nil then
                            (math.abs(HeadScale - HeadScale_2)) < 0.001
                        else
                            HeadScale == HeadScale_2

                    if v7 then
                        DepthScale = humanoidDescription_2.DepthScale
                        DepthScale_2 = humanoidDescription.DepthScale
                        v7 = if DepthScale == nil then
                            DepthScale == DepthScale_2
                        else
                            if DepthScale_2 ~= nil then
                                (math.abs(DepthScale - DepthScale_2)) < 0.001
                            else
                                DepthScale == DepthScale_2

                        if v7 then
                            ProportionScale = humanoidDescription_2.ProportionScale
                            ProportionScale_2 = humanoidDescription.ProportionScale
                            v7 = if ProportionScale == nil then
                                ProportionScale == ProportionScale_2
                            else
                                if ProportionScale_2 ~= nil then
                                    (math.abs(ProportionScale - ProportionScale_2)) < 0.001
                                else
                                    ProportionScale == ProportionScale_2

                            if v7 then
                                BodyTypeScale = humanoidDescription_2.BodyTypeScale
                                BodyTypeScale_2 = humanoidDescription.BodyTypeScale
                                v7 = if BodyTypeScale == nil then
                                    BodyTypeScale == BodyTypeScale_2
                                else
                                    if BodyTypeScale_2 ~= nil then
                                        (math.abs(BodyTypeScale - BodyTypeScale_2)) < 0.001
                                    else
                                        BodyTypeScale == BodyTypeScale_2

                                if v7 then
                                    if v10 ~= "EditableAvatar" then
                                        v7 = if not HumanoidDescriptionAssets.getSpawnEffect(humanoidDescription) then
                                            HumanoidDescriptionAssets.getSpawnEffect(humanoidDescription_2)
                                        else
                                            nil

                                        for i14 in v4 do
                                            if not v3[i14] then
                                                if v7 and i14 == v7.AssetId then
                                                    continue
                                                end

                                                return false
                                            end
                                        end

                                        return true
                                    end

                                    v7 = humanoidDescription_2.HeadColor:ToHex()

                                    if v7 == humanoidDescription.HeadColor:ToHex() then
                                        v7 = humanoidDescription_2.TorsoColor:ToHex()

                                        if v7 == humanoidDescription.TorsoColor:ToHex() then
                                            v7 = humanoidDescription_2.LeftArmColor:ToHex()

                                            if v7 == humanoidDescription.LeftArmColor:ToHex() then
                                                v7 = humanoidDescription_2.RightArmColor:ToHex()

                                                if v7 == humanoidDescription.RightArmColor:ToHex() then
                                                    v7 = humanoidDescription_2.LeftLegColor:ToHex()

                                                    if v7 == humanoidDescription.LeftLegColor:ToHex() then
                                                        v7 = humanoidDescription_2.RightLegColor:ToHex()

                                                        if v7 == humanoidDescription.RightLegColor:ToHex() then
                                                            v7 = if not HumanoidDescriptionAssets.getSpawnEffect(humanoidDescription) then
                                                                HumanoidDescriptionAssets.getSpawnEffect(humanoidDescription_2)
                                                            else
                                                                nil

                                                            for i13 in v4 do
                                                                if not v3[i13] then
                                                                    if v7 and i13 == v7.AssetId then
                                                                        continue
                                                                    end

                                                                    return false
                                                                end
                                                            end

                                                            return true
                                                        end
                                                    end
                                                end
                                            end
                                        end
                                    end

                                    return false
                                end
                            end
                        end
                    end
                end
            end
        end

        return false
    end

    return false
end