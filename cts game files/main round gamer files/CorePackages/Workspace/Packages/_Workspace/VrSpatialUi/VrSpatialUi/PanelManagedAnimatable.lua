-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VrSpatialUi.VrSpatialUi.PanelManagedAnimatable
-- Decompile time: 8.12 ms

local Parent = script:FindFirstAncestor("VrSpatialUi").Parent
local Otter = require(Parent.Otter)

require(Parent.Observable)

local function u12() -- Line: 8
end

local u13 = {Default = {dampingRatio = 1, frequency = 4.5}, Slower = {dampingRatio = 1, frequency = 0.66}}
local u16 = {}
u16.__index = u16

function u16:checkIfAnimateNeeded(a2) -- Line: 36; types: a2: number
    if a2 == self._currentGoal then
        return false
    end

    return true
end

function u16.hideAndBlockAnimationUntilLookBackAgain(a1) -- Line: 43
    a1._ignoreAnimateShow = true
    a1:animateHideIfNeeded(true)
end

function u16:animateHideIfNeeded(a2) -- Line: 48; upvalues: u12 (val), u13 (val); types: a2: boolean
    if not a2 then
        self._ignoreAnimateShow = false
    end

    if not self:checkIfAnimateNeeded(1) then
        return
    end

    if self._pendingHideAnimation and self._pendingHideAnimation ~= u12 then
        return
    end

    self._currentGoal = 1
    self:animateToGoal(self._currentGoal, u13.Slower)
end

function u16.animateShowIfNeeded(a1) -- Line: 59; upvalues: u13 (val), u12 (val)
    if a1:checkIfAnimateNeeded(0) and not a1._ignoreAnimateShow then
        a1:cancelPendingTaskIfNeeded()

        a1._currentGoal = 0
        a1:animateToGoal(a1._currentGoal, u13.Default)

        local _pendingHideAnimation = nil

        function a1._pendingHideAnimation()
            -- Line: 68
            -- upvalues: a1 (val), _pendingHideAnimation (ref), u12 (upval), u13 (upval)
            if a1._pendingHideAnimation == _pendingHideAnimation then
                a1._pendingHideAnimation = u12
                a1:animateToGoal(1, u13.Slower)
            end
        end

        _pendingHideAnimation = a1._pendingHideAnimation

        task.delay(3, a1._pendingHideAnimation)
    end
end

function u16:animateToGoal(a2, a3) -- Line: 78; upvalues: Otter (val)
    self._fadeTransparencyMotor:stop()
    self._fadeTransparencyMotor:setGoal((Otter.spring(a2, a3)))
end

function u16.isTargetVisible(a1) -- Line: 83
    return a1._targetInstance.GroupTransparency == 0
end

function u16.reset(a1) -- Line: 87
    a1._fadeTransparencyMotor:stop()
    a1:cancelPendingTaskIfNeeded()

    a1._ignoreAnimateShow = false
    a1._currentGoal = -1
    a1._targetInstance.GroupTransparency = 0

    a1._visibilityObservable:set(true)
end

function u16:cancelPendingTaskIfNeeded() -- Line: 96; upvalues: u12 (val)
    self._pendingHideAnimation = u12
end

function u16.create(a1, a2, a3)
    -- Line: 100
    -- upvalues: Otter (val), u12 (val), u16 (val)
    -- types: a1: userdata, a3: boolean?
    local u3 = nil

    for i, v in ipairs(a1:GetDescendants()) do
        if v.Name == "AnimatablePanelManagedContent" then
            u3 = v
            break
        end
    end

    if u3 == nil then
        return nil
    end

    if a3 then
        u3.GroupTransparency = 1
    end

    a2:set(u3.GroupTransparency == 0)

    local v1 = Otter.createSingleMotor(if not a3 then 0 else 1)
    v1:onStep(function(a1) -- Line: 120; upvalues: u3 (ref), a2 (val)
        u3.GroupTransparency = a1
        a2:set(u3.GroupTransparency == 0)
    end)

    local v2 = {
        _currentGoal = -1,
        _ignoreAnimateShow = false,
        _targetInstance = u3,
        _fadeTransparencyMotor = v1,
        _pendingHideAnimation = u12,
        _visibilityObservable = a2,
    }
    setmetatable(v2, u16)

    return v2
end

return u16