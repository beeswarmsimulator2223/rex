-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InspectAndBuy.Reducers.AvatarPreviewDetails
-- Decompile time: 2.39 ms

local CorePackages = game:GetService("CorePackages")
local Cryo = require(CorePackages.Packages.Cryo)
local Rodux = require(CorePackages.Packages.Rodux)
local Parent = script.Parent.Parent
local SetAvatarPreviewDetails = require(Parent.Actions.SetAvatarPreviewDetails)
local UpdateBulkPuchaseResults = require(Parent.Actions.UpdateBulkPuchaseResults)
local AvatarExperienceModel = require(CorePackages.Workspace.Packages.AvatarExperienceModel)

require(CorePackages.Workspace.Packages.AvatarExperienceInspectAndBuy)

local ItemTypeEnum = AvatarExperienceModel.Enums.ItemTypeEnum
local FFlagAXEnableFetchAvatarPreview = require(Parent.Flags.FFlagAXEnableFetchAvatarPreview)
local FFlagAXEnableInspectAndBuyBulkPurchase = (require(CorePackages.Workspace.Packages.SharedFlags)).FFlagAXEnableInspectAndBuyBulkPurchase
local createReducer = Rodux.createReducer
local v1 = {}
local name = UpdateBulkPuchaseResults.name
v1[name] = if not FFlagAXEnableInspectAndBuyBulkPurchase then
    nil
else
    function(a1, a2) -- Line: 31; upvalues: Cryo (val)
        return Cryo.Dictionary.join(
            a1,
            {totalPrice = a1.totalPrice - a2.result.RobuxSpent}
        )
    end
local name_2 = SetAvatarPreviewDetails.name
v1[name_2] = if not FFlagAXEnableFetchAvatarPreview then
    nil
else
    function(a1, a2) -- Line: 41; upvalues: Cryo (val), ItemTypeEnum (val)
        local v1 = {}
        local totalPrice = nil
        local totalValue = nil

        if a2.avatarPreviewDetails and a2.avatarPreviewDetails.look then
            local look = a2.avatarPreviewDetails.look
            totalPrice = look.totalPrice
            totalValue = look.totalValue

            if look.items then
                v1 = Cryo.List.map(
                    look.items,
                    function(a1) -- Line: 53; upvalues: ItemTypeEnum (upval)
                        local v1 = {id = tostring(a1.id)}
                        local Asset = if a1.itemType ~= ItemTypeEnum.Asset then
                            ItemTypeEnum.Bundle
                        else
                            ItemTypeEnum.Asset
                        v1.itemType = Asset
                        v1.noPriceStatus = a1.noPriceStatus
                        v1.quantityOwned = a1.quantityOwned

                        return v1
                    end
                )
            end
        end

        return Cryo.Dictionary.join(
            a1,
            {totalPrice = totalPrice, totalValue = totalValue, items = v1}
        )
    end

return createReducer(
    {},
    v1
)