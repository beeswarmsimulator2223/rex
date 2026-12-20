-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Utility.isBuilderIcon
-- Decompile time: 0.50 ms

return (require((script:FindFirstAncestor("Foundation")).Parent.Dash)).memoize(function(a1)
    -- Line: 6
    -- types: a1: string?
    local v1 = false

    if a1 ~= nil then
        v1 = false

        if a1 ~= "" then
            v1 = a1:find("[^%l%d%-]") == nil
        end
    end

    return v1
end)