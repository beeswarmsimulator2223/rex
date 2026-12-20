-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.util.getAllInstancesIsA
-- Decompile time: 0.91 ms

return function(a1, a2) -- Line: 1; types: a1: userdata, a2: string
    assert(pcall(Instance.new, a2), (("%* does not exist. Did you make a typo?"):format(a2)))

    local Descendants = a1:GetDescendants()
    table.insert(Descendants, a1)

    local v1 = {}

    for i, j in Descendants do
        if j:IsA(a2) then
            table.insert(v1, j)
        end
    end

    return v1
end