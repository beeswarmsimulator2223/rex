-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.ChatInput.UI.ChatInputBar.useLongPress
-- Decompile time: 5.56 ms

local UserInputService = game:GetService("UserInputService")
local Parent = (script:FindFirstAncestor("ExpChat")).Parent
local React = require(Parent.React)

local function isPointerInput(a1) -- Line: 22; types: a1: userdata
    local v1 = true

    if a1.UserInputType ~= Enum.UserInputType.MouseButton1 then
        v1 = a1.UserInputType == Enum.UserInputType.Touch
    end

    return v1
end

local function isGamepadActivation(a1) -- Line: 26; types: a1: userdata
    return a1.KeyCode == Enum.KeyCode.ButtonA
end

local function isGestureInput(a1) -- Line: 33; upvalues: UserInputService (val); types: a1: userdata
    local v1 = true

    if a1.UserInputType ~= Enum.UserInputType.MouseButton1 then
        v1 = a1.UserInputType == Enum.UserInputType.Touch
    end

    if v1 then
        return true
    end

    if UserInputService.GamepadEnabled and a1.KeyCode == Enum.KeyCode.ButtonA then
        return true
    end

    return false
end

return function(a1) -- Line: 53; upvalues: React (val), UserInputService (val); types: a1: table
    local onLongPress = a1.onLongPress
    local onTap = a1.onTap
    local u4 = a1.thresholdSeconds or 0.5
    local u8 = React.useRef(nil)
    local u12 = React.useRef(false)

    React.useEffect(
        function() -- Line: 67; upvalues: u8 (val)
            return function() -- Line: 68; upvalues: u8 (upval)
                local current = u8.current

                if current ~= nil then
                    pcall(task.cancel, current)

                    u8.current = nil
                end
            end
        end,
        {}
    )

    local v1 = {onTap}
    local v2 = React.useCallback(
        function() -- Line: 77; upvalues: u12 (val), onTap (val)
            if u12.current then
                u12.current = false
                return
            end

            if onTap ~= nil then
                onTap()
            end
        end,
        v1
    )
    local v3 = {onLongPress, u4}
    local v4 = React.useCallback(
        function(a1, a2)
            -- Line: 87
            -- upvalues: onLongPress (val), UserInputService (upval), u8 (val), u12 (val), u4 (val)
            -- types: a2: userdata
            if onLongPress ~= nil then
                local v1 = true

                if a2.UserInputType ~= Enum.UserInputType.MouseButton1 then
                    v1 = a2.UserInputType == Enum.UserInputType.Touch
                end

                if if v1 then
                    true
                else
                    if not UserInputService.GamepadEnabled then
                        false
                    else
                        not not (a2.KeyCode == Enum.KeyCode.ButtonA) then
                    local current = u8.current

                    if current ~= nil then
                        pcall(task.cancel, current)

                        u8.current = nil
                    end

                    u12.current = false
                    u8.current = task.delay(
                        u4,
                        function() -- Line: 100; upvalues: u8 (upval), u12 (upval), onLongPress (upval)
                            u8.current = nil
                            u12.current = true

                            if onLongPress ~= nil then
                                onLongPress()
                            end
                        end
                    )
                end
            end
        end,
        v3
    )
    local v5 = {onLongPress}
    v1 = React.useCallback(
        function(a1, a2)
            -- Line: 109
            -- upvalues: onLongPress (val), UserInputService (upval), u8 (val)
            -- types: a2: userdata
            if onLongPress ~= nil then
                local v1 = true

                if a2.UserInputType ~= Enum.UserInputType.MouseButton1 then
                    v1 = a2.UserInputType == Enum.UserInputType.Touch
                end

                if if v1 then
                    true
                else
                    if not UserInputService.GamepadEnabled then
                        false
                    else
                        not not (a2.KeyCode == Enum.KeyCode.ButtonA) then
                    local current = u8.current

                    if current ~= nil then
                        pcall(task.cancel, current)

                        u8.current = nil
                    end
                end
            end
        end,
        v5
    )

    if onLongPress == nil then
        return nil
    end

    return {
        [React.Event.Activated] = v2,
        [React.Event.InputBegan] = v4,
        [React.Event.InputEnded] = v1,
    }
end