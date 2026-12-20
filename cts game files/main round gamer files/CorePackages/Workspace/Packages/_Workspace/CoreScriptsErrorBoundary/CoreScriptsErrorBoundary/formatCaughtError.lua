-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CoreScriptsErrorBoundary.CoreScriptsErrorBoundary.formatCaughtError
-- Decompile time: 0.90 ms

return function(a1, a2) -- Line: 8; types: a2: table
    local v1 = ("[CoreScriptsErrorBoundary surface=%*]"):format(a2.surface)

    if a2.componentStack then
        v1 = v1 .. a2.componentStack
    end

    if typeof(a1) == "table" and a1.message ~= nil and a1.stack ~= nil then
        return v1
            .. "\n------ Error caught by React ------\n"
                .. (tostring(a1.message))
                    .. "\n------ Error caught by React ------\n" .. tostring(a1.stack)
    end

    return (tostring(a1)) .. "\n" .. v1
end