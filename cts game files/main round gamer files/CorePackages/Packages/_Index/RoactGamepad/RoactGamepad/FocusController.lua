-- Script path: game:GetService("CorePackages").Packages._Index.RoactGamepad.RoactGamepad.FocusController
-- Decompile time: 12.13 ms

local Parent_2 = script.Parent.Parent
local Cryo = require(Parent_2.Cryo)
local Input = require(script.Parent.Input)
local createSignal = require(script.Parent.createSignal)
local debugPrint = require(script.Parent.debugPrint)
local FocusControllerInternalApi = require(script.Parent.FocusControllerInternalApi)
local u26 = {}
u26.__index = u26

function u26.new() -- Line: 16; upvalues: createSignal (val), u26 (val)
    return (setmetatable(
        {
            captureFocusOnInitialize = false,
            selectionChangedSignal = createSignal(),
            boundInputsChangedSignal = createSignal(),
            focusNodeTree = {},
            allNodes = {},
            inputDisconnectors = {},
            boundInputs = {},
        },
        u26
    ))
end

function u26.isInitialized(a1) -- Line: 37
    return a1.engineInterface ~= nil
end

function u26:moveFocusTo(a2) -- Line: 41; upvalues: debugPrint (val)
    if self.engineInterface == nil then
        self.moveFocusToOnInitialize = a2
        return
    end

    debugPrint("[FOCUS] Move focus to", a2)

    local v1 = self.allNodes[a2]

    if v1 ~= nil and not self:isNodeFocused(v1) then
        v1:focus()
    end

    self:debugPrintTree()
end

function u26:moveFocusToNeighbor(a2) -- Line: 56; upvalues: debugPrint (val)
    if self.engineInterface == nil then
        error("FocusController is not connected to a component hierarchy!", 2)
    end

    if self.focusedLeaf ~= nil then
        debugPrint("[FOCUS] Move focus to", a2, "from", self.focusedLeaf.ref)

        local v1 = self.focusedLeaf.ref:getValue()

        if v1 ~= nil and v1[a2] ~= nil then
            self:setSelection(v1[a2])
        end
    end
end

function u26.getSelection(a1) -- Line: 70
    return a1.engineInterface.getSelection()
end

function u26:setSelection(a2) -- Line: 74
    self.engineInterface.setSelection(a2)
end

function u26.registerNode(a1, a2, a3, a4) -- Line: 78; upvalues: debugPrint (val)
    if a2 ~= nil then
        debugPrint("[TREE ] Registering child node", a3)

        local v1 = a1.focusNodeTree[a2] or {}
        v1[a3] = a4
        a1.focusNodeTree[a2] = v1
        a1.allNodes[a3] = a4

        a1:descendantAddedRefocus()

        return
    end

    debugPrint("[TREE ] Registering root node", a3)

    a1.rootRef = a3
    a1.allNodes[a3] = a4

    if a1.captureFocusOnRootRegistered then
        a1.captureFocusOnRootRegistered = false
        a1:captureFocus()
    end
end

function u26.deregisterNode(a1, a2, a3) -- Line: 103; upvalues: debugPrint (val)
    if a2 == nil then
        debugPrint("[TREE ] Deregistering root node", a3)

        a1.allNodes[a3] = nil

        return
    end

    debugPrint("[TREE ] Deregistering child node", a3)

    local v1 = a1.focusNodeTree[a2]
    v1[a3] = nil
    a1.allNodes[a3] = nil

    a1:descendantRemovedRefocus()
end

function u26:needsDescendantRemovedRefocus() -- Line: 119
    if self.focusedLeaf == nil then
        return
    end

    return self.focusedLeaf.ref:getValue() == nil
end

function u26:descendantRemovedRefocus() -- Line: 132; upvalues: debugPrint (val)
    if self:needsDescendantRemovedRefocus() then
        debugPrint("[FOCUS] Focused node was removed; refocusing from nearest existing ancestor")

        local parent = self.focusedLeaf.parent

        while parent ~= nil do
            if self.allNodes[parent.ref] ~= nil then
                break
            end

            parent = parent.parent
        end

        if parent ~= nil then
            parent:focus()
        end
    end
