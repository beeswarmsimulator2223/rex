-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceCloudPlay.InExperienceCloudPlay.TestHelpers.createMockLocalization
-- Decompile time: 0.78 ms

return function() -- Line: 2
    return {
        Format = function(a1, a2, a3) -- Line: 4; types: a2: string, a3: table?
            if a3 and a3.productName then
                return (("localized:%*:%*"):format(a2, a3.productName))
            end

            return (("localized:%*"):format(a2))
        end,
        GetLocale = function() -- Line: 7
            return "en-us"
        end,
        changed = {
            connect = function() -- Line: 11
                return {
                    disconnect = function() -- Line: 13
                    end,
                }
            end,
        },
    }
end