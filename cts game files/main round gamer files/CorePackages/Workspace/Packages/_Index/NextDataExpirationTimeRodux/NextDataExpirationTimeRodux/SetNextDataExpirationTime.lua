-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.NextDataExpirationTimeRodux.NextDataExpirationTimeRodux.SetNextDataExpirationTime
-- Decompile time: 0.82 ms

return require((script:FindFirstAncestor("NextDataExpirationTimeRodux")).Parent.Rodux).makeActionCreator(
    script.Name,
    function(a1, a2, a3) -- Line: 5; types: a1: string, a2: number, a3: string?
        assert(type(a1) == "string", "SetNextDataExpirationTime: key must be a string!")

        local v1 = false

        if type(a2) == "number" then
            v1 = a2 > 0
        end

        assert(v1, "SetNextDataExpirationTime: nextDataExpirationTime must be a positive number!")

        return {key = a1, nextDataExpirationTime = a2, namespace = a3}
    end
)