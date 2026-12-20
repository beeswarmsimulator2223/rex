-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.Core.Control.Hooks.useGuiControlState
-- Decompile time: 5.59 ms

local Parent = script.Parent.Parent.Parent.Parent
local Parent_2 = Parent.Parent
local React = require(Parent_2.React)
local useForwardRef = (require(Parent_2.ReactUtils)).useForwardRef
local ControlState = require(Parent.Core.Control.Enum.ControlState)
local ControlStateEvent = require(Parent.Core.Control.Enum.ControlStateEvent)
local createGuiControlStateTable = require(Parent.Core.Control.createGuiControlStateTable)

return function(a1, a2, a3)
    -- Line: 20
    -- upvalues: React (val), ControlState (val), createGuiControlStateTable (val), ControlStateEvent (val)
    -- upvalues: useForwardRef (val)
    -- types: a3: boolean
    local u7 = React.useRef(ControlState.Initialize)
    local u11 = React.useRef(a3)
    local u15 = React.useRef(false)
    local v1 = {a2}
    local u21 = React.useCallback(
        function(a1, a2_2) -- Line: 35; upvalues: u7 (val), a2 (val)
            u7.current = a2_2
            a2(a1, a2_2)
        end,
        v1
    )
    local u26 = React.useMemo(
        function() -- Line: 40; upvalues: createGuiControlStateTable (upval), u21 (val)
            return createGuiControlStateTable(u21)
        end,
        {}
    )
    local v2 = {u21}

    React.useEffect(
        function() -- Line: 44; upvalues: u26 (val), u21 (val)
            u26:onStateChange(u21)
        end,
        v2
    )

    v2 = {u26, u15}
    v1 = React.useCallback(
        function(a1)
            -- Line: 48
            -- upvalues: u11 (val), u26 (val), ControlStateEvent (upval), u15 (val)
            -- types: a1: userdata
            local u1 = {}

            if a1 then
                table.insert(
                    u1,
                    (a1.InputBegan:Connect(function(a1)
                        -- Line: 66
                        -- upvalues: u11 (upval), u26 (upval), ControlStateEvent (upval)
                        -- types: a1: userdata
                        if not u11.current then
                            return nil
                        end

                        if a1.UserInputType == Enum.UserInputType.MouseButton1
                            or a1.UserInputType == Enum.UserInputType.Touch
                            or a1.KeyCode == Enum.KeyCode.ButtonA
                            or a1.KeyCode == Enum.KeyCode.Return then
                            u26.events[ControlStateEvent.PrimaryPressed]()
                        end
                    end))
                )

                table.insert(
                    u1,
                    (a1.InputEnded:Connect(function(a1)
                        -- Line: 82
                        -- upvalues: u11 (upval), u26 (upval), ControlStateEvent (upval)
                        -- types: a1: userdata
                        if not u11.current then
                            return nil
                        end

                        if a1.UserInputType == Enum.UserInputType.MouseButton1 then
                            u26.events[ControlStateEvent.PrimaryReleasedHover]()
                            return
                        end

                        if a1.UserInputType == Enum.UserInputType.Touch
                            or a1.KeyCode == Enum.KeyCode.ButtonA
                            or a1.KeyCode == Enum.KeyCode.Return then
                            u26.events[ControlStateEvent.PrimaryReleased]()
                        end
                    end))
                )

                table.insert(
                    u1,
                    (a1.SelectionGained:Connect(function()
                        -- Line: 101
                        -- upvalues: u11 (upval), u26 (upval), ControlStateEvent (upval)
                        if not u11.current then
                            return nil
                        end

                        u26.events[ControlStateEvent.SelectionGained]()
                    end))
                )

                table.insert(
                    u1,
                    (a1.SelectionLost:Connect(function()
                        -- Line: 110
                        -- upvalues: u11 (upval), u26 (upval), ControlStateEvent (upval)
                        if not u11.current then
                            return nil
                        end

                        u26.events[ControlStateEvent.SelectionLost]()
                    end))
                )

                table.insert(
                    u1,
                    (a1.MouseEnter:Connect(function()
                        -- Line: 121
                        -- upvalues: u11 (upval), u15 (upval), u26 (upval), ControlStateEvent (upval)
                        if not u11.current then
                            return nil
                        end

                        u15.current = true
                        u26.events[ControlStateEvent.PointerHover]()
                    end))
                )

                table.insert(
                    u1,
                    (a1.MouseLeave:Connect(function()
                        -- Line: 131
                        -- upvalues: u11 (upval), u15 (upval), u26 (upval), ControlStateEvent (upval)
                        if not u11.current then
                            return nil
                        end

                        u15.current = false
                        u26.events[ControlStateEvent.PointerHoverEnd]()
                    end))
                )
            end

            return function() -- Line: 141; upvalues: u1 (val)
                for i, v in ipairs(u1) do
                    v:Disconnect()
                end
            end
        end,
        v2
    )
    local v3 = {a3}

    React.useEffect(
        function() -- Line: 148; upvalues: u11 (val), a3 (val)
            u11.current = a3
        end,
        v3
    )

    return (useForwardRef(a1, v1)), u26
end