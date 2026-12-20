-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Utils.mergeOfferIdsIntoPurchasePayload
-- Decompile time: 15.84 ms

local HttpService = game:GetService("HttpService")
local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")
local Parent = PurchasePrompt.Parent

require(PurchasePrompt.types)

local FFlagEnableNotificationsBuyModalSurface = (require(Parent.SharedFlags)).FFlagEnableNotificationsBuyModalSurface

local function appendDiscountsToObjectText(a1, a2)
    -- Line: 25
    -- upvalues: HttpService (val)
    -- types: a1: string, a2: table
    local v1 = string.match(a1, "^%s*({.*)}%s*$")

    if v1 == nil then
        return nil
    end

    local success, err = pcall(HttpService.JSONEncode, HttpService, a2)

    if success and type(err) == "string" then
        return v1
            .. (if not (string.match(v1, "^{%s*$") ~= nil) then "," else "")
                .. "\"discounts\":" .. err .. "}"
    end

    return nil
end

return function(a1, a2)
    -- Line: 39
    -- upvalues: HttpService (val), FFlagEnableNotificationsBuyModalSurface (val), appendDiscountsToObjectText (val)
    -- types: a1: string?
    if a2 ~= nil and a2.Offers ~= nil then
        local err_2, success_2, v1
        local v2 = {}

        for i, j in a2.Offers do
            if type(j) == "table" and type(j.Id) == "string" and j.Id ~= "" then
                table.insert(
                    v2,
                    {source = "Offer", discountId = j.Id}
                )
            end
        end

        if #v2 == 0 then
            return a1
        end

        if type(a1) == "string" and a1 ~= "" then
            local success, err = pcall(HttpService.JSONDecode, HttpService, a1)

            if success and type(err) == "table" then
                v1 = err

                if FFlagEnableNotificationsBuyModalSurface and err.discounts == nil then
                    local v3 = appendDiscountsToObjectText(a1, v2)

                    if v3 ~= nil then
                        return v3
                    end
                end

                v1.discounts = v2
                success_2, err_2 = pcall(HttpService.JSONEncode, HttpService, v1)

                if success_2 and type(err_2) == "string" then
                    return err_2
                end

                return a1
            end

            return a1
        end

        v1 = {}
        v1.discounts = v2
        success_2, err_2 = pcall(HttpService.JSONEncode, HttpService, v1)

        if success_2 and type(err_2) == "string" then
            return err_2
        end

        return a1
    end

    return a1
end