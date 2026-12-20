-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.FocusNavigationUtils.FocusNavigationUtils.useFocusOnMount
-- Decompile time: 4.03 ms

local CoreGui = game:GetService("CoreGui")
local Parent = script:FindFirstAncestor("FocusNavigationUtils").Parent
local React = require(Parent.React)
local useFocusGuiObject = (require(Parent.ReactFocusNavigation)).useFocusGuiObject
local Responsive = require(Parent.Responsive)
local useIsSpatial = Responsive.useIsSpatial
local usePreferredInput = Responsive.usePreferredInput
local Input = Responsive.Input
local useDescendantHasFocus = require(script.Parent.useDescendantHasFocus)

return function(a1, a2)
    -- Line: 30
    -- upvalues: useFocusGuiObject (val), React (val), usePreferredInput (val), Input (val), useIsSpatial (val)
    -- upvalues: CoreGui (val), useDescendantHasFocus (val)
    -- types: a2: boolean?
    local u3 = if a2 ~= nil then a2 else true
    local u5 = useFocusGuiObject()
    local u9, u10 = React.useState(nil)
    local v1 = {a1}
    local v2 = React.useCallback(
        function(a1_2) -- Line: 38; upvalues: a1 (val), u10 (val); types: a1_2: userdata?
            if a1 then
                if type(a1) == "function" then
                    a1(a1_2)
                elseif type(a1) == "table" then
                    a1.current = a1_2
                end
            end

            if a1_2 == nil then
                u10(nil)
                return
            end

            if not a1_2:IsA("GuiObject") then
                warn("useFocusOnMount: ref is not a GuiObject")
                return
            end

            u10(a1_2)
        end,
        v1
    )
    local u23 = usePreferredInput() == Input.Directional
    local u25 = useIsSpatial()
    local v3 = {u23, u25, u5}
    local u35 = React.useCallback(
        function(a1) -- Line: 61; upvalues: CoreGui (upval), u23 (val), u25 (val), u5 (val)
            if not a1:IsDescendantOf(CoreGui) then
                return
            end

            if u23 and not u25 then
                u5(a1)
            end
        end,
        v3
    )
    local u39 = React.useRef(false)
    local u43 = React.useRef(false)
    local u47 = useDescendantHasFocus(u9)
    local u51 = React.useRef(nil)
    local v4 = {u9, u3, u35, u47}

    React.useEffect(
        function() -- Line: 75; upvalues: u9 (val), u39 (val), u43 (val), u35 (val), u3 (val), u47 (val), u51 (val)
            if not u9 then
                u39.current = false
                u43.current = false

                return
            end

            if not u39.current then
                u35(u9)

                u39.current = true
            end

            if u3 and not u43.current and u47 then
                u43.current = true
            end

            local u27 = if not u3 or u43.current then
                nil
            else
                u9.DescendantAdded:Connect(function(a1) -- Line: 98; upvalues: u51 (upval), u35 (upval), u9 (upval)
                    if not u51.current and a1:IsA("GuiObject") and a1.Selectable then
                        u51.current = task.delay(
                            0.1,
                            function() -- Line: 100; upvalues: u35 (upval), u9 (upval), u51 (upval)
                                u35(u9)

                                u51.current = nil
                            end
                        )
                    end
                end)

            return function() -- Line: 107; upvalues: u27 (val), u51 (upval)
                if u27 then
                    u27:Disconnect()
                end

                if u51.current then
                    task.cancel(u51.current)

                    u51.current = nil
                end
            end
        end,
        v4
    )

    return v2
end