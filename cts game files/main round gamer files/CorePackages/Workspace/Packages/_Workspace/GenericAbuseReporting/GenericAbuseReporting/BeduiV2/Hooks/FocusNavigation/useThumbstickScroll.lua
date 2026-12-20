-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericAbuseReporting.GenericAbuseReporting.BeduiV2.Hooks.FocusNavigation.useThumbstickScroll
-- Decompile time: 2.38 ms

local GuiService = game:GetService("GuiService")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Parent = (script:FindFirstAncestor("GenericAbuseReporting")).Parent
local React = require(Parent.React)
local scrollFrameUtils = require(script.Parent.scrollFrameUtils)

return function(a1)
    -- Line: 22
    -- upvalues: React (val), RunService (val), GuiService (val), scrollFrameUtils (val), UserInputService (val)
    -- types: a1: table
    local useEffect = React.useEffect
    local v1 = {a1.enabled, a1.containerRef}

    useEffect(
        function()
            -- Line: 23
            -- upvalues: a1 (val), RunService (upval), GuiService (upval), scrollFrameUtils (upval)
            -- upvalues: UserInputService (upval)
            if not a1.enabled then
                return
            end

            local u2 = nil
            local u8 = RunService.Heartbeat:Connect(function(a1_2)
                -- Line: 30
                -- upvalues: u2 (ref), a1 (upval), GuiService (upval), scrollFrameUtils (upval)
                if u2 ~= nil and u2.KeyCode == Enum.KeyCode.Thumbstick2 then
                    local current = a1.containerRef.current

                    if current == nil then
                        return
                    end

                    local SelectedCoreObject = GuiService.SelectedCoreObject
                    local v1 = scrollFrameUtils.resolveScrollTarget(SelectedCoreObject, current)

                    if v1 == nil then
                        return
                    end

                    scrollFrameUtils.scrollByAnalogInput(v1, u2, a1_2)
                end
            end)
            local u14 = UserInputService.InputChanged:Connect(function(a1, a2) -- Line: 50; upvalues: u2 (ref)
                if a1.KeyCode ~= Enum.KeyCode.Thumbstick2 then
                    return
                end

                if a1.UserInputState == Enum.UserInputState.Change then
                    u2 = a1
                    return
                end

                if a1.UserInputState == Enum.UserInputState.End then
                    u2 = nil
                end
            end)

            return function() -- Line: 62; upvalues: u8 (val), u14 (val)
                u8:Disconnect()
                u14:Disconnect()
            end
        end,
        v1
    )
end