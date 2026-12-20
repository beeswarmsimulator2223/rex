-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ProfileShareLinks.ProfileShareLinks.Hooks.useGetOrGenerateLinkUrl
-- Decompile time: 0.66 ms

local ProfileShareLinks = script:FindFirstAncestor("ProfileShareLinks")
local Parent = ProfileShareLinks.Parent
local React = require(Parent.React)
local useDispatch = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local Networking = require(ProfileShareLinks.Networking.Networking)

return function() -- Line: 12; upvalues: useDispatch (val), React (val), Networking (val)
    local u1 = useDispatch()
    return (React.useCallback(
        function() -- Line: 15; upvalues: u1 (val), Networking (upval)
            return u1(
                Networking.ShareLinksNetworking.GetOrGenerateLink.API({linkType = "Profile"})
            ):catch(function() -- Line: 17
            end)
        end,
        {u1}
    ))
end