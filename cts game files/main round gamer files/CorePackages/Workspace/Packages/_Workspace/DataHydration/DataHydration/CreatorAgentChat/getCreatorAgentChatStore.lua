-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.CreatorAgentChat.getCreatorAgentChatStore
-- Decompile time: 1.89 ms

local Parent = (script:FindFirstAncestor("DataHydration")).Parent
local Signals = require(Parent.Signals)
local AcpProtocol = require(script.Parent.Acp.AcpProtocol)
local createCreatorAgentChatStore = require(script.Parent.createCreatorAgentChatStore)
local debug = require(script.Parent.debug)
local getDefaultAuthHeaders = require(script.Parent.Acp.getDefaultAuthHeaders)
local resolveAcpUrl = require(script.Parent.Env.resolveAcpUrl)

require(script.Parent.types)

local wireCapDelivery = require(script.Parent.Acp.wireCapDelivery)

return Signals.createComputed(function()
    -- Line: 19
    -- upvalues: resolveAcpUrl (val), debug (val), AcpProtocol (val), createCreatorAgentChatStore (val)
    -- upvalues: getDefaultAuthHeaders (val), wireCapDelivery (val)
    local v1 = resolveAcpUrl.resolveCreatorAgentAcp()
    debug.log(
        "info",
        "creating CreatorAgentChatStore",
        {
            acpUrl = v1.url,
            gateway = v1.gateway,
            sitetestNumber = v1.sitetestNumber,
            capRtnNamespace = AcpProtocol.CapRtnNamespace,
        }
    )

    local v2 = createCreatorAgentChatStore({baseUrl = v1.url, getAuthHeaders = getDefaultAuthHeaders})
    wireCapDelivery(v2)

    return v2
end)