end

function u26:needsDescendantAddedRefocus() -- Line: 149; upvalues: Cryo (val)
    if self.focusedLeaf == nil then
        return nil
    end

    return not Cryo.isEmpty(self:getChildren(self.focusedLeaf))
end

function u26:descendantAddedRefocus() -- Line: 162; upvalues: debugPrint (val)
    if self:needsDescendantAddedRefocus() then
        debugPrint("[FOCUS] Currently-focused node is no longer a leaf; refocusing", self.focusedLeaf.ref)
        self.focusedLeaf:focus()
    end
end

function u26:getChildren(a2) -- Line: 171
    return self.focusNodeTree[a2] or {}
end

function u26:isNodeFocused(a2) -- Line: 175
    if self.focusedLeaf == nil then
        return false
    end

    if self.focusedLeaf == a2 then
        return true
    end

    local parent = self.focusedLeaf.parent

    while parent ~= nil do
        if parent == a2 then
            return true
        end

        parent = parent.parent
    end

    return false
end

function u26.setFocusedLeaf(a1, a2) -- Line: 198
    a1.focusedLeaf = a2
end

function u26.setInProgressFocus(a1, a2) -- Line: 202
    a1.inProgressFocus = a2
end

function u26.isInProgressFocus(a1, a2) -- Line: 206
    return a1.inProgressFocus == a2
end

function u26:debugPrintTree() -- Line: 211; upvalues: debugPrint (val)
    local recursePrintTree

    if not debugPrint.isEnabled then
        return
    end

    function recursePrintTree(a1, a2) -- Line: 216; upvalues: self (val), debugPrint (upval), recursePrintTree (val)
        local v1 = tostring(a1.ref)

        if self:isNodeFocused(a1) then
            v1 = v1 .. "*"
        end

        debugPrint(a2, v1)

        for k, v in pairs((self:getChildren(a1))) do
            recursePrintTree(v, a2 .. "  ")
        end
    end

    debugPrint("Focus Node Tree:")
    recursePrintTree(self.allNodes[self.rootRef], "  ")
end

function u26:updateInputBindings() -- Line: 236; upvalues: Input (val), debugPrint (val)
    local boundInputs_2, keyCode, v1
    local v2 = {}
    local focusedLeaf = self.focusedLeaf
    local v3 = self

    while focusedLeaf ~= nil do
        for k, v in pairs(focusedLeaf.inputBindings) do
            v1 = Input.getUniqueKey(v)

            if v2[v1] == nil then
                debugPrint("[INPUT] Bind input", v1)

                v2[v1] = v
            end
        end

        focusedLeaf = focusedLeaf.parent
    end

    for k2, i in pairs(v3.inputDisconnectors) do
        i()
    end

    v3.inputDisconnectors = {}
    v3.boundInputs = {}

    for k3, j in pairs(v2) do
        v3.inputDisconnectors[k3] = (Input.connectToEvent(j, v3.engineInterface))

        if j.keyCode then
            boundInputs_2 = v3.boundInputs
            keyCode = j.keyCode
            boundInputs_2[keyCode] = j.meta or {}
        end
    end

    v3.boundInputsChangedSignal:fire(v3.boundInputs)
end

function u26.initialize(a1, a2) -- Line: 271; upvalues: debugPrint (val)
    if a1.engineInterface ~= nil then
        error("FocusController cannot be initialized more than once; make sure you are not passing it to multiple components")
    end

    a1.engineInterface = a2
    a1.guiServiceConnection = a2.subscribeToSelectionChanged(function()
        -- Line: 284
        -- upvalues: a1 (val), a2 (val), debugPrint (upval)
        if a1.rootRef == nil then
            return
        end

        local v1 = a1.focusedLeaf ~= nil
        a1.focusedLeaf = nil
        local v2 = a2.getSelection()
        local v3 = a1.rootRef:getValue()

        if v2 ~= nil then
            if v3 == v2 then
                debugPrint("[EVENT] Selection changed to", v2, "in focus hierarchy beginning at", v3)

                for k, v in pairs(a1.allNodes) do
                    if v2 == k:getValue() then
                        a1.focusedLeaf = v
                        break
                    end
                end
            elseif v2:IsDescendantOf(v3) then
                debugPrint("[EVENT] Selection changed to", v2, "in focus hierarchy beginning at", v3)

                for k2, i in pairs(a1.allNodes) do
                    if v2 == k2:getValue() then
                        a1.focusedLeaf = i
                        break
                    end
                end
            end
        end

        if a1.focusedLeaf ~= nil or v1 then
            a1.selectionChangedSignal:fire()
            a1:updateInputBindings()
        end
    end)

    if a1.captureFocusOnInitialize then
        a1:captureFocus()
    end

    if a1.moveFocusToOnInitialize then
        a1:moveFocusTo(a1.moveFocusToOnInitialize)
    end
end

function u26:captureFocus() -- Line: 344
    if self.engineInterface == nil then
        self.captureFocusOnInitialize = true
        return
    end

    if self.rootRef == nil then
        self.captureFocusOnRootRegistered = true
        return
    end

    self.allNodes[self.rootRef]:focus()
    self:debugPrintTree()
end

function u26:releaseFocus() -- Line: 355
    if self.engineInterface ~= nil then
        self.engineInterface.setSelection(nil)
    end

    self.captureFocusOnInitialize = false
    self.captureFocusOnRootRegistered = false
end

function u26.teardown(a1) -- Line: 363
    if a1.guiServiceConnection ~= nil then
        a1.guiServiceConnection:Disconnect()
    end

    for k, v in pairs(a1.inputDisconnectors) do
        v()
    end

    a1.rootRef = nil
    a1.engineInterface = nil
    a1.captureFocusOnInitialize = false
    a1.captureFocusOnRootRegistered = false
    a1.focusedLeaf = nil
end

function u26.subscribeToSelectionChange(a1, a2) -- Line: 382; upvalues: debugPrint (val)
    debugPrint("[TREE ] New subscription to selection change event")
    return a1.selectionChangedSignal:subscribe(a2)
end

function u26.createPublicApiWrapper() -- Line: 389; upvalues: u26 (val), FocusControllerInternalApi (val)
    local u2 = u26.new()
    return {
        [FocusControllerInternalApi] = u2,
        ["moveFocusTo"] = function(...) -- Line: 394; upvalues: u2 (val)
            u2:moveFocusTo(...)
        end,
        ["moveFocusLeft"] = function() -- Line: 397; upvalues: u2 (val)
            u2:moveFocusToNeighbor("NextSelectionLeft")
        end,
        ["moveFocusRight"] = function() -- Line: 400; upvalues: u2 (val)
            u2:moveFocusToNeighbor("NextSelectionRight")
        end,
        ["moveFocusUp"] = function() -- Line: 403; upvalues: u2 (val)
            u2:moveFocusToNeighbor("NextSelectionUp")
        end,
        ["moveFocusDown"] = function() -- Line: 406; upvalues: u2 (val)
            u2:moveFocusToNeighbor("NextSelectionDown")
        end,
        ["captureFocus"] = function() -- Line: 409; upvalues: u2 (val)
            u2:captureFocus()
        end,
        ["releaseFocus"] = function() -- Line: 412; upvalues: u2 (val)
            u2:releaseFocus()
        end,
        ["getCurrentFocus"] = function() -- Line: 415; upvalues: u2 (val)
            local focusedLeaf = u2.focusedLeaf
            return focusedLeaf and focusedLeaf.ref or nil
        end,
        ["getBoundInputs"] = function() -- Line: 419; upvalues: u2 (val)
            return u2.boundInputs
        end,
        ["subscribeToBoundInputsChanged"] = function(a1) -- Line: 422; upvalues: u2 (val)
            return u2.boundInputsChangedSignal:subscribe(a1)
        end,
    }
end

return u26