-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.CloudClientOffer.CloudClientOffer.CloudClientExperiment
-- Decompile time: 0.83 ms

return function(a1, a2) -- Line: 9; types: a2: string
    return {
        isTreatment = function() -- Line: 10; upvalues: a2 (val), a1 (val)
            if a2 == "" then
                return true
            end

            local success, err = pcall(function() -- Line: 14; upvalues: a1 (upval), a2 (upval)
                return a1:GetUserLayerVariables(a2)
            end)
            local v1 = success

            if v1 then
                v1 = false

                if type(err) == "table" then
                    v1 = err.EnableCloudClientOffer == true
                end
            end

            return v1
        end,
        logExposure = function() -- Line: 20; upvalues: a2 (val), a1 (val)
            if a2 == "" then
                return
            end

            pcall(function() -- Line: 24; upvalues: a1 (upval), a2 (upval)
                a1:LogUserLayerExposure(a2)
            end)
        end,
    }
end