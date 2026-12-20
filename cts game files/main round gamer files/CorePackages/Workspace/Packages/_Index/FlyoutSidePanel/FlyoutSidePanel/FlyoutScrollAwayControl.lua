-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FlyoutSidePanel.FlyoutSidePanel.FlyoutScrollAwayControl
-- Decompile time: 1.75 ms

local Parent = script:FindFirstAncestor("FlyoutSidePanel").Parent
local Signals = require(Parent.Signals)
local VisibilityControl = require(Parent.AppNavBar).VisibilityControl
local GetDrawerVisibleStore = (require(Parent.Drawer)).Stores.GetDrawerVisibleStore
local u18 = {scrollAwayEnabled = false, flyoutVisible = false, contextualMenuVisible = false}
u18.__index = u18
local u19 = nil

function u18.getInstance() -- Line: 40; upvalues: u19 (ref), u18 (val)
    if not u19 then
        u19 = {}
        local v1 = u19

        setmetatable(v1, u18)
        u19:initialize()
    end

    return u19
end

function u18:initialize() -- Line: 49; upvalues: GetDrawerVisibleStore (val), Signals (val)
    self.flyoutVisibleStore = GetDrawerVisibleStore(false)
    self.disposeFlyoutVisibleEffect = Signals.createEffect(function(a1) -- Line: 51; upvalues: self (val)
        self.flyoutVisible = (self.flyoutVisibleStore.getDrawerVisible(a1))
        self:updateScrollAwayState()
    end)
end

function u18:updateScrollAwayState() -- Line: 58; upvalues: VisibilityControl (val)
    VisibilityControl.setEnabled(self.scrollAwayEnabled and not self.flyoutVisible and not self.contextualMenuVisible)
end

function u18:setScrollAwayEnabled(a2) -- Line: 63; types: self: table, a2: boolean
    self.scrollAwayEnabled = a2
    self:updateScrollAwayState()
end

function u18:setContextualMenuVisible(a2) -- Line: 68; types: self: table, a2: boolean
    self.contextualMenuVisible = a2
    self:updateScrollAwayState()
end

return {
    setScrollAwayEnabled = function(a1) -- Line: 74; upvalues: u18 (val); types: a1: boolean
        return u18.getInstance():setScrollAwayEnabled(a1)
    end,
    setContextualMenuVisible = function(a1) -- Line: 77; upvalues: u18 (val); types: a1: boolean
        return u18.getInstance():setContextualMenuVisible(a1)
    end,
}