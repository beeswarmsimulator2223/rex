-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.VerifiedParentalConsentDialog.VerifiedParentalConsentDialog.Hooks.useScreenSize
-- Decompile time: 0.48 ms

local VerifiedParentalConsentDialog = script:FindFirstAncestor("VerifiedParentalConsentDialog")
local Parent = VerifiedParentalConsentDialog.Parent
local React = require(Parent.React)
local ScreenSizeContext = require(VerifiedParentalConsentDialog.Hooks.ScreenSizeContext)

return function() -- Line: 6; upvalues: React (val), ScreenSizeContext (val)
    return React.useContext(ScreenSizeContext)
end