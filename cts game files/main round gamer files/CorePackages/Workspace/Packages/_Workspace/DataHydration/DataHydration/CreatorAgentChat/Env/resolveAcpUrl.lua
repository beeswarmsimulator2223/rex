-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.CreatorAgentChat.Env.resolveAcpUrl
-- Decompile time: 2.27 ms

local ContentProvider = game:GetService("ContentProvider")
local AcpProtocol = require(script.Parent.Parent.Acp.AcpProtocol)
local u17 = game:DefineFastString("MyStatsExperienceStatsBaseUrl", "")

local function resolveCreatorAgentAcp() -- Line: 33; upvalues: u17 (val), ContentProvider (val), AcpProtocol (val)
    local v1

    if typeof(u17) == "string" and u17 ~= "" then
        local v2 = {gateway = "robloxlabs-v1", url = u17}
        v1 = string.match(u17, "sitetest(%d+)%.robloxlabs%.com")
        v2.sitetestNumber = if v1 ~= nil then tonumber(v1) else nil

        return v2
    end

    local success, err = pcall(function() -- Line: 43; upvalues: ContentProvider (upval)
        return ContentProvider.BaseUrl
    end)

    if success and typeof(err) == "string" then
        local v3 = string.match(err, "sitetest(%d+)%.robloxlabs%.com")
        v1 = if v3 ~= nil then tonumber(v3) else nil

        if v1 ~= nil then
            return {
                gateway = "robloxlabs-v1",
                url = ("https://apis.sitetest%*.robloxlabs.com%*"):format(v1, AcpProtocol.ACP_PATH),
                sitetestNumber = v1,
            }
        end
    end

    return {gateway = "robloxlabs-v1", url = AcpProtocol.acpUrl()}
end

return {
    resolveCreatorAgentAcp = resolveCreatorAgentAcp,
    resolveCreatorAgentAcpUrl = function() -- Line: 64; upvalues: resolveCreatorAgentAcp (val)
        return resolveCreatorAgentAcp().url
    end,
    parseSitetestRobloxlabsNumber = function(a1) -- Line: 25; types: a1: string
        local v1 = string.match(a1, "sitetest(%d+)%.robloxlabs%.com")

        if v1 == nil then
            return nil
        end

        return (tonumber(v1))
    end,
    buildRobloxlabsAcpUrl = function(a1) -- Line: 21; upvalues: AcpProtocol (val); types: a1: number
        return (("https://apis.sitetest%*.robloxlabs.com%*"):format(a1, AcpProtocol.ACP_PATH))
    end,
}