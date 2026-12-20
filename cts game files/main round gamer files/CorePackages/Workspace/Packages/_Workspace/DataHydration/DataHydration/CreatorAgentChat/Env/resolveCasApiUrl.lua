-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.CreatorAgentChat.Env.resolveCasApiUrl
-- Decompile time: 0.81 ms

local Parent = (script:FindFirstAncestor("DataHydration")).Parent
local UrlBase = require(Parent.UrlBuilder).UrlBase
local resolveAcpUrl = require(script.Parent.resolveAcpUrl)

return function(a1) -- Line: 8; upvalues: resolveAcpUrl (val), UrlBase (val); types: a1: string
    local sitetestNumber = resolveAcpUrl.resolveCreatorAgentAcp().sitetestNumber

    if sitetestNumber ~= nil then
        return (("https://apis.sitetest%*.robloxlabs.com%*"):format(sitetestNumber, a1))
    end

    return UrlBase.APIS .. a1
end