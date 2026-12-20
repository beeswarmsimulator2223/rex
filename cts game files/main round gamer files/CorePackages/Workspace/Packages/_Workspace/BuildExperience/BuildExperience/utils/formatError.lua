-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.utils.formatError
-- Decompile time: 0.59 ms

return function(a1) -- Line: 2
    if typeof(a1) == "table" and a1.errorMessage then
        return (("HTTP %*: %*"):format(tostring(a1.responseCode), a1.errorMessage))
    end

    return (tostring(a1))
end