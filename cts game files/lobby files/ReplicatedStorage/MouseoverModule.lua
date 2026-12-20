-- Script path: game:GetService("ReplicatedStorage").MouseoverModule
-- Decompile time: 4.91 ms

local Mouse = (game.Players.LocalPlayer or game.Players:GetPropertyChangedSignal("LocalPlayer"):Wait()):GetMouse()
local u16 = {}

local function IsInFrame(a1) -- Line: 7; upvalues: Mouse (val)
    local X = Mouse.X
    local Y = Mouse.Y

    if a1.AbsolutePosition.X < X
        and a1.AbsolutePosition.Y < Y
        and X < a1.AbsolutePosition.X + a1.AbsoluteSize.X
        and Y < a1.AbsolutePosition.Y + a1.AbsoluteSize.Y then
        return true
    end

    return false
end

local function CheckMouseExited(a1) -- Line: 17
    if not a1.MouseIsInFrame and a1.MouseWasIn then
        a1.MouseWasIn = false
        a1.LeaveEvent:Fire()
    end
end

local function CheckMouseEntered(a1) -- Line: 24
    if a1.MouseIsInFrame and not a1.MouseWasIn then
        a1.MouseWasIn = true
        a1.EnteredEvent:Fire()
    end
end

;(game:GetService("RunService")).Heartbeat:Connect(function() -- Line: 31; upvalues: u16 (val), Mouse (val)
    local UIObj, X, Y, v1

    for k, v in pairs(u16) do
        UIObj = v.UIObj
        X = Mouse.X
        Y = Mouse.Y
        v1 = if not (UIObj.AbsolutePosition.X < X) then
            false
        else
            if not (UIObj.AbsolutePosition.Y < Y) then
                false
            else
                if not (X < UIObj.AbsolutePosition.X + UIObj.AbsoluteSize.X) then
                    false
                else
                    not not (Y < UIObj.AbsolutePosition.Y + UIObj.AbsoluteSize.Y)
        v.MouseIsInFrame = v1

        if not v.MouseIsInFrame and v.MouseWasIn then
            v.MouseWasIn = false
            v.LeaveEvent:Fire()
        end
    end

    for k2, i in pairs(u16) do
        if i.MouseIsInFrame and not i.MouseWasIn then
            i.MouseWasIn = true
            i.EnteredEvent:Fire()
        end
    end
end)

return {
    MouseEnterLeaveEvent = function(a1) -- Line: 45; upvalues: u16 (val)
        if u16[a1] then
            return u16[a1].EnteredEvent.Event, u16[a1].LeaveEvent.Event
        end

        local v1 = {UIObj = a1}
        local BindableEvent = Instance.new("BindableEvent")
        local BindableEvent_2 = Instance.new("BindableEvent")
        v1.EnteredEvent = BindableEvent
        v1.LeaveEvent = BindableEvent_2
        v1.MouseWasIn = false
        u16[a1] = v1

        a1.AncestryChanged:Connect(function()
            -- Line: 58
            -- upvalues: a1 (val), BindableEvent (val), BindableEvent_2 (val), u16 (upval)
            if not a1.Parent then
                BindableEvent:Destroy()
                BindableEvent_2:Destroy()

                u16[a1] = nil
            end
        end)

        return BindableEvent.Event, BindableEvent_2.Event
    end,
}