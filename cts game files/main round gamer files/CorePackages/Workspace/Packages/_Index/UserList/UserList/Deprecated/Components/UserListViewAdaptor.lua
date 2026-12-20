-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.UserList.UserList.Deprecated.Components.UserListViewAdaptor
-- Decompile time: 2.62 ms

local UserList = script:FindFirstAncestor("UserList")
local Parent = UserList.Parent
local React = require(Parent.React)
local UserListPeekView = require(script.Parent.UserListPeekView)
local AppFormFactor = (require(UserList.Common.Enums)).AppFormFactor
local View = (require(Parent.Foundation)).View
local useListFormFactor = require(UserList.Hooks.useListFormFactor)

require(UserList.Common.Types)

local u31 = {}
u31.position = UDim2.fromScale(0, 0)
u31.size = UDim2.fromScale(1, 1)
u31.anchorPoint = Vector2.new(0, 0)

return function(a1)
    -- Line: 28
    -- upvalues: useListFormFactor (val), AppFormFactor (val), React (val), u31 (val), View (val)
    -- upvalues: UserListPeekView (val)
    -- types: a1: table
    local v1
    local v2 = useListFormFactor()
    local u13 = not (v2.formFactor == AppFormFactor.Compact)

    if u13 then
        u13 = a1.wideModePeekViewLayout ~= nil
    end

    local useMemo = React.useMemo
    local v3 = {v2.formFactor, a1.wideModePeekViewLayout}
    local v4 = useMemo(
        function() -- Line: 32; upvalues: u13 (val), a1 (val), u31 (upval)
            if u13 then
                return a1.wideModePeekViewLayout
            end

            return u31
        end,
        v3
    )

    if not v1 and not u13 then
        return nil
    end

    return React.createElement(
        View,
        {Size = v4.size, Position = v4.position, AnchorPoint = v4.anchorPoint},
        {
            UserListPeekView = React.createElement(
                UserListPeekView,
                {
                    users = a1.users,
                    title = a1.title,
                    onLoadMore = a1.onLoadMore,
                    onUserSelected = a1.onUserSelected,
                    hasMore = a1.hasMore,
                }
            ),
        }
    )
end