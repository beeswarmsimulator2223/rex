-- Script path: game:GetService("CorePackages").Packages._Index.FocusNavigation.FocusNavigation.FocusNavigationService
-- Decompile time: 17.10 ms

local Parent = script.Parent.Parent
local EventPropagation = require(Parent.EventPropagation)
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
local FocusNavigationRefocusSuppression = require(Parent.SafeFlags).createGetFFlag("FocusNavigationRefocusSuppression")
local createSignal = FocusNavigationUtils.createSignal
local shallowEqual = FocusNavigationUtils.shallowEqual
local getAncestors = FocusNavigationUtils.getAncestors
local mockableWarn = FocusNavigationUtils.mockableWarn
local isValidFocusTarget = require(script.Parent.isValidFocusTarget)

require(script.Parent.types)

local u29 = {}
u29.__index = u29

function u29.new(a1, a2)
    -- Line: 116
    -- upvalues: createSignal (val), EventPropagation (val), u29 (val)
    -- types: a2: table?
    local v1, v2 = createSignal({})
    local v3, v4 = createSignal(a1.getSelection())
    local v5, v6 = createSignal(nil)
    local v7 = {
        _eventPropagationService = EventPropagation.new(),
        _engineInterface = a1,
        _eventMapByInstance = setmetatable(
            {},
            {__mode = "k"}
        ),
        _focusBehaviorByInstance = setmetatable(
            {},
            {__mode = "k"}
        ),
        _engineEventConnections = {},
        _shouldSuppressContainerRefocus = if not a2 then nil else a2.shouldSuppressContainerRefocus,
        _fireActiveEventMapSignal = v2,
        _fireFocusedGuiObjectSignal = v4,
        _fireEventDispatchedSignal = v6,
        activeEventMap = v1,
        focusedGuiObject = v3,
        eventDispatched = v5,
    }
    local v8 = setmetatable(v7, u29)

    v8:_connectToInputEvents()

    return v8
end

function u29:_fireInputEvent(a2, a3, a4) -- Line: 148; types: self: table, a2: userdata, a3: userdata, a4: boolean?
    local v1 = (self.activeEventMap:getValue())[a3.KeyCode]

    if v1 then
        local v2 = {
            Delta = a3.Delta,
            KeyCode = a3.KeyCode,
            Position = a3.Position,
            UserInputState = a3.UserInputState,
            UserInputType = a3.UserInputType,
            wasProcessed = a4,
        }
        self._eventPropagationService:propagateEvent(
            a2,
            v1,
            v2,
            {synthetic = false, silent = false}
        )

        self._fireEventDispatchedSignal({synthetic = false, eventName = v1, target = a2, eventData = v2})
    end
end

function u29:_connectToInputEvents() -- Line: 173
    local function forwardInputEvent(a1, a2) -- Line: 175; upvalues: self (val)
        local v1 = self._engineInterface.getSelection()

        if v1 then
            self:_fireInputEvent(v1, a1, a2)
        end
    end

    table.insert(self._engineEventConnections, (self._engineInterface.InputBegan:Connect(forwardInputEvent)))
    table.insert(self._engineEventConnections, (self._engineInterface.InputChanged:Connect(forwardInputEvent)))
    table.insert(self._engineEventConnections, (self._engineInterface.InputEnded:Connect(forwardInputEvent)))

    table.insert(
        self._engineEventConnections,
        (self._engineInterface.SelectionChanged:Connect(function() -- Line: 186; upvalues: self (val)
            local v1 = self.focusedGuiObject:getValue()
            local v2 = self._engineInterface.getSelection()

            if v1 then
                self._eventPropagationService:propagateEvent(
                    v1,
                    "blur",
                    nil,
                    {synthetic = false, silent = self._silentBlurTarget == v1}
                )

                self._silentBlurTarget = nil
            end

            self._fireFocusedGuiObjectSignal(v2)

            if v2 then
                self._eventPropagationService:propagateEvent(
                    v2,
                    "focus",
                    nil,
                    {synthetic = false, silent = v2 == self._silentFocusTarget}
                )

                self._silentFocusTarget = nil
            end

            self:_updateActiveEventMap(v1)
        end))
    )
end

