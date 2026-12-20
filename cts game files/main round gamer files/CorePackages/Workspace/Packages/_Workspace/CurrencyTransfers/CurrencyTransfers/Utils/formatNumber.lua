-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CurrencyTransfers.CurrencyTransfers.Utils.formatNumber
-- Decompile time: 1.20 ms

local u0 = {
    ["en-us"] = ",",
    ["en-gb"] = ",",
    ["es-mx"] = ",",
    ["es-es"] = ".",
    ["fr-fr"] = " ",
    ["de-de"] = " ",
    ["pt-br"] = ".",
    ["zh-cn"] = ",",
    ["zh-cjv"] = ",",
    ["zh-tw"] = ",",
    ["ko-kr"] = ",",
    ["ja-jp"] = ",",
    ["it-it"] = " ",
    ["ru-ru"] = ".",
    ["id-id"] = ".",
    ["vi-vn"] = ".",
    ["th-th"] = ",",
    ["tr-tr"] = ".",
}

local function addGroupDelimiters(a1, a2) -- Line: 35; types: a1: string, a2: string
    local v1, v2
    local v3 = string.format("%%1%s%%2", a2)
    local v4 = a1

    repeat
        v1, v2 = string.gsub(v4, "^(-?%d+)(%d%d%d)", v3)
        v4 = v1
    until v2 == 0

    return v4
end

return function(a1, a2) -- Line: 47; upvalues: u0 (val), addGroupDelimiters (val); types: a1: string, a2: number
    return (addGroupDelimiters(a2, u0[a1] or ","))
end