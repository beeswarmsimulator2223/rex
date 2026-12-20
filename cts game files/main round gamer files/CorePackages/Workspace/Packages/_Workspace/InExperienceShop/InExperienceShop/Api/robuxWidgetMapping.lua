-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceShop.InExperienceShop.Api.robuxWidgetMapping
-- Decompile time: 5.10 ms

local InExperienceShop = script:FindFirstAncestor("InExperienceShop")
local Constants = require(InExperienceShop.Constants)

require(InExperienceShop.Types)

local function formatCurrencyAmountStr(a1, a2) -- Line: 10; types: a1: string, a2: number
    return a1 .. string.format("%.2f", a2)
end

local function warnParseFailure(a1, a2) -- Line: 14; types: a2: string
    warn("[Shop] toRobuxPackageItem failed (" .. a2 .. ") id=" .. tostring(a1.id))
end

local function parseBonusItem(a1) -- Line: 18
    local bonusItem = a1.bonusItem

    if bonusItem == nil then
        return nil
    end

    if bonusItem.type == "GamePass" then
        return bonusItem
    end

    warn("[Shop] toRobuxPackageItem ignored bonusItem with invalid type=" .. (tostring(bonusItem.type)) .. " id=" .. tostring(a1.id))

    return nil
end

return {
    toRobuxPackageItem = function(a1) -- Line: 37; upvalues: Constants (val)
        if a1.type ~= "Robux" then
            return nil
        end

        local info = a1.info

        if info == nil then
            warn("[Shop] toRobuxPackageItem failed (" .. "missing info" .. ") id=" .. tostring(a1.id))
            return nil
        end

        local robux = info.robux
        local productId = info.productId
        local providerProductId = info.providerProductId
        local price = info.price

        if typeof(robux) == "number" and typeof(productId) == "number" then
            if typeof(providerProductId) == "string" and providerProductId ~= "" then
                if price ~= nil and typeof(price.amount) == "number" then
                    local currency = price.currency

                    if currency ~= nil
                        and typeof(currency.currencySymbol) == "string"
                        and currency.currencySymbol ~= "" then
                        local v1
                        local v2 = {
                            id = tostring(a1.id),
                            robuxAmount = robux,
                            currencyAmountStr = currency.currencySymbol .. string.format("%.2f", price.amount),
                            robuxImage = Constants.ROBUX_PACKAGE_IMAGE,
                            productId = productId,
                            mobileProductId = providerProductId,
                        }
                        local bonusItem = a1.bonusItem

                        if bonusItem == nil then
                            v1 = nil
                        elseif bonusItem.type == "GamePass" then
                            v1 = bonusItem
                        else
                            warn("[Shop] toRobuxPackageItem ignored bonusItem with invalid type=" .. (tostring(bonusItem.type)) .. " id=" .. tostring(a1.id))

                            v1 = nil
                        end

                        v2.bonusItem = v1

                        return v2
                    end

                    warn("[Shop] toRobuxPackageItem failed (" .. "missing price.currency.currencySymbol" .. ") id=" .. tostring(a1.id))

                    return nil
                end

                warn("[Shop] toRobuxPackageItem failed (" .. "missing price.amount" .. ") id=" .. tostring(a1.id))

                return nil
            end

            warn("[Shop] toRobuxPackageItem failed (" .. "missing providerProductId" .. ") id=" .. tostring(a1.id))

            return nil
        end

        warn("[Shop] toRobuxPackageItem failed (" .. "invalid robux or productId" .. ") id=" .. tostring(a1.id))

        return nil
    end,
}