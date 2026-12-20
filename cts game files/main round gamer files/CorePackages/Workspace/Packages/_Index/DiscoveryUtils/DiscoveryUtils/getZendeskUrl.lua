-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.DiscoveryUtils.DiscoveryUtils.getZendeskUrl
-- Decompile time: 1.23 ms

local u0 = {
    ["zh-cn"] = "zh-cn",
    zh_cn = "zh-cn",
    ["zh-cjv"] = "zh-cn",
    zh_cjv = "zh-cn",
    ["zh-hans"] = "zh-cn",
    zh_hans = "zh-cn",
    ["zh-tw"] = "zh-tw",
    zh_tw = "zh-tw",
    ["zh-hant"] = "zh-tw",
    zh_hant = "zh-tw",
    ["en-us"] = "en-us",
    en_us = "en-us",
    en = "en-us",
    ["en-gb"] = "en-gb",
    en_gb = "en-gb",
    ["fr-ca"] = "fr-ca",
    fr_ca = "fr-ca",
    nb = "no",
    ["nb-no"] = "no",
    nb_no = "no",
}

local function u21(a1) -- Line: 24; upvalues: u0 (val); types: a1: string
    if u0[a1] then
        return u0[a1]
    end

    local v1 = {}

    for i in a1:gmatch("([^%-_]+)") do
        table.insert(v1, i)
    end

    if v1[1] then
        return v1[1]
    end

    return "en-us"
end

local function v1(a1) -- Line: 42; types: a1: string?
    return a1 and string.match(a1, "^[%w%-_]+$") ~= nil
end

local function v2(a1) -- Line: 47; types: a1: string?
    return a1 and string.match(a1, "^[a-zA-Z0-9]+$") ~= nil
end

return function(a1, a2, a3) -- Line: 52; upvalues: u21 (val); types: a1: string?, a2: string?, a3: string?
    return (("%*/%*/%*"):format(a1 or "https://en.help.roblox.com/hc", if not a2 or not (string.match(a2, "^[%w%-_]+$") ~= nil) then "en-us" else u21(a2), if not a3 or not (string.match(a3, "^[a-zA-Z0-9]+$") ~= nil) then "" else ("articles/%*"):format(a3)))
end