function u29:_cancelHandler(a2, a3) -- Line: 213
    if a3 ~= "blur" and a3 ~= "focus" then
        self._eventPropagationService:propagateEvent(
            a2,
            a3,
            {
                KeyCode = Enum.KeyCode.None,
                UserInputType = Enum.UserInputType.None,
                UserInputState = Enum.UserInputState.Cancel,
            },
            {synthetic = false, silent = false}
        )
    end
end

function u29:_updateActiveEventMap(a2)
    -- Line: 226
    -- upvalues: getAncestors (val), shallowEqual (val)
    -- types: self: table, a2: userdata?
    local v1
    local v2 = {}
    local v3 = self._engineInterface.getSelection()

    if v3 then
        local v4, v5, v6
        v1 = getAncestors(v3)
        local v7 = {}

        for i = #v1, 1, -1 do
            v6 = v1[i]
            v4 = self._eventMapByInstance[v6]

            if v4 then
                for j, k in v4 do
                    v7[j] = k
                    v2[j] = nil
                end
            end

            v5 = self._eventPropagationService:getRegisteredEventHandlers(v6)

            if v5 then
                for n, m in v7 do
                    if v5[m] then
                        v2[n] = m
                    end
                end
            end
        end
    end

    v1 = self.activeEventMap:getValue()

    if not shallowEqual(v1, v2) then
        if a2 then
            for i5, i6 in v1 do
                if not v2[i5] then
                    self:_cancelHandler(a2, i6)
                end
            end
        end

        self._fireActiveEventMapSignal(v2)
    end
end

function u29.registerEventMap(a1, a2, a3) -- Line: 270; upvalues: mockableWarn (val); types: a1: table, a2: userdata
    local v1 = a1._eventMapByInstance[a2] or {}
    local v2 = nil
    local v3 = nil
    local v4, v5 = a1, a2

    for i, j in a3, v2, v3 do
        if v1[i] and v1[i] ~= j and _G.__DEV__ then
            mockableWarn(string.format("New event will replace existing registered event mapped to %s:\n\t     new event: %s\n\texisting event: %s", tostring(i), j, v1[i]))
        end

        v1[i] = j
    end

    v4._eventMapByInstance[v5] = v1
    v4:_updateActiveEventMap()
end

function u29.deregisterEventMap(a1, a2, a3)
    -- Line: 292
    -- upvalues: mockableWarn (val)
    -- types: a1: table, a2: userdata
    local v1 = a1._eventMapByInstance[a2] or {}

    for i, j in a3 do
        if v1[i] == j then
            v1[i] = nil
        elseif _G.__DEV__ then
            mockableWarn(string.format("Cannot deregister non-matching event input %s:\n\t  provided event: %s\n\tregistered event: %s", tostring(i), j, v1[i]))
        end
    end

    a1._eventMapByInstance[a2] = v1
    a1:_updateActiveEventMap((a1.focusedGuiObject:getValue()))
end

function u29:registerEventHandler(a2, a3, a4, a5)
    -- Line: 315
    -- types: self: table, a2: userdata, a3: string, a4: function
    self._eventPropagationService:registerEventHandler(a2, a3, a4, a5)
    self:_updateActiveEventMap()
end

function u29:deregisterEventHandler(a2, a3, a4, a5)
    -- Line: 325
    -- types: self: table, a2: userdata, a3: string, a4: function
    self:_cancelHandler(a2, a3)
    self._eventPropagationService:deregisterEventHandler(a2, a3, a4, a5)
    self:_updateActiveEventMap((self.focusedGuiObject:getValue()))
end

function u29:registerEventHandlers(a2, a3) -- Line: 338; types: self: table, a2: userdata
    self._eventPropagationService:registerEventHandlers(a2, a3)
    self:_updateActiveEventMap()
end

function u29:deregisterEventHandlers(a2, a3) -- Line: 343; types: self: table, a2: userdata
    for i, j in a3 do
        self:_cancelHandler(a2, i)
    end

    self._eventPropagationService:deregisterEventHandlers(a2, a3)
    self:_updateActiveEventMap((self.focusedGuiObject:getValue()))
end

