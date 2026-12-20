-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ProfileQRCode.ProfileQRCode.Rodux.useShareLinkId
-- Decompile time: 0.75 ms

local ProfileQRCode = script:FindFirstAncestor("ProfileQRCode")
local Parent = ProfileQRCode.Parent
local getDeepValue = require(Parent.LuaSocialLibrariesDeps).SocialLibraries.config({}).Dictionary.getDeepValue
local useSelector = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local Constants = require(ProfileQRCode.Common.Constants)

return function() -- Line: 9; upvalues: useSelector (val), getDeepValue (val), Constants (val)
    return useSelector(function(a1) -- Line: 10; upvalues: getDeepValue (upval), Constants (upval)
        return getDeepValue(a1, Constants.RODUX_KEY .. ".ShareUrl.linkId")
    end)
end