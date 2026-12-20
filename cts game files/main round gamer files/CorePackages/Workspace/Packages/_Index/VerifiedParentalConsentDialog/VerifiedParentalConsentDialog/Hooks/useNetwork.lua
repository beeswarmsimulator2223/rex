-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.VerifiedParentalConsentDialog.VerifiedParentalConsentDialog.Hooks.useNetwork
-- Decompile time: 0.67 ms

local VerifiedParentalConsentDialog = script:FindFirstAncestor("VerifiedParentalConsentDialog")
local Parent = VerifiedParentalConsentDialog.Parent
local React = require(Parent.React)
local NetworkContext = require(VerifiedParentalConsentDialog.Hooks.NetworkContext)

return function() -- Line: 7; upvalues: React (val), NetworkContext (val)
    return React.useContext(NetworkContext)
end