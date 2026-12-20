-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Utils.meetsPrerequisites
-- Decompile time: 16.03 ms

local Parent = script.Parent.Parent
local Players = game:GetService("Players")
local Workspace = game:GetService("Workspace")
local Parent_2 = Parent.Parent
local Constants = require(Parent.Misc.Constants)
local PurchaseError = require(Parent.Enums.PurchaseError)
local ProductTypeEnum = require(Parent.types).ProductTypeEnum
local FFlagEnableUnifiedPurchaseFlowForDevSubs = require(Parent_2.SharedFlags).FFlagEnableUnifiedPurchaseFlowForDevSubs
local GetFFlagEnableCreatorStorePurchasingCutover = require(Parent.Flags.GetFFlagEnableCreatorStorePurchasingCutover)
local FFlagPurchasePromptSkipThirdPartyCheckForMissingCreator = require(Parent.Flags.FFlagPurchasePromptSkipThirdPartyCheckForMissingCreator)

return function(a1, a2, a3, a4, a5)
    -- Line: 22
    -- upvalues: Constants (val), PurchaseError (val), GetFFlagEnableCreatorStorePurchasingCutover (val), Players (val)
    -- upvalues: Workspace (val), FFlagEnableUnifiedPurchaseFlowForDevSubs (val), ProductTypeEnum (val)
    -- upvalues: FFlagPurchasePromptSkipThirdPartyCheckForMissingCreator (val)
    local AllowThirdPartySales, AssetId, IsLimited, _warn, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11
    local dispatch = 0

    while true do
        if dispatch < 34 then
            if dispatch < 17 then
                if dispatch < 8 then
                    if dispatch < 4 then
                        if dispatch < 2 then
                            if dispatch < 1 then
                                dispatch = if a1.ProductType
                                    == Constants.ProductType.CollectibleItem then
                                    2
                                else
                                    1
                            else
                                v9 = false
                                dispatch = 3
                            end
                        elseif dispatch < 3 then
                            v9 = true
                            dispatch = 3
                        else
                            dispatch = if not a1.CollectiblesItemDetails then 5 else 4
                        end
                    elseif dispatch < 6 then
                        IsLimited = if dispatch < 5 then a1.CollectiblesItemDetails.IsLimited else nil
                        dispatch = 6
                    elseif dispatch < 7 then
                        dispatch = if not v9 then 11 else 7
                    elseif IsLimited then
                        v8, v1, v7, v6 = a5, a1, a4, a3
                        dispatch = 13
                    else
                        dispatch = 8
                    end
                elseif dispatch < 13 then
                    if dispatch < 11 then
                        if not (dispatch < 9) then
                            return false, PurchaseError.AlreadyOwn
                        end

                        if not a2 then
                            v8, v1, v7, v6 = a5, a1, a4, a3
                            dispatch = 13
                        else
                            dispatch = 9
                        end
                    else
                        if not (dispatch < 12) then
                            return false, PurchaseError.AlreadyOwn
                        end

                        if not a2 then
                            v8, v1, v7, v6 = a5, a1, a4, a3
                            dispatch = 13
                        else
                            dispatch = 12
                        end
                    end
                elseif dispatch < 15 then
                    dispatch = if dispatch < 14 then
                        if v8 ~= nil then 17 else 14
                    else
                        if v1.IsForSale then 17 else 15
                else
                    if not (dispatch < 16) then
                        return false, PurchaseError.NotForSale
                    end

                    dispatch = if v1.IsPublicDomain then 17 else 16
                end
            elseif dispatch < 25 then
                if dispatch < 21 then
                    if dispatch < 19 then
                        dispatch = if dispatch < 18 then
                            if not GetFFlagEnableCreatorStorePurchasingCutover() then 20 else 18
                        else
                            if v1.IsFiatPriced ~= true then 20 else 19
                    elseif dispatch < 20 then
                        return false, PurchaseError.NotForSale
                    else
                        dispatch = if v8 ~= nil then 23 else 21
                    end
                elseif dispatch < 23 then
                    if not (dispatch < 22) then
                        return false, PurchaseError.NotForSaleHere
                    end

                    dispatch = if v1.CanBeSoldInThisGame ~= false then 23 else 22
                else
                    dispatch = if dispatch < 24 then
                        if v8 ~= nil then 31 else 24
                    else
                        if not v9 then 26 else 25
                end
            elseif dispatch < 29 then
                dispatch = if dispatch < 27 then
                    if dispatch < 26 then
                        if IsLimited then 28 else 26
                    else
                        if v1.IsLimited then 28 else 27
                else
                    if dispatch < 28 then
                        if not v1.IsLimitedUnique then 31 else 28
                    else
                        if v1.Remaining == nil then 30 else 29
            elseif dispatch < 31 then
                if not (dispatch < 30) then
                    return false, PurchaseError.Limited
                end

                dispatch = if v1.Remaining ~= 0 then 31 else 30
            elseif dispatch < 32 then
                dispatch = if v1.MinimumMembershipLevel
                    ~= Enum.MembershipType.Premium.Value then
                    34
                else
                    32
            else
                if not (dispatch < 33) then
                    return false, PurchaseError.PremiumOnly
                end

                dispatch = if Players.LocalPlayer.MembershipType
                    == Enum.MembershipType.Premium then
                    34
                else
                    33
            end
        elseif dispatch < 50 then
            if dispatch < 42 then
                if dispatch < 38 then
                    if dispatch < 36 then
                        dispatch = if dispatch < 35 then
                            if v1.ContentRatingTypeId ~= 1 then 37 else 35
                        else
                            if not Players.LocalPlayer:GetUnder13() then 37 else 36
                    elseif dispatch < 37 then
                        return false, PurchaseError.Under13
                    else
                        dispatch = if not v7.getLuaUseThirdPartyPermissions() then 39 else 38
                    end
                elseif dispatch < 40 then
                    AllowThirdPartySales = if dispatch < 39 then
                        v7.isThirdPartyPurchaseAllowed()
                    else
                        Workspace.AllowThirdPartySales
                    dispatch = 40
                elseif dispatch < 41 then
                    v10 = FFlagEnableUnifiedPurchaseFlowForDevSubs
                    dispatch = if not v10 then 44 else 41
                else
                    dispatch = if v1.ProductType == ProductTypeEnum.DeveloperSubscription then
                        43
                    else
                        42
                end
            elseif dispatch < 46 then
                if dispatch < 44 then
                    v10 = not (dispatch < 43)
                    dispatch = 44
                elseif dispatch < 45 then
                    v11 = FFlagPurchasePromptSkipThirdPartyCheckForMissingCreator
                    dispatch = if not v11 then 48 else 45
                else
                    dispatch = if v1.Creator == nil then 47 else 46
                end
            elseif not (dispatch < 48) then
                dispatch = if dispatch < 49 then
                    if v1.ProductType == Constants.ProductType.DeveloperProduct then 66 else 49
                else
                    if v10 then 66 else 50
            else
                v11 = not (dispatch < 47)
                dispatch = 48
            end
        elseif dispatch < 58 then
            if dispatch < 54 then
                dispatch = if dispatch < 52 then
                    if dispatch < 51 then if v11 then 66 else 51 else if not v6 then 66 else 52
                else
                    if dispatch < 53 then
                        if AllowThirdPartySales then 66 else 53
                    else
                        if game.CreatorType == Enum.CreatorType.Group then 55 else 54
            elseif dispatch < 56 then
                v2 = not (dispatch < 55)
                dispatch = 56
            elseif dispatch < 57 then
                dispatch = if v1.Creator.CreatorType == "Group" then 58 else 57
            else
                v3 = false
                dispatch = 59
            end
        elseif dispatch < 62 then
            if not (dispatch < 60) then
                dispatch = if dispatch < 61 then
                    if v2 ~= v3 then 62 else 61
                else
                    if v4 == game.CreatorId then 66 else 62
            elseif dispatch < 59 then
                v3 = true
                dispatch = 59
            else
                v4 = tonumber(v1.Creator.CreatorTargetId)
                dispatch = if v4 == 1 then 66 else 60
            end
        elseif not (dispatch < 64) then
            if not (dispatch < 65) then
                if not (dispatch < 66) then
                    return true, nil
                end

                _warn(("AllowThirdPartySales has blocked the purchase prompt for %d created by %d. To sell this asset made by a different %s, you will need to enable AllowThirdPartySales."):format(AssetId, v4, v5))

                return false, PurchaseError.ThirdPartyDisabled
            end

            v5 = "user"
            dispatch = 65
        elseif dispatch < 63 then
            _warn = warn
            AssetId = v1.AssetId
            dispatch = if not v2 then 64 else 63
        else
            v5 = "group"
            dispatch = 65
        end
    end
end