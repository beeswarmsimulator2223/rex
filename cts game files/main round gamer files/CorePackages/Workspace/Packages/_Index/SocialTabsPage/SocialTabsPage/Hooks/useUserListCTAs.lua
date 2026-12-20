-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialTabsPage.SocialTabsPage.Hooks.useUserListCTAs
-- Decompile time: 1.41 ms

local Parent = script:FindFirstAncestor("SocialTabsPage").Parent
local React = require(Parent.React)
local ProfileCTAService = (require(Parent.ProfileCtaService)).ProfileCTAService

return function(a1) -- Line: 8; upvalues: React (val), ProfileCTAService (val); types: a1: table
    local v1, u5 = React.useState({})
    React.useEffect(
        function() -- Line: 11; upvalues: ProfileCTAService (upval)
            local u2 = ProfileCTAService.connectRealTimeUpdates()
            return function() -- Line: 13; upvalues: u2 (val)
                u2.Disconnect()
            end
        end,
        {}
    )

    local v2 = {a1}
    React.useEffect(
        function() -- Line: 18; upvalues: a1 (val), ProfileCTAService (upval), u5 (val)
            if #a1 == 0 then
                return
            end

            u5((ProfileCTAService.getProfileCTAs(a1)))
        end,
        v2
    )

    return v1
end