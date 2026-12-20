-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCommon.MomentsCommon.Hooks.useStatusBarHeight
-- Decompile time: 3.05 ms

local UserInputService = game:GetService("UserInputService")
local Parent = script:FindFirstAncestor("MomentsCommon").Parent
local React = require(Parent.React)
local shouldUseDeviceSafeInsets = require(Parent.Display).shouldUseDeviceSafeInsets

local function readStatusBarHeight() -- Line: 33; upvalues: shouldUseDeviceSafeInsets (val), UserInputService (val)
    if shouldUseDeviceSafeInsets then
        return 0
    end

    local StatusBarSize = UserInputService.StatusBarSize

    if StatusBarSize then
        return StatusBarSize.Y
    end

    return 0
end

return function() -- Line: 41; upvalues: React (val), shouldUseDeviceSafeInsets (val), UserInputService (val)
    local v1, u4 = React.useState(function()
        -- Line: 42
        -- upvalues: shouldUseDeviceSafeInsets (upval), UserInputService (upval)
        if shouldUseDeviceSafeInsets then
            return 0
        end

        local StatusBarSize = UserInputService.StatusBarSize

        if StatusBarSize then
            return StatusBarSize.Y
        end

        return 0
    end)
    React.useEffect(
        function() -- Line: 46; upvalues: u4 (val), shouldUseDeviceSafeInsets (upval), UserInputService (upval)
            local Y
            local v1 = u4

            if not shouldUseDeviceSafeInsets then
                local StatusBarSize = UserInputService.StatusBarSize
                Y = if not StatusBarSize then 0 else StatusBarSize.Y
            else
                Y = 0
            end

            v1(Y)

            local u18 = (UserInputService:GetPropertyChangedSignal("StatusBarSize")):Connect(function()
                -- Line: 51
                -- upvalues: u4 (upval), shouldUseDeviceSafeInsets (upval), UserInputService (upval)
                local Y
                local v1 = u4

                if not shouldUseDeviceSafeInsets then
                    local StatusBarSize = UserInputService.StatusBarSize
                    Y = if not StatusBarSize then 0 else StatusBarSize.Y
                else
                    Y = 0
                end

                v1(Y)
            end)

            return function() -- Line: 55; upvalues: u18 (val)
                u18:Disconnect()
            end
        end,
        {}
    )

    return v1
end