-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.UserList.UserList.Hooks.useFixedRowLayout
-- Decompile time: 1.55 ms

local UserList = script:FindFirstAncestor("UserList")
local Parent = UserList.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local Constants = require(UserList.Common.Constants)

return function(a1, a2)
    -- Line: 23
    -- upvalues: Foundation (val), Constants (val), React (val)
    -- types: a1: boolean, a2: boolean
    local u12 = Constants.USER_ROW_HEIGHT
        + 2 * (Foundation.Hooks.useTokens()).Padding.Medium
    local v1, u17 = React.useState(0)
    local u22 = React.useCallback(
        function(a1) -- Line: 29; upvalues: u17 (val); types: a1: userdata
            u17(a1.AbsoluteSize.Y)
        end,
        {}
    )
    local u24 = if not a2 then 0 else v1

    return React.useMemo(
        function() -- Line: 36; upvalues: a1 (val), u12 (val), u24 (val), u22 (val)
            if not a1 then
                return nil
            end

            return {
                itemSize = UDim2.new(1, 0, 0, u12),
                getItemLayout = function(a1, a2) -- Line: 42; upvalues: u12 (upval), u24 (upval); types: a1: table?, a2: number
                    return {length = u12, offset = u24 + u12 * (a2 - 1), index = a2}
                end,
                onHeaderSizeChanged = u22,
            }
        end,
        {a1, u12, u24, u22}
    )
end