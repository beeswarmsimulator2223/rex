-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ErrorReporters.ErrorReporters.Sentry.buildIxpFeatureFlagsContext
-- Decompile time: 8.18 ms

local function sortedKeys(a1) -- Line: 28; types: a1: table
    local v1 = {}

    for i in a1 do
        if type(i) == "string" then
            table.insert(v1, i)
        end
    end

    table.sort(v1)

    return v1
end

local function buildVariableEvaluations(a1, a2) -- Line: 39; types: a1: string
    if type(a2) == "boolean" then
        return {{flag = a1, result = a2}}
    end

    if type(a2) ~= "string" and type(a2) ~= "number" then
        return nil
    end

    local v1 = tostring(a2)

    return {{flag = a1, result = v1}, {result = true, flag = a1 .. ":" .. v1}}
end

return function(a1) -- Line: 53; upvalues: sortedKeys (val), buildVariableEvaluations (val); types: a1: userdata
    local success, err = pcall(function() -- Line: 54; upvalues: a1 (val)
        return a1:GetRegisteredUserLayersToStatus()
    end)

    if success and type(err) == "table" then
        local err_2, success_2, v1
        local v2 = {}

        for i, j in sortedKeys(err) do
            if err[j] == Enum.IXPLoadingStatus.Initialized then
                success_2, err_2 = pcall(function() -- Line: 68; upvalues: a1 (val), j (val)
                    return a1:GetUserLayerVariables(j)
                end)

                if success_2 and type(err_2) == "table" then
                    for k, n in sortedKeys(err_2) do
                        v1 = buildVariableEvaluations(string.format("ixp.%s.%s", j, n), err_2[n])

                        if v1 ~= nil and not (100 < #v2 + #v1) then
                            table.move(v1, 1, #v1, #v2 + 1, v2)
                        end
                    end
                end
            end
        end

        if #v2 == 0 then
            return nil
        end

        return {values = v2}
    end

    return nil
end