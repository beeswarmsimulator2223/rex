-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SocialCommon.SocialCommon.Hooks.useIsTouchDown
-- Decompile time: 1.94 ms

local Parent_2 = script.Parent.Parent
local Parent = Parent_2.Parent
local ReactUtils = require(Parent.ReactUtils)
local UserInputService = game:GetService("UserInputService")
local React = require(Parent.React)
local useEventConnection = ReactUtils.useEventConnection
local InputUtilities = require(Parent_2.Utils.InputUtilities)

return function()
    -- Line: 13
    -- upvalues: React (val), InputUtilities (val), useEventConnection (val), UserInputService (val)
    local v1, u4 = React.useState(false)
    local v2 = {u4}
    local v3 = React.useCallback(
        function(a1) -- Line: 16; upvalues: InputUtilities (upval), u4 (val); types: a1: userdata
            if InputUtilities.isTouchInput(a1) then
                u4(true)
            end
        end,
        v2
    )
    local v4 = {u4}
    local v5 = React.useCallback(
        function(a1) -- Line: 22; upvalues: InputUtilities (upval), u4 (val); types: a1: userdata
            if InputUtilities.isTouchInput(a1) then
                u4(false)
            end
        end,
        v4
    )

    useEventConnection(UserInputService.InputBegan, v3)
    useEventConnection(UserInputService.InputEnded, v5)

    return v1
end