-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PlayerList.PlayerList.Common.testHelpers.clickGuiObject
-- Decompile time: 2.79 ms

local VirtualInputManager = game:GetService("VirtualInputManager")
return function(a1) -- Line: 7; upvalues: VirtualInputManager (val); types: a1: userdata
    local v1 = a1:FindFirstAncestorOfClass("ScreenGui")
    local ScreenGui = if not v1 then Instance.new("ScreenGui") else v1
    local v2 = v1 == nil
    local v3 = nil

    if v2 then
        ScreenGui.Parent = game:GetService("CoreGui")
        local Parent = a1

        while Parent.Parent ~= nil do
            if Parent.Parent.Parent == game then
                break
            end

            Parent = Parent.Parent
        end

        v3 = Parent
        Parent.Parent = ScreenGui
    end

    VirtualInputManager:WaitForInputEventsProcessed()

    local AbsolutePosition = a1.AbsolutePosition
    local AbsoluteSize = a1.AbsoluteSize
    local v4 = AbsolutePosition.X + AbsoluteSize.X / 2
    local v5 = AbsolutePosition.Y + AbsoluteSize.Y / 2
    local u51 = false
    local v6 = a1.Activated:Connect(function() -- Line: 30; upvalues: u51 (ref)
        u51 = true
    end)

    VirtualInputManager:SendMouseButtonEvent(v4, v5, 0, true, nil, 1)
    VirtualInputManager:SendMouseButtonEvent(v4, v5, 0, false, nil, 1)
    VirtualInputManager:WaitForInputEventsProcessed()

    if not u51 then
        VirtualInputManager:SendTouchEvent(1, 0, v4, v5)
        VirtualInputManager:SendTouchEvent(1, 2, v4, v5)
        VirtualInputManager:WaitForInputEventsProcessed()
    end

    v6:Disconnect()

    if v2 then
        if v3 then
            v3.Parent = nil
        end

        ScreenGui:Destroy()
    end
end