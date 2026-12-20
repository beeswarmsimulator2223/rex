-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ServerDrivenUi.ServerDrivenUi.Analytics.filterAndStringifyAnalyticsData
-- Decompile time: 1.17 ms

return function(a1) -- Line: 1
    if a1 and type(a1) == "table" then
        local v1 = {}
        local v2 = nil
        local v3 = nil

        for i, j in a1, v2, v3 do
            if type(i) == "string" then
                if type(j) == "string" or type(j) == "number" or type(j) == "boolean" then
                    v1[i] = (tostring(j))
                end
            end
        end

        if not next(v1) then
            return nil
        end

        return v1
    end

    return nil
end