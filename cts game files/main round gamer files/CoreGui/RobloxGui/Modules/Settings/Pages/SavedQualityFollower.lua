-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Settings.Pages.SavedQualityFollower
-- Decompile time: 1.41 ms

local u0 = {}
u0.__index = u0

function u0.new(a1, a2) -- Line: 9; upvalues: u0 (val)
    return (setmetatable(
        {_isShowing = false, _showCount = 0, _enabler = a1, _slider = a2},
        u0
    ))
end

function u0.isShowing(a1) -- Line: 18
    return a1._isShowing
end

function u0.show(a1, a2) -- Line: 22; types: a1: table, a2: userdata
    local v1
    local v2 = if not (a2 == Enum.SavedQualitySetting.Automatic) then 2 else 1
    local v3 = a1._enabler:GetSelectedIndex() ~= v2
    local v4 = not v1 and (a1._slider:GetValue()) ~= a2.Value

    if not v3 and not v4 then
        return
    end

    a1._isShowing = true
    a1._showCount = a1._showCount + 1
    local _showCount = a1._showCount

    if v3 then
        a1._enabler:SetSelectionIndex(v2)
    end

    if v4 then
        a1._slider:SetValue(a2.Value)
    end

    task.defer(function() -- Line: 42; upvalues: a1 (val), _showCount (val)
        if a1._showCount == _showCount then
            a1._isShowing = false
        end
    end)
end

return u0