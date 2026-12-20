-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatUIPrimitives.ChatUIPrimitives.Hooks.useInputBarTabNavigation
-- Decompile time: 5.24 ms

local UserInputService = game:GetService("UserInputService")
local ChatUIPrimitives = script:FindFirstAncestor("ChatUIPrimitives")
local Parent = ChatUIPrimitives.Parent
local React = require(Parent.React)
local chatTabNavigationSignal = require(ChatUIPrimitives.chatTabNavigationSignal)

local function withoutTabs(a1) -- Line: 21; types: a1: string
    return (string.gsub(a1, "\t", ""))
end

local function stripTabs(a1) -- Line: 25; types: a1: userdata
    local Text = a1.Text
    local v1 = string.gsub(Text, "\t", "")

    if v1 == Text then
        return
    end

    local CursorPosition = a1.CursorPosition
    a1.Text = v1

    if CursorPosition > 0 then
        local v2
        _, v2 = string.gsub(string.sub(Text, 1, CursorPosition - 1), "\t", "")
        a1.CursorPosition = CursorPosition - v2
    end
end

return function(a1, a2)
    -- Line: 41
    -- upvalues: UserInputService (val), React (val), chatTabNavigationSignal (val)
    -- types: a1: table, a2: userdata?
    local u3 = a2

    if not u3 then
        u3 = UserInputService
    end

    local v1 = {a1, u3}
    React.useEffect(
        function() -- Line: 44; upvalues: u3 (val), a1 (val), chatTabNavigationSignal (upval)
            local u0 = nil
            local u1 = nil

            local function watch(a1) -- Line: 50; upvalues: u0 (ref), u1 (ref); types: a1: userdata
                if u0 == a1 then
                    return
                end

                if u1 then
                    u1:Disconnect()
                end

                u0 = a1
                u1 = (a1:GetPropertyChangedSignal("Text")):Connect(function() -- Line: 58; upvalues: a1 (val)
                    local Text = a1.Text
                    local v1 = string.gsub(Text, "\t", "")

                    if v1 == Text then
                        return
                    end

                    local CursorPosition = a1.CursorPosition
                    a1.Text = v1

                    if CursorPosition > 0 then
                        local v2
                        _, v2 = string.gsub(string.sub(Text, 1, CursorPosition - 1), "\t", "")
                        a1.CursorPosition = CursorPosition - v2
                    end
                end)
            end

            local u8 = u3.InputBegan:connect(function(a1_2)
                -- Line: 65
                -- upvalues: a1 (upval), u0 (ref), u1 (ref), chatTabNavigationSignal (upval)
                -- types: a1_2: userdata
                if a1_2.UserInputType ~= Enum.UserInputType.Keyboard
                    or a1_2.KeyCode ~= Enum.KeyCode.Tab then
                    return
                end

                local current = a1.current

                if current ~= nil and current:IsFocused() then
                    if u0 ~= current then
                        if u1 then
                            u1:Disconnect()
                        end

                        u0 = current
                        u1 = (current:GetPropertyChangedSignal("Text")):Connect(function()
                            -- Line: 58
                            -- upvalues: current (val)
                            local Text = current.Text
                            local v1 = string.gsub(Text, "\t", "")

                            if v1 == Text then
                                return
                            end

                            local CursorPosition = current.CursorPosition
                            current.Text = v1

                            if CursorPosition > 0 then
                                local v2
                                _, v2 = string.gsub(string.sub(Text, 1, CursorPosition - 1), "\t", "")
                                current.CursorPosition = CursorPosition - v2
                            end
                        end)
                    end

                    local v1 = string.gsub(current.Text, "\t", "") == ""
                    local Text_2 = current.Text
                    local v2 = string.gsub(Text_2, "\t", "")

                    if v2 ~= Text_2 then
                        local CursorPosition = current.CursorPosition
                        current.Text = v2

                        if CursorPosition > 0 then
                            local v3
                            _, v3 = string.gsub(string.sub(Text_2, 1, CursorPosition - 1), "\t", "")
                            current.CursorPosition = CursorPosition - v3
                        end
                    end

                    if v1 then
                        chatTabNavigationSignal:fire(if not (a1_2:IsModifierKeyDown(Enum.ModifierKey.Shift)) then 1 else -1)
                    end
                end
            end)

            return function() -- Line: 85; upvalues: u8 (val), u1 (ref)
                u8:Disconnect()

                if u1 then
                    u1:Disconnect()
                end
            end
        end,
        v1
    )
end