-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InspectAndBuy.Components.TryOnViewport
-- Decompile time: 10.03 ms

local CorePackages = game:GetService("CorePackages")
local Cryo = require(CorePackages.Packages.Cryo)
local Parent = script.Parent.Parent
local Roact = require(CorePackages.Packages.Roact)
local RoactRodux = require(CorePackages.Packages.RoactRodux)
local Constants = require(Parent.Constants)
local AvatarViewport = require(Parent.Components.AvatarViewport)
local GetHumanoidDescriptionFromCostumeId = require(Parent.Thunks.GetHumanoidDescriptionFromCostumeId)
local GetFFlagDisplayCollectiblesIcon = require(Parent.Flags.GetFFlagDisplayCollectiblesIcon)
local v1 = Roact.PureComponent:extend("TryOnViewport")

local function isPartOfBundleAndOffsale(a1) -- Line: 14
    return a1 and not (a1.parentBundleId == nil) and not a1.isForSale or false
end

local function createDefaultHumanoidDescriptionAccessoryInfo(a1, a2) -- Line: 18; upvalues: Constants (val)
    return {
        AssetId = tonumber(a2),
        Order = Constants.LayeredClothingOrder[a1],
        AccessoryType = Constants.AssetTypeIdToAccessoryTypeEnum[a1],
        IsLayered = Constants.LayeredAssetTypes[a1] ~= nil,
    }
end

function v1.init(a1) -- Line: 27
    a1.model = a1.props.localPlayerModel
    a1.model.HumanoidRootPart.Anchored = true
    a1.humanoidDescriptions = {}
    a1.humanoidDescriptionForLocalPlayer = a1.model.Humanoid.HumanoidDescription
    a1.state = {obtainedHumanoidDescriptions = {}}
end

function v1.didMount(a1) -- Line: 37
    a1.isMounted = true
end

function v1.didUpdate(a1, a2) -- Line: 41; upvalues: Cryo (val)
    local assetInfo = a1.props.assetInfo
    local bundles = a1.props.bundles
    local tryingOnInfo = a1.props.tryingOnInfo

    if tryingOnInfo ~= a2.tryingOnInfo
        and tryingOnInfo.tryingOn
        and (assetInfo and assetInfo.parentBundleId ~= nil and not assetInfo.isForSale or false) then
        local costumeId = bundles[assetInfo.parentBundleId].costumeId

        if costumeId then
            a1.props.getHumanoidDescriptionFromCostumeId(
                costumeId,
                function(a1_2) -- Line: 53; upvalues: a1 (val), costumeId (val), Cryo (upval)
                    if a1 and a1.isMounted then
                        a1.humanoidDescriptions[costumeId] = a1_2
                        a1:setState({
                            obtainedHumanoidDescriptions = Cryo.Dictionary.join(
                                a1.state.obtainedHumanoidDescriptions,
                                {[costumeId] = true}
                            ),
                        })
                    end
                end
            )
        end
    end
end

function v1:tryOnBundleWithoutCostumeId(a2, a3) -- Line: 72; upvalues: Constants (val)
    local assetTypeId, v1, v2, v3
    local v4 = {}
    local v5 = {}
    local v6 = false
    local v7, v8, v9 = a3, self, a2

    for k, v in pairs(self.props.bundles[a2].assetIds) do
        v1 = v8.props.assets[v]
        v2 = Constants.AssetTypeIdToAccessoryTypeEnum[v1.assetTypeId]

        if v2 then
            v4[v2] = true
            v3 = Constants.AssetTypeToAssetCategory[v1.assetTypeId]

            if v3 then
                v5[v3] = true
            end

            v6 = true
        end
    end

    local Accessories = v7:GetAccessories(true)
    local v10 = {}

    if v6 then
        local v11, v12

        for k2, i in pairs(Accessories) do
            v11 = Constants.AssetTypeToAssetCategory[Constants.AccessoryTypeEnumToAssetTypeId[i.AccessoryType]]
            v12 = not v11 or not v5[v11]

            if not v4[i.AccessoryType] and v12 then
                table.insert(v10, i)
            end
        end
    end

    for k3, j in pairs(v8.props.bundles[v9].assetIds) do
        v3 = v8.props.assets[j]

        if not Constants.AssetTypeIdToAccessoryTypeEnum[v3.assetTypeId] then
            v7[Constants.AssetTypeIdStringToHumanoidDescriptionProp[v3.assetTypeId]] = j
        else
            assetTypeId = v3.assetTypeId
            table.insert(
                v10,
                {
                    AssetId = tonumber(j),
                    Order = Constants.LayeredClothingOrder[assetTypeId],
                    AccessoryType = Constants.AssetTypeIdToAccessoryTypeEnum[assetTypeId],
                    IsLayered = Constants.LayeredAssetTypes[assetTypeId] ~= nil,
                }
            )
        end
    end

    if v6 then
        v7:SetAccessories(v10, true)
    end

    return v7
