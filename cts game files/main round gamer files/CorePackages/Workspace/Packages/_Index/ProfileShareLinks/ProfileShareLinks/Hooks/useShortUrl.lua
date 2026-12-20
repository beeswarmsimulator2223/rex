-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ProfileShareLinks.ProfileShareLinks.Hooks.useShortUrl
-- Decompile time: 1.05 ms

local ProfileShareLinks = script:FindFirstAncestor("ProfileShareLinks")
local Parent = ProfileShareLinks.Parent
local useSelector = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local Constants = require(ProfileShareLinks.Common.Constants)
local getDeepValue = require(ProfileShareLinks.Common.getDeepValue)

return function() -- Line: 9; upvalues: useSelector (val), getDeepValue (val), Constants (val)
    return useSelector(function(a1) -- Line: 10; upvalues: getDeepValue (upval), Constants (upval)
        return getDeepValue(a1, (("%*.ProfileShareLinks.shortUrl"):format(Constants.RODUX_KEY)))
    end)
end