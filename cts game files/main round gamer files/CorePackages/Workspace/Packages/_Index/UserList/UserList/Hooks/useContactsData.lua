-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.UserList.UserList.Hooks.useContactsData
-- Decompile time: 1.18 ms

local UserList = script:FindFirstAncestor("UserList")
local Parent = UserList.Parent
local React = require(Parent.React)
local ContactsContext = require(UserList.Context.ContactsContext)

require(UserList.Common.Types)

return function(a1) -- Line: 16; upvalues: React (val), ContactsContext (val); types: a1: string
    local u6 = React.useContext(ContactsContext).contacts[a1]
    return React.useMemo(
        function() -- Line: 20; upvalues: u6 (val)
            if u6 == nil then
                return nil
            end

            return {
                isLoading = u6.isLoading or false,
                name = u6.name or "",
                avatarThumbnailUrl = u6.avatarThumbnailUrl or "",
            }
        end,
        {a1, u6}
    )
end