function u29.registerFocusBehavior(a1, a2, a3)
    -- Line: 354
    -- upvalues: mockableWarn (val), FocusNavigationRefocusSuppression (val), isValidFocusTarget (val)
    -- types: a1: table, a2: userdata
    local v1

    if _G.__DEV__ then
        v1 = a1._focusBehaviorByInstance[a2]

        if v1 ~= nil then
            mockableWarn(string.format("New focus behavior will replace existing registered focus behavior:\n\t     new behavior: %s\n\texisting behavior: %s", tostring(a3), (tostring(v1.behavior))))
        end
    end

    v1 = {
        behavior = a3,
        connection = a2.SelectionChanged:Connect(function(a1_2, a2_2, a3_2)
            -- Line: 370
            -- upvalues: a2 (val), FocusNavigationRefocusSuppression (upval), a1 (val), a3 (val)
            -- upvalues: isValidFocusTarget (upval)
            if a3_2 then
                if not a1_2 and not a3_2:IsDescendantOf(a2) then
                    return
                end

                if a2_2 and a2_2:IsDescendantOf(a2) then
                    if a3.onDescendantFocusChanged then
                        a3.onDescendantFocusChanged(a3_2)
                    end

                    return
                end

                local v1 = false

                if not (if not FocusNavigationRefocusSuppression() then
                    false
                else
                    a1._shouldSuppressContainerRefocus and a1._shouldSuppressContainerRefocus()) then
                    for i, j in a3.getTargets() do
                        if isValidFocusTarget(j) then
                            a1:focusGuiObject(j, false)

                            v1 = true
                            break
                        end
                    end
                end

                if not v1 and a3.onDescendantFocusChanged then
                    a3.onDescendantFocusChanged(a3_2)
                end
            end
        end),
    }
    a1._focusBehaviorByInstance[a2] = v1
end

function u29.deregisterFocusBehavior(a1, a2, a3)
    -- Line: 415
    -- upvalues: mockableWarn (val)
    -- types: a1: table, a2: userdata
    local v1 = a1._focusBehaviorByInstance[a2]

    if _G.__DEV__ then
        if not v1 then
            mockableWarn(string.format("Cannot deregister an unregistered focus behavior:\n\t  provided behavior: %s", (tostring(a3))))
        end

        if v1 and v1.behavior ~= a3 then
            mockableWarn(string.format("Cannot deregister non-matching focus behavior:\n\t  provided behavior: %s\n\tregistered behavior: %s", tostring(a3), (tostring(v1.behavior))))
        end
    end

    if v1 then
        v1.connection:Disconnect()

        a1._focusBehaviorByInstance[a2] = nil
    end
end

function u29:focusGuiObject(a2, a3) -- Line: 444; types: self: table, a2: userdata?, a3: boolean
    if not a3 then
        self._silentBlurTarget = nil
        self._silentFocusTarget = nil
    else
        self._silentBlurTarget = self._engineInterface.getSelection()
        self._silentFocusTarget = a2
    end

    self._engineInterface.setSelection(a2)
end

function u29.teardown(a1) -- Line: 459
    for i, j in a1._engineEventConnections do
        j:Disconnect()
    end

    for k, n in a1._focusBehaviorByInstance do
        n.connection:Disconnect()
    end
end

function u29:canDispatchEvent(a2, a3)
    -- Line: 468
    -- upvalues: getAncestors (val)
    -- types: self: table, a2: string, a3: userdata
    local v1, v2

    if not a3 then
        return false
    end

    local v3 = getAncestors(a3)
    local v4 = nil
    local v5 = nil
    local v6, v7 = self, a2

    for i, j in v3, v4, v5 do
        v2 = v6._eventMapByInstance[j]

        if v2 then
            for k, n in v2 do
                if n == v7 then
                    v1 = v6._eventPropagationService:getRegisteredEventHandlers(j)

                    if v1 and v1[v7] then
                        return true
                    end
                end
            end
        end
    end

    return false
end

function u29.dispatchSyntheticEvent(a1, a2, a3, a4)
    -- Line: 493
    -- upvalues: mockableWarn (val)
    -- types: a1: table, a2: string, a3: userdata
    if not a3 then
        if _G.__DEV__ then
            mockableWarn("dispatchSyntheticEvent: No target object")
        end

        return false
    end

    if not a1:canDispatchEvent(a2, a3) then
        if _G.__DEV__ then
            mockableWarn("dispatchSyntheticEvent: Cannot dispatch event \"" .. a2 .. "\" on target")
        end

        return false
    end

    a1._eventPropagationService:propagateEvent(
        a3,
        a2,
        a4,
        {synthetic = true, silent = false}
    )

    a1._fireEventDispatchedSignal({synthetic = true, eventName = a2, target = a3, eventData = a4})

    return true
end

return u29