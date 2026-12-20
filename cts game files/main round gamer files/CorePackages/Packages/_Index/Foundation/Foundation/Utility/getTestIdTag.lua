-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Utility.getTestIdTag
-- Decompile time: 0.74 ms

return function(a1, a2) -- Line: 9; types: a1: string?, a2: string?
    if a1 == nil then
        return nil
    end

    if a2 then
        return (("data-testid=%*--%*"):format(a1, a2))
    end

    return (("data-testid=%*"):format(a1))
end