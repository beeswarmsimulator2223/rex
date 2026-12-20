-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Charts.Charts.ChartsSortDetailPage.getChartsSortDetailPageKey
-- Decompile time: 0.99 ms

local function serializeFilterSelections(a1) -- Line: 3; types: a1: table?
    local v1

    if a1 == nil then
        return nil
    end

    local v2 = {}

    for i in a1 do
        table.insert(v2, i)
    end

    if #v2 == 0 then
        return nil
    end

    table.sort(v2)

    local v3 = {}

    for j, k in v2 do
        v1 = a1[k]
        table.insert(v3, (("%*=%*"):format(k, v1)))
    end

    return table.concat(v3, "&")
end

return function(a1, a2, a3)
    -- Line: 22
    -- upvalues: serializeFilterSelections (val)
    -- types: a1: string?, a2: string?, a3: table?
    local v1 = if a1 == nil then
        "ChartsSortDetail-Unknown"
    else
        if a1 ~= "" then
            if not a2 then
                ("ChartsSortDetail-%*"):format(a1)
            else
                if a2 == "" then
                    ("ChartsSortDetail-%*"):format(a1)
                else
                    ("ChartsSortDetail-%*-%*"):format(a1, a2)
        else
            "ChartsSortDetail-Unknown"
    local v2 = serializeFilterSelections(a3)

    if v2 then
        return (("%*?%*"):format(v1, v2))
    end

    return v1
end