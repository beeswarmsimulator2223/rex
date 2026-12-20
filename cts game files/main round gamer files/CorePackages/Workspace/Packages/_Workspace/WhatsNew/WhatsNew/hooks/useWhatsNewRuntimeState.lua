-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.WhatsNew.WhatsNew.hooks.useWhatsNewRuntimeState
-- Decompile time: 1.33 ms

local WhatsNew = script:FindFirstAncestor("WhatsNew")
local Parent = WhatsNew.Parent
local SignalsReact = require(Parent.SignalsReact)

require(WhatsNew.Types)

local GetWhatsNewStore = require(WhatsNew.store.GetWhatsNewStore)

return function() -- Line: 12; upvalues: GetWhatsNewStore (val), SignalsReact (val)
    return SignalsReact.useSignalState((GetWhatsNewStore()).getRuntimeStateSignal)
end