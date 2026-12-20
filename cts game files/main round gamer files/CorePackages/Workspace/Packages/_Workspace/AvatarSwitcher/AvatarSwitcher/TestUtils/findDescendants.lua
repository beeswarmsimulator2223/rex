-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarSwitcher.AvatarSwitcher.TestUtils.findDescendants
-- Decompile time: 2.11 ms

return {
    findFirstDescendant = function(a1, a2, a3) -- Line: 1; types: a1: userdata, a2: string, a3: function?
        for i, j in a1:GetDescendants() do
            if j:IsA(a2) then
                if a3 ~= nil and not a3(j) then
                    continue
                end

                return j
            end
        end

        return nil
    end,
    findAllDescendants = function(a1, a2) -- Line: 14; types: a1: userdata, a2: string
        local v1 = {}

        for i, j in a1:GetDescendants() do
            if j:IsA(a2) then
                table.insert(v1, j)
            end
        end

        return v1
    end,
}