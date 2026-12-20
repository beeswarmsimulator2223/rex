-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ErrorReporters.ErrorReporters.ProcessErrorStack
-- Decompile time: 5.04 ms

local function splitStringWithMarks(a1, a2) -- Line: 19
    if type(a1) == "string" and type(a2) == "table" then
        local v1, v2

        for i, v in ipairs(a2) do
            v1, v2 = a1.find(a1, v, nil, true)

            if v1 ~= nil then
                return (a1.sub(a1, 1, v1 - 1)), (a1.sub(a1, v2 + 1))
            end
        end

        return a1, ""
    end

    return a1, ""
end

local function findFileNameFromPath(a1) -- Line: 37
    if type(a1) ~= "string" then
        return ""
    end

    return string.match(a1, "([^.]*)$")
end

return function(a1, a2) -- Line: 45; upvalues: splitStringWithMarks (val)
    local v1, v2, v3, v4, v5, v6, v7
    local v8 = {}
    local v9 = {}

    if not a2 then
        a2 = 0
    end

    if type(a1) ~= "string" then
        return v8, v9
    end

    for i in a1:gmatch("[^\r\n]+") do
        v4, v5 = splitStringWithMarks(
            i,
            {", line ", ", Line ", ":"}
        )
        v1 = v4
        v6 = {" - "}
        v4, v5 = splitStringWithMarks(v5, v6)
        v3 = v4
        v2 = v5

        if v2 == "" and v3 ~= "" then
            v4, v5 = string.match(v3, "^(%d+)%s*(.*)")

            if v4 then
                v3 = v4

                if v5 ~= "" then
                    v2 = v5
                end
            end
        end

        if v3 ~= "" and v1 ~= "" then
            _, _, v6 = string.find(v1, "Script '(.*)'")

            if v6 ~= nil then
                v1 = v6
            end

            v7 = v9[v1]

            if v7 == nil then
                a2 = a2 + 1
                v9[v1] = a2
            end

            if v2 == "" then
                v2 = if type(v1) == "string" then string.match(v1, "([^.]*)$") else ""
            end

            table.insert(
                v8,
                {line = v3, funcName = v2, sourceCode = tostring(v7)}
            )
        end
    end

    local v10 = {}

    for k, v in pairs(v9) do
        v10[(tostring(v))] = {path = k}
    end

    return v8, v10, a2
end