end

function v1.render(a1)
    -- Line: 126
    -- upvalues: Constants (val), Roact (val), GetFFlagDisplayCollectiblesIcon (val), AvatarViewport (val)
    local v1
    local assetInfo = a1.props.assetInfo
    local bundles = a1.props.bundles
    local tryingOnInfo = a1.props.tryingOnInfo
    local v2 = a1.humanoidDescriptionForLocalPlayer:Clone()
    local tryingOn = tryingOnInfo.tryingOn
    local setScrollingEnabled = a1.props.setScrollingEnabled

    if tryingOnInfo and tryingOnInfo.tryingOn then
        local v3 = assetInfo
            and not (assetInfo.parentBundleId == nil) and not assetInfo.isForSale
            or false

        if v3 then
            local parentBundleId = assetInfo.parentBundleId
            local costumeId = bundles[parentBundleId].costumeId

            if not costumeId then
                v2 = a1:tryOnBundleWithoutCostumeId(parentBundleId, v2)
            else
                v1 = a1.humanoidDescriptions[costumeId]
                tryingOn = a1.state.obtainedHumanoidDescriptions[costumeId] == true

                if v1 then
                    for k2, i in pairs(Constants.AssetTypeIdStringToHumanoidDescriptionProp) do
                        if Constants.AssetTypeIdToAccessoryTypeEnum[k2] == nil
                            and tonumber(v1[i])
                            and tostring(v1[i]) ~= "0" then
                            v2[i] = v1[i]
                        end
                    end

                    v2:SetAccessories(v1:GetAccessories(true), true)
                end
            end
        elseif not Constants.AssetTypeIdToAccessoryTypeEnum[tryingOnInfo.assetTypeId] then
            v3 = Constants.AssetTypeIdStringToHumanoidDescriptionProp[tryingOnInfo.assetTypeId]
            v2[v3] = tryingOnInfo.assetId
        else
            local v4, v5, v6, v7
            v3 = Constants.AssetTypeIdToAccessoryTypeEnum[tryingOnInfo.assetTypeId]
            v1 = {}

            for k, v in pairs((v2:GetAccessories(true))) do
                v4 = Constants.AccessoryTypeEnumToAssetTypeId[v.AccessoryType]
                v5 = Constants.AssetTypeToAssetCategory[tryingOnInfo.assetTypeId]
                v6 = Constants.AssetTypeToAssetCategory[v4]
                v7 = not v5 or v6 ~= v5

                if v.AccessoryType ~= v3 and v7 then
                    table.insert(v1, v)
                end
            end

            local assetTypeId = tryingOnInfo.assetTypeId
            table.insert(
                v1,
                {
                    AssetId = tonumber(tryingOnInfo.assetId),
                    Order = Constants.LayeredClothingOrder[assetTypeId],
                    AccessoryType = Constants.AssetTypeIdToAccessoryTypeEnum[assetTypeId],
                    IsLayered = Constants.LayeredAssetTypes[assetTypeId] ~= nil,
                }
            )

            v2:SetAccessories(v1, true)
        end
    end

    local createElement = Roact.createElement
    v1 = {BackgroundTransparency = 1, LayoutOrder = 2}
    v1.Size = UDim2.new(1, 0, 0, GetFFlagDisplayCollectiblesIcon() and Constants.DetailsThumbnailFrameHeight or 300)
    v1.Visible = tryingOn

    return createElement(
        "Frame",
        v1,
        {
            AvatarViewport = Roact.createElement(
                AvatarViewport,
                {
                    visible = true,
                    backgroundTransparency = 1,
                    size = UDim2.new(0.75, 0, 1, 0),
                    position = UDim2.new(0.5, 0, 0.5, 0),
                    humanoidDescription = v2,
                    model = a1.model,
                    setScrollingEnabled = setScrollingEnabled,
                }
            ),
        }
    )
end

function v1.willUnmount(a1) -- Line: 214
    a1.isMounted = false
end

return RoactRodux.UNSTABLE_connect2(
    function(a1, a2) -- Line: 218
        return {
            assets = a1.assets,
            assetInfo = a1.assets[a1.detailsInformation.assetId],
            bundles = a1.bundles,
            tryingOnInfo = a1.tryingOnInfo,
        }
    end,
    function(a1) -- Line: 227; upvalues: GetHumanoidDescriptionFromCostumeId (val)
        return {
            getHumanoidDescriptionFromCostumeId = function(a1_2, a2) -- Line: 229; upvalues: a1 (val), GetHumanoidDescriptionFromCostumeId (upval)
                return a1(GetHumanoidDescriptionFromCostumeId(a1_2, a2))
            end,
        }
    end
)(v1)