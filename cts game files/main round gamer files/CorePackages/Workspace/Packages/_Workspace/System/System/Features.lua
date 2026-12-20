-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.System.System.Features
-- Decompile time: 4.59 ms

local StarterGui = game:GetService("StarterGui")
local Lifecycle = require(script.Parent.Lifecycle)
local FeatureName = require(script.Parent.FeatureName)
local u15 = {}
u15.__index = u15

function u15.new(a1) -- Line: 27; upvalues: u15 (val), StarterGui (val), Lifecycle (val); types: a1: table?
    local v1 = setmetatable(
        {},
        u15
    )
    local v2 = nil
    local coreGuiType = nil

    if a1 then
        coreGuiType = a1.coreGuiType
        local v3 = a1.defaultEnabled or false

        if coreGuiType then
            v3 = StarterGui:GetCoreGuiEnabled(coreGuiType)
        end

        v2 = {defaultVisible = a1.defaultVisible or false, defaultEnabled = v3}
    end

    local u26 = Lifecycle.new(v2)
    v1.lifecycle = u26

    if coreGuiType then
        v1._coreGuiConnection = StarterGui.CoreGuiChangedSignal:Connect(function(a1, a2)
            -- Line: 51
            -- upvalues: coreGuiType (ref), u26 (val)
            if a1 == coreGuiType or a1 == Enum.CoreGuiType.All then
                u26.setEnabled(a2)
            end
        end)
    end

    return v1
end

function u15:dispose() -- Line: 61
    if self._coreGuiConnection then
        self._coreGuiConnection:Disconnect()

        self._coreGuiConnection = nil
    end

    self.lifecycle:dispose()
end

local u18 = {}

return {
    FeatureName = FeatureName,
    registerLifecycle = function(a1, a2) -- Line: 75; upvalues: u18 (val), u15 (val); types: a2: table?
        assert(not u18[a1], (("Feature \"%*\" already has a registered lifecycle"):format(a1)))

        local v1 = u15.new(a2)
        u18[a1] = v1

        return v1
    end,
    getFeature = function(a1) -- Line: 83; upvalues: u18 (val)
        return u18[a1]
    end,
    getVisibility = function(a1) -- Line: 87; upvalues: u18 (val)
        local v1 = u18[a1]

        if v1 then
            return v1.lifecycle.getVisible(false)
        end

        return false
    end,
    setVisibility = function(a1, a2) -- Line: 95; upvalues: u18 (val); types: a2: boolean
        local v1 = u18[a1]

        if v1 then
            v1.lifecycle.setVisible(a2)
        end
    end,
    toggleVisibility = function(a1) -- Line: 102; upvalues: u18 (val)
        local v1 = u18[a1]

        if v1 then
            v1.lifecycle.setVisible(not v1.lifecycle.getVisible(false))
        end
    end,
    setEnabled = function(a1, a2) -- Line: 109; upvalues: u18 (val); types: a2: boolean
        local v1 = u18[a1]

        if v1 then
            v1.lifecycle.setEnabled(a2)
        end
    end,
    onVisibilityChanged = function(a1, a2) -- Line: 116; upvalues: u18 (val); types: a2: function
        local v1 = u18[a1]

        if v1 then
            return v1.lifecycle:onVisibilityChanged(a2)
        end

        return function() -- Line: 121
        end
    end,
    onEnabledChanged = function(a1, a2) -- Line: 124; upvalues: u18 (val); types: a2: function
        local v1 = u18[a1]

        if v1 then
            return v1.lifecycle:onEnabledChanged(a2)
        end

        return function() -- Line: 129
        end
    end,
}