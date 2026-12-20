-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Network.getIsAlreadyOwned
-- Decompile time: 2.12 ms

local Parent = script.Parent.Parent
local Players = game:GetService("Players")
local PurchaseError = require(Parent.Enums.PurchaseError)
local Promise = require(Parent.Promise)
local ProductTypeEnum = (require(Parent.types)).ProductTypeEnum
local FFlagAXSupportRentalPurchaseInUnifiedProductPurchaseFlow = (require(Parent.Parent.SharedFlags)).FFlagAXSupportRentalPurchaseInUnifiedProductPurchaseFlow
local u24 = {[ProductTypeEnum.VIPServer] = true}

return function(a1, a2, a3, a4)
    -- Line: 17
    -- upvalues: FFlagAXSupportRentalPurchaseInUnifiedProductPurchaseFlow (val), Promise (val), u24 (val), Players (val)
    -- upvalues: PurchaseError (val)
    -- types: a4: boolean?
    if FFlagAXSupportRentalPurchaseInUnifiedProductPurchaseFlow and a4 then
        return Promise.resolve(false)
    end

    if u24[a3] then
        return Promise.resolve(false)
    end

    return (a1.getPlayerOwns(Players.LocalPlayer, a2, a3)):catch(function(a1)
        -- Line: 24
        -- upvalues: Promise (upval), PurchaseError (upval)
        return Promise.reject(PurchaseError.UnknownFailure)
    end)
end