-- Script path: game:GetService("CorePackages").Packages._Index.MomentsCommon.MomentsCommon.Utils.HardwareSafeAreaInsets
-- Decompile time: 4.06 ms

local Players = game:GetService("Players")
local MomentsCommon = script:FindFirstAncestor("MomentsCommon")
local Signal = require(MomentsCommon.Utils.Signal)
local LocalPlayer = Players.LocalPlayer
local u15 = false
local u17 = Signal.new()
local u18 = nil
local u19 = nil
local u20 = {left = 0, top = 0, right = 0, bottom = 0}

function diffInsets(a1, a2) -- Line: 27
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

function getHardwareSafeAreaInsets() -- Line: 31; upvalues: u18 (ref), u19 (ref)
    local AbsolutePosition = u18.AbsolutePosition
    local AbsolutePosition_2 = u19.AbsolutePosition
    local v1 = AbsolutePosition_2 - AbsolutePosition
    local v2 = AbsolutePosition + u18.AbsoluteSize - (AbsolutePosition_2 + u19.AbsoluteSize)

    return {
        left = math.round(v1.X),
        top = math.round(v1.Y),
        right = math.round(v2.X),
        bottom = math.round(v2.Y),
    }
end

local u23 = nil

function handleSizeChange() -- Line: 48; upvalues: u20 (ref), u23 (ref), u17 (val)
    local u1 = getHardwareSafeAreaInsets()

    if diffInsets(u1, u20) then
        u20 = u1

        if u23 then
            task.cancel(u23)
        end

        u23 = task.defer(function() -- Line: 55; upvalues: u23 (upval), u17 (upval), u1 (val)
            u23 = nil
            u17:fire(u1)
        end)
    end
end

function init() -- Line: 62; upvalues: u15 (ref), u18 (ref), LocalPlayer (val), u19 (ref)
    if u15 then
        return
    end

    if not u18 then
        u18 = Instance.new("ScreenGui")
        u18.Name = "_FullscreenTestGui"
        u18.Parent = LocalPlayer.PlayerGui
        u18.ScreenInsets = Enum.ScreenInsets.None

        ;(u18:GetPropertyChangedSignal("AbsoluteSize")):Connect(handleSizeChange)
        ;(u18:GetPropertyChangedSignal("AbsolutePosition")):Connect(handleSizeChange)
    end

    if not u19 then
        u19 = Instance.new("ScreenGui")
        u19.Name = "_DeviceTestGui"
        u19.Parent = LocalPlayer.PlayerGui
        u19.ScreenInsets = Enum.ScreenInsets.DeviceSafeInsets

        ;(u19:GetPropertyChangedSignal("AbsoluteSize")):Connect(handleSizeChange)
        ;(u19:GetPropertyChangedSignal("AbsolutePosition")):Connect(handleSizeChange)
    end

    handleSizeChange()

    u15 = true
end

return {
    connect = function(a1, a2) -- Line: 90; upvalues: u17 (val)
        init()
        return u17:connect(a2)
    end,
    deviceInsets = function() -- Line: 94; upvalues: u20 (ref)
        init()
        return u20
    end,
    diffInsets = diffInsets,
    fullscreenGui = function() -- Line: 99; upvalues: u18 (ref)
        init()
        return u18
    end,
}