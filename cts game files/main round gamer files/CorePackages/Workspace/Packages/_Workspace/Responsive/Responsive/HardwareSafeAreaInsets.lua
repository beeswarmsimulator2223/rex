-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Responsive.Responsive.HardwareSafeAreaInsets
-- Decompile time: 59.04 ms

local CoreGui = game:GetService("CoreGui")
local UserInputService = game:GetService("UserInputService")
local Parent_2 = script.Parent.Parent
local Signal = (require(Parent_2.AppCommonLib)).Signal
local u17 = {
    [Enum.Platform.XBoxOne] = true,
    [Enum.Platform.XBox360] = true,
    [Enum.Platform.WiiU] = true,
    [Enum.Platform.PS3] = true,
    [Enum.Platform.PS4] = true,
    [Enum.Platform.PS5] = true,
    [Enum.Platform.Ouya] = true,
    [Enum.Platform.AndroidTV] = true,
}
local u34 = false
local u36 = Signal.new()
local u37 = nil
local u38 = nil
local u39 = {left = 0, top = 0, right = 0, bottom = 0}

function diffInsets(a1, a2) -- Line: 41
    local v1 = true

    if a1.top == a2.top then
        v1 = true

        if a1.bottom == a2.bottom then
            v1 = true

            if a1.left == a2.left then
                v1 = a1.right ~= a2.right
            end
        end
    end

    return v1
end

local u41 = nil

function handleSizeChange() -- Line: 46; upvalues: u39 (ref), u41 (ref), u36 (val)
    local u1 = getHardwareSafeAreaInsets()

    if diffInsets(u1, u39) then
        u39 = u1

        if u41 then
            task.cancel(u41)
        end

        u41 = task.defer(function() -- Line: 53; upvalues: u41 (upval), u36 (upval), u1 (val)
            u41 = nil
            u36:fire(u1)
        end)
    end
end

function init() -- Line: 60; upvalues: u34 (ref), u37 (ref), CoreGui (val), u38 (ref)
    if u34 then
        return
    end

    if not u37 then
        u37 = Instance.new("ScreenGui")
        u37.Name = "_FullscreenTestGui"
        u37.Parent = CoreGui
        u37.ScreenInsets = Enum.ScreenInsets.None

        ;(u37:GetPropertyChangedSignal("AbsoluteSize")):Connect(handleSizeChange)
        ;(u37:GetPropertyChangedSignal("AbsolutePosition")):Connect(handleSizeChange)
    end

    if not u38 then
        u38 = Instance.new("ScreenGui")
        u38.Name = "_DeviceTestGui"
        u38.Parent = CoreGui
        u38.ScreenInsets = Enum.ScreenInsets.DeviceSafeInsets

        ;(u38:GetPropertyChangedSignal("AbsoluteSize")):Connect(handleSizeChange)
        ;(u38:GetPropertyChangedSignal("AbsolutePosition")):Connect(handleSizeChange)
    end

    handleSizeChange()

    u34 = true
end

function getHardwareSafeAreaInsets() -- Line: 87; upvalues: u37 (ref), u38 (ref), u17 (val), UserInputService (val)
    local AbsolutePosition = u37.AbsolutePosition
    local AbsoluteSize = u37.AbsoluteSize
    local AbsolutePosition_2 = u38.AbsolutePosition
    local v1 = AbsolutePosition_2 - AbsolutePosition
    local v2 = AbsolutePosition + u37.AbsoluteSize - (AbsolutePosition_2 + u38.AbsoluteSize)

    if u17[UserInputService:GetPlatform()] then
        local v3 = AbsoluteSize * 0.05
        v1 = v1 + v3
        v2 = v2 + v3
    end

    return {
        left = math.round(v1.X),
        top = math.round(v1.Y),
        right = math.round(v2.X),
        bottom = math.round(v2.Y),
    }
end

return {
    connect = function(a1, a2) -- Line: 111; upvalues: u36 (val)
        init()
        return u36:connect(a2)
    end,
    deviceInsets = function() -- Line: 115; upvalues: u39 (ref)
        init()
        return u39
    end,
    diffInsets = diffInsets,
    hasExtraPlatformInset = function() -- Line: 120
        return false
    end,
    fullscreenGui = function() -- Line: 123; upvalues: u37 (ref)
        init()
        return u37
    end,
}