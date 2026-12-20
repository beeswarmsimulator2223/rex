-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CoreGuiCommon.CoreGuiCommon.Hooks.useGamepadStickScroll
-- Decompile time: 6.61 ms

local Parent = (script:FindFirstAncestor("CoreGuiCommon")).Parent
local ContextActionService = game:GetService("ContextActionService")
local RunService = game:GetService("RunService")
local React = require(Parent.React)

local function normalizeStickY(a1) -- Line: 21; types: a1: number
    local v1 = math.abs(a1)

    if v1 <= 0.2 then
        return 0
    end

    return (math.sign(a1)) * (v1 - 0.2) / 0.8
end

local function scrollByStick(a1, a2, a3) -- Line: 29; types: a1: userdata, a2: number, a3: number
    local v1
    local v2 = math.max(0, a1.AbsoluteCanvasSize.Y - a1.AbsoluteWindowSize.Y)

    if v2 == 0 then
        return
    end

    local v3 = math.abs(a2)

    if (if not (v3 <= 0.2) then (math.sign(a2)) * (v3 - 0.2) / 0.8 else 0) == 0 then
        return
    end

    a1.CanvasPosition = Vector2.new(a1.CanvasPosition.X, (math.clamp(a1.CanvasPosition.Y + a3 * -v1 * 1000, 0, v2)))
end

return function(a1)
    -- Line: 44
    -- upvalues: React (val), ContextActionService (val), RunService (val), scrollByStick (val)
    -- types: a1: table
    local useEffect = React.useEffect
    local v1 = {
        a1.actionName,
        a1.enabled,
        a1.scrollingFrameRef,
        a1.contextActionServiceOverride,
        a1.runServiceOverride,
    }

    useEffect(
        function()
            -- Line: 46
            -- upvalues: a1 (val), ContextActionService (upval), RunService (upval), scrollByStick (upval)
            if not a1.enabled then
                return
            end

            local contextActionServiceOverride = a1.contextActionServiceOverride

            if not contextActionServiceOverride then
                contextActionServiceOverride = ContextActionService
            end

            local runServiceOverride = a1.runServiceOverride or RunService
            local u8 = nil
            local actionName = a1.actionName
            local Thumbstick2 = Enum.KeyCode.Thumbstick2

            contextActionServiceOverride:BindCoreAction(
                actionName,
                function(a1, a2, a3) -- Line: 55; upvalues: u8 (ref)
                    if a2 == Enum.UserInputState.Change then
                        u8 = a3
                    elseif a2 == Enum.UserInputState.End then
                        u8 = nil
                    end

                    return Enum.ContextActionResult.Sink
                end,
                false,
                Thumbstick2
            )

            local u24 = runServiceOverride.RenderStepped:Connect(function(a1_2)
                -- Line: 64
                -- upvalues: a1 (upval), u8 (ref), scrollByStick (upval)
                local current = a1.scrollingFrameRef.current

                if u8 ~= nil and current ~= nil then
                    scrollByStick(current, u8.Position.Y, a1_2)
                end
            end)

            return function() -- Line: 71; upvalues: contextActionServiceOverride (val), a1 (upval), u24 (val)
                contextActionServiceOverride:UnbindCoreAction(a1.actionName)
                u24:Disconnect()
            end
        end,
        v1
    )
end