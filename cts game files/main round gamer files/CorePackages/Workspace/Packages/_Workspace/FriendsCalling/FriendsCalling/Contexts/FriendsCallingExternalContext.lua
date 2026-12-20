-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.FriendsCalling.FriendsCalling.Contexts.FriendsCallingExternalContext
-- Decompile time: 0.81 ms

local Parent = (script:FindFirstAncestor("FriendsCalling")).Parent
local React = require(Parent.React)
local u12 = React.createContext({
    tryMuteExperienceVoice = function() -- Line: 17
    end,
})

return {
    Context = u12,
    useFriendsCallingExternal = function() -- Line: 21; upvalues: React (val), u12 (val)
        return React.useContext(u12)
    end,
}