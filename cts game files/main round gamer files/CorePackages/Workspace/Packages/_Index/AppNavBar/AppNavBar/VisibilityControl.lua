-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AppNavBar.AppNavBar.VisibilityControl
-- Decompile time: 13.59 ms

local UserInputService = game:GetService("UserInputService")
local Parent = script.Parent.Parent
local React = require(Parent.React)
local Otter = require(Parent.Otter)
local SharedFlags = require(Parent.SharedFlags)
local u22 = game:DefineFastFlag("AppIaScrollAwayIgnoreHorizontal", false)
local u28 = game:DefineFastInt("AppIaScrollAwayThreshold", 10)
local FFlagAppIaScrollAwayPinHeader = SharedFlags.FFlagAppIaScrollAwayPinHeader
local FFlagAppIaScopedScrollAway = SharedFlags.FFlagAppIaScopedScrollAway
local FFlagEnableScrollAwayContentScrollableFix = SharedFlags.FFlagEnableScrollAwayContentScrollableFix
local FFlagPauseScrollAwayForNotificationsDropdown = SharedFlags.FFlagPauseScrollAwayForNotificationsDropdown
local u33 = {dampingRatio = 1, frequency = 3, restingVelocityLimit = 0.1, restingPositionLimit = 0.1}
local u34 = {}
u34.__index = u34

function u34.create(a1) -- Line: 41; upvalues: React (val), Otter (val), u34 (val); types: a1: number
    local v1, v2 = React.createBinding(a1)
    local v3 = Otter.createSingleMotor(a1)

    v3:onStep(v2)

    local v4 = {binding = v1, motor = v3}
    setmetatable(v4, u34)

    return v4
end

function u34:destroy() -- Line: 55
    self.motor:destroy()
end

function u34:getBinding() -- Line: 59
    return self.binding
end

function u34:show() -- Line: 63; upvalues: Otter (val), u33 (val)
    self.motor:setGoal((Otter.spring(1, u33)))
end

function u34:hide() -- Line: 67; upvalues: Otter (val), u33 (val)
    self.motor:setGoal((Otter.spring(0, u33)))
end

function u34:update(a2) -- Line: 71; upvalues: Otter (val); types: self: table, a2: number
    self.motor:setGoal((Otter.instant((math.clamp((self.binding:getValue()) + a2, 0, 1)))))
end

function u34:finishUp() -- Line: 77
    if (self.binding:getValue()) < 0.5 then
        self:hide()
        return
    end

    self:show()
end

local u42 = {
    enabled = false,
    footerVisible = false,
    touching = false,
    moving = false,
    touchPositionX = 0,
    touchPositionY = 0,
    horizontalLocked = false,
    scrollDistance = 50,
    contentScrollable = true,
    pauseCount = 0,
    headerScrollAwayDisabled = if not FFlagAppIaScrollAwayPinHeader then nil else false,
}
u42.globalTouchDisabled = if not FFlagAppIaScopedScrollAway then nil else false
u42.__index = u42
local u52 = nil

function u42:onTouchMoved(a2)
    -- Line: 123
    -- upvalues: FFlagPauseScrollAwayForNotificationsDropdown (val), FFlagEnableScrollAwayContentScrollableFix (val)
    -- upvalues: FFlagAppIaScrollAwayPinHeader (val)
    -- types: self: table, a2: number
    if FFlagPauseScrollAwayForNotificationsDropdown and 0 < self.pauseCount then
        return
    end

    if FFlagEnableScrollAwayContentScrollableFix and not self.contentScrollable then
        return
    end

    local v1 = a2 / self.scrollDistance

    if self.footerVisible then
        self.footer:update(v1)
    end

    if not FFlagAppIaScrollAwayPinHeader then
        self.header:update(v1)
        return
    end

    if self.headerScrollAwayDisabled then
        return
    end

    self.header:update(v1)
end

function u42:onTouchEnded()
    -- Line: 145
    -- upvalues: FFlagPauseScrollAwayForNotificationsDropdown (val), FFlagAppIaScrollAwayPinHeader (val)
    if FFlagPauseScrollAwayForNotificationsDropdown and 0 < self.pauseCount then
        return
    end

    if self.footerVisible then
        self.footer:finishUp()
    end

    if not FFlagAppIaScrollAwayPinHeader then
        self.header:finishUp()
        return
    end

    if self.headerScrollAwayDisabled then
        return
    end

    self.header:finishUp()
end

function u42:connectTouch() -- Line: 163; upvalues: UserInputService (val), u22 (val), u28 (val)
    if self.connections ~= nil then
        return
    end

    self.connections = {}
    self.connections.started = UserInputService.TouchStarted:Connect(function(a1)
        -- Line: 168
        -- upvalues: self (val), u22 (upval)
        -- types: a1: userdata
        self.touching = true

        if u22 then
            self.moving = false
            self.horizontalLocked = false
            self.touchPositionX = a1.Position.X
        end

        self.touchPositionY = a1.Position.Y
    end)
    self.connections.moved = UserInputService.TouchMoved:Connect(function(a1)
        -- Line: 177
        -- upvalues: self (val), u22 (upval), u28 (upval)
        -- types: a1: userdata
        local v1

        if not self.touching then
            return
        end

        if u22 and self.horizontalLocked then
            return
        end

        local Y = a1.Position.Y

        if self.moving then
            v1 = Y - self.touchPositionY
            self.touchPositionY = Y

            self:onTouchMoved(v1)

            return
        end

        if not u22 then
            v1 = math.abs(Y - self.touchPositionY)

            if u28 < v1 then
                self.moving = true
                self.touchPositionY = Y
            end

            return
        end

        local v2 = math.abs(a1.Position.X - self.touchPositionX)
        local v3 = math.abs(Y - self.touchPositionY)

        if u28 < v2 and v3 < v2 then
            self.horizontalLocked = true
            return
        end

        if not (u28 < v3) then
            return
        end

        self.moving = true
        self.touchPositionY = Y
    end)
    self.connections.ended = UserInputService.TouchEnded:Connect(function(a1)
        -- Line: 211
        -- upvalues: self (val), u22 (upval)
        -- types: a1: userdata
        if not self.touching then
            return
        end

        self.touching = false
        self.moving = false

        if u22 then
            self.horizontalLocked = false
        end

        self:onTouchEnded()
    end)
end

function u42:disconnectTouch() -- Line: 224
    if self.connections == nil then
        return
    end

    for k, v in pairs(self.connections) do
        v:Disconnect()
    end

    self.connections = nil
end

function u42:isEnabled() -- Line: 237
    return self.enabled
end

function u42:setEnabled(a2)
    -- Line: 244
    -- upvalues: FFlagAppIaScopedScrollAway (val), FFlagEnableScrollAwayContentScrollableFix (val)
    -- types: self: table, a2: boolean
    if self.enabled == a2 then
        return
    end

    self.enabled = a2

    if not a2 then
        self:disconnectTouch()

        if FFlagEnableScrollAwayContentScrollableFix then
            self.contentScrollable = true
        end

        return
    end

    if not FFlagAppIaScopedScrollAway then
        self:connectTouch()
        return
    end

    if self.globalTouchDisabled then
        return
    end

    self:connectTouch()
end

function u42:setGlobalTouchEnabled(a2) -- Line: 270; types: self: table, a2: boolean
    self.globalTouchDisabled = not a2

    if not a2 then
        self:disconnectTouch()
        return
    end

    if not self.enabled then
        return
    end

    self:connectTouch()
end

function u42:setContentScrollable(a2) -- Line: 281; types: self: table, a2: boolean
    if self.contentScrollable == a2 then
        return
    end

    if not a2 then
        self:show()
    end

    self.contentScrollable = a2
end

function u42:setFooterVisible(a2) -- Line: 294; types: self: table, a2: boolean
    if self.footerVisible == a2 then
        return
    end

    self.footerVisible = a2

    if a2 then
        self.footer:show()
        return
    end

    self.footer:hide()
end

function u42:getHeaderBinding() -- Line: 309
    return self.header:getBinding()
end

function u42:getFooterBinding() -- Line: 316
    return self.footer:getBinding()
end

function u42:setHeaderScrollAwayDisabled(a2)
    -- Line: 324
    -- upvalues: FFlagAppIaScrollAwayPinHeader (val)
    -- types: self: table, a2: boolean
    if not FFlagAppIaScrollAwayPinHeader then
        return
    end

    self.headerScrollAwayDisabled = a2

    if a2 then
        self.header:show()
    end
end

function u42:show() -- Line: 337; upvalues: FFlagEnableScrollAwayContentScrollableFix (val)
    if FFlagEnableScrollAwayContentScrollableFix then
        self.contentScrollable = true
    end

    self.header:show()

    if self.footerVisible then
        self.footer:show()
    end
end

function u42:hide() -- Line: 350; upvalues: FFlagAppIaScrollAwayPinHeader (val)
    if not FFlagAppIaScrollAwayPinHeader or not self.headerScrollAwayDisabled then
        self.header:hide()
    end

    if self.footerVisible then
        self.footer:hide()
    end
end

function u42:pause() -- Line: 368
    self.pauseCount = self.pauseCount + 1

    if self.pauseCount == 1 then
        self.header:show()

        if self.footerVisible then
            self.footer:show()
        end
    end

    local u13 = false

    return function() -- Line: 378; upvalues: u13 (ref), self (val)
        if u13 then
            return
        end

        u13 = true
        self.pauseCount = self.pauseCount - 1
    end
end

function u42.getInstance() -- Line: 390; upvalues: u52 (ref), u42 (val)
    if not u52 then
        u52 = {}
        local v1 = u52

        setmetatable(v1, u42)
        u52:initialize()
    end

    return u52
end

function u42:initialize() -- Line: 400; upvalues: u34 (val)
    self.header = u34.create(1)
    self.footer = u34.create(0)
end

function u42:destroy() -- Line: 410; upvalues: u52 (ref)
    self.header:destroy()
    self.footer:destroy()
    self:disconnectTouch()

    u52 = nil
end

function u42:setScrollDistance(a2) -- Line: 420; types: self: table, a2: number
    if a2 == 0 then
        return
    end

    self.scrollDistance = a2
end

return {
    isEnabled = function() -- Line: 432; upvalues: u42 (val)
        return u42.getInstance():isEnabled()
    end,
    setEnabled = function(a1) -- Line: 435; upvalues: u42 (val); types: a1: boolean
        u42.getInstance():setEnabled(a1)
    end,
    getHeaderBinding = function() -- Line: 438; upvalues: u42 (val)
        return u42.getInstance():getHeaderBinding()
    end,
    getFooterBinding = function() -- Line: 441; upvalues: u42 (val)
        return u42.getInstance():getFooterBinding()
    end,
    setFooterVisible = function(a1) -- Line: 444; upvalues: u42 (val); types: a1: boolean
        u42.getInstance():setFooterVisible(a1)
    end,
    setHeaderScrollAwayDisabled = if not FFlagAppIaScrollAwayPinHeader then
        nil
    else
        function(a1) -- Line: 448; upvalues: u42 (val); types: a1: boolean
            u42.getInstance():setHeaderScrollAwayDisabled(a1)
        end,
    show = function() -- Line: 452; upvalues: u42 (val)
        u42.getInstance():show()
    end,
    hide = function() -- Line: 455; upvalues: u42 (val)
        u42.getInstance():hide()
    end,
    destroy = function() -- Line: 458; upvalues: u42 (val)
        u42.getInstance():destroy()
    end,
    setScrollDistance = function(a1) -- Line: 461; upvalues: u42 (val); types: a1: number
        u42.getInstance():setScrollDistance(a1)
    end,
    setGlobalTouchEnabled = if not FFlagAppIaScopedScrollAway then
        nil
    else
        function(a1) -- Line: 465; upvalues: u42 (val); types: a1: boolean
            u42.getInstance():setGlobalTouchEnabled(a1)
        end,
    onTouchMoved = if not FFlagAppIaScopedScrollAway then
        nil
    else
        function(a1) -- Line: 470; upvalues: u42 (val); types: a1: number
            local v1 = u42.getInstance()

            if v1.enabled then
                v1:onTouchMoved(a1)
            end
        end,
    onTouchEnded = if not FFlagAppIaScopedScrollAway then
        nil
    else
        function() -- Line: 478; upvalues: u42 (val)
            local v1 = u42.getInstance()

            if v1.enabled then
                v1:onTouchEnded()
            end
        end,
    setContentScrollable = function(a1) -- Line: 485; upvalues: u42 (val); types: a1: boolean
        u42.getInstance():setContentScrollable(a1)
    end,
    pause = function() -- Line: 488; upvalues: u42 (val)
        return u42.getInstance():pause()
    end,
}