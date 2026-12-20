-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Utils.resolveRefreshedExpectedPrice
-- Decompile time: 1.35 ms

return function(a1, a2, a3, a4) -- Line: 1; types: a3: string?, a4: number?
    local price = nil

    if a3 and a3 ~= "" then
        if a2 ~= nil and a2.data ~= nil then
            for i, v in ipairs(a2.data) do
                if v.collectibleItemInstanceId == a3 then
                    price = v.price
                    break
                end
            end
        end

        if price == nil and a1 ~= nil then
            return a1.lowestResalePrice
        end

        return price
    end

    if a4 and a4 ~= 0 then
        if a1 ~= nil and a1.timedOptions then
            for i2, i3 in ipairs(a1.timedOptions) do
                if i3.days == a4 then
                    return i3.price
                end
            end

            return price
        end

        return price
    end

    if a1 ~= nil then
        price = a1.price
    end

    return price
end