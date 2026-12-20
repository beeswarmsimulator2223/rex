-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.InspectAvatar.SlideIn.useInspectAvatarHeroRegistration
-- Decompile time: 3.63 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local React = require(Parent.React)

require(Parent.EditProfileBackground)

local GetInspectAvatarHeroStore = require(ProfilePlatform.Stores.GetInspectAvatarHeroStore)

return function(a1) -- Line: 12; upvalues: React (val), GetInspectAvatarHeroStore (val); types: a1: string
    local u4 = React.useRef(nil)
    local u8 = React.useRef(a1)
    u8.current = a1
    local v1 = {a1}
    local v2 = React.useCallback(
        function(a1_2) -- Line: 18; upvalues: u8 (val), a1 (val), u4 (val), GetInspectAvatarHeroStore (upval)
            if u8.current ~= a1 then
                return
            end

            u4.current = {userId = a1, scene = a1_2}
            GetInspectAvatarHeroStore(false).setScene(a1, a1_2)
        end,
        v1
    )
    local v3 = {a1}

    React.useEffect(
        function() -- Line: 26; upvalues: u4 (val), a1 (val), GetInspectAvatarHeroStore (upval)
            return function() -- Line: 27; upvalues: u4 (upval), a1 (upval), GetInspectAvatarHeroStore (upval)
                local current = u4.current

                if current and current.userId == a1 then
                    GetInspectAvatarHeroStore(false).clearScene(a1, current.scene)

                    u4.current = nil
                end
            end
        end,
        v3
    )

    return v2
end