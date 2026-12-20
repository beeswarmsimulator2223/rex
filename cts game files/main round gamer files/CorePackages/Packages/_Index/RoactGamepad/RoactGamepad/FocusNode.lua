-- Script path: game:GetService("CorePackages").Packages._Index.RoactGamepad.RoactGamepad.FocusNode
-- Decompile time: 7.64 ms

local Parent_2 = script.Parent.Parent
local Cryo = require(Parent_2.Cryo)
local FocusControllerInternalApi = require(script.Parent.FocusControllerInternalApi)
local inputBindingsEqual = require(script.Parent.inputBindingsEqual)
local debugPrint = require(script.Parent.debugPrint)
local Config = require(script.Parent.Config)
local u26 = {}
u26.__index = u26

function u26.new(a1, a2) -- Line: 17; upvalues: u26 (val)
    local focusController = nil

    if a1.parentFocusNode ~= nil then
        focusController = a1.parentFocusNode.focusController
    elseif a1.focusController == nil then
        error("Cannot create node without focus manager")
    else
        focusController = a1.focusController
    end

    local v1 = {focusController = focusController, ref = a2}
    local v2 = setmetatable(v1, u26)

    v2:updateNavProps(a1)

    return v2
end

function u26:__getFocusControllerInternal() -- Line: 40; upvalues: FocusControllerInternalApi (val)
    return self.focusController[FocusControllerInternalApi]
end

function u26:__findDefaultChildNode() -- Line: 44
    local LayoutOrder, Parent
    local v1 = (1 / 0)
    local v2 = nil
    local v3 = self:__getFocusControllerInternal():getChildren(self)
    local v4 = self.ref:getValue()

    for k, v in pairs(v3) do
        Parent = k:getValue()

        while Parent ~= v4 do
            if Parent == nil then
                break
            end

            if Parent:isA("GuiObject") then
                LayoutOrder = Parent.LayoutOrder

                if LayoutOrder ~= 0 then
                    if not (LayoutOrder < v1) then
                        break
                    end

                    v1 = LayoutOrder
                    v2 = v
                    break
                end
            end

            Parent = Parent.Parent
        end
    end

    if v2 ~= nil then
        return v2
    end

    for k2, i in pairs(v3) do
        if k2:getValue() ~= nil then
            return i
        end
    end

    return nil
end

function u26:updateNavProps(a2) -- Line: 98; upvalues: inputBindingsEqual (val)
    local restorePreviousChildFocus = false

    if a2.restorePreviousChildFocus ~= nil then
        restorePreviousChildFocus = a2.restorePreviousChildFocus
    end

    local inputBindings = self.inputBindings
    self.defaultChildRef = a2.defaultChild
    self.restorePreviousChildFocus = restorePreviousChildFocus
    local inputBindings_2 = a2.inputBindings or {}
    self.inputBindings = inputBindings_2
    local v1 = self:__getFocusControllerInternal()

    if v1:isNodeFocused(self) and not inputBindingsEqual(inputBindings, self.inputBindings) then
        v1:updateInputBindings()
    end
end

function u26:focus() -- Line: 116; upvalues: Config (val), Cryo (val), debugPrint (val)
    local v1

    if not Config.Enabled then
        return
    end

    local u5 = self:__getFocusControllerInternal()

    if not u5:isInitialized() then
        return
    end

    u5:setInProgressFocus(self)

    if Cryo.isEmpty((u5:getChildren(self))) then
        u5:setSelection((self.ref:getValue()))
        return
    end

    local v2 = os.clock()
    local v3 = false

    if self.defaultChildRef ~= nil then
        v3 = false

        if u5.allNodes[self.defaultChildRef] ~= nil then
            v3 = self.defaultChildRef:getValue() ~= nil
        end
    end

    local v4 = true

    if self.timeout ~= nil then
        v4 = v2 < self.timeout
    end

    if self.restorePreviousChildFocus
        and self.lastFocused ~= nil
        and self.lastFocused:getValue() then
        debugPrint("[FOCUS] Restore previous focus:", self.lastFocused)
        u5:moveFocusTo(self.lastFocused)

        return
    end

    if not self.defaultChildRef then
        if self.timeout ~= nil then
            debugPrint("[FOCUS] Timeout for default child of", self.ref)

            self.timeout = nil
        end

        v1 = self:__findDefaultChildNode()

        if v1 ~= nil then
            debugPrint("[FOCUS] No default, use fallback logic to focus", v1.ref)
            v1:focus()

            return
        end

        u5:setFocusedLeaf(self)
        u5:setInProgressFocus(nil)

        return
    end

    if not v4 and not v3 then
        if self.timeout ~= nil then
            debugPrint("[FOCUS] Timeout for default child of", self.ref)

            self.timeout = nil
        end

        v1 = self:__findDefaultChildNode()

        if v1 ~= nil then
            debugPrint("[FOCUS] No default, use fallback logic to focus", v1.ref)
            v1:focus()

            return
        end

        u5:setFocusedLeaf(self)
        u5:setInProgressFocus(nil)

        return
    end

    if v3 then
        debugPrint("[FOCUS] Found valid default child", self.defaultChildRef, "for", self.ref)

        self.timeout = nil
        u5:moveFocusTo(self.defaultChildRef)

        return
    end

    if self.timeout == nil then
        debugPrint("[FOCUS] Default child specified is not valid. Wait for it to be assigned...")

        self.timeout = v2 + 0.5
    end

    task.delay(
        0,
        function() -- Line: 155; upvalues: u5 (val), self (val)
            if u5:isInProgressFocus(self) then
                self:focus()
            end
        end
    )
end

function u26.attachToTree(a1, a2, a3) -- Line: 180; upvalues: Cryo (val)
    local u5 = a1:__getFocusControllerInternal()
    u5:registerNode(a2, a1.ref, a1)

    a1.parent = a2
    a1.disconnectSelectionListener = u5:subscribeToSelectionChange(function()
        -- Line: 185
        -- upvalues: u5 (val), a1 (val), a3 (val), Cryo (upval)
        local v1 = u5:isNodeFocused(a1)
        a3(v1)

        if a1.parent ~= nil and v1 then
            a1.parent.lastFocused = a1.ref
        end

        local v2 = u5:getChildren(a1)

        if not Cryo.isEmpty(v2) and v1 and (u5:getSelection()) == a1.ref:getValue() then
            a1:focus()
        end
    end)
end

function u26.detachFromTree(a1) -- Line: 209
    (a1:__getFocusControllerInternal()):deregisterNode(a1.parent, a1.ref)

    if a1.disconnectSelectionListener ~= nil then
        a1.disconnectSelectionListener()

        a1.disconnectSelectionListener = nil
    end
end

return u26