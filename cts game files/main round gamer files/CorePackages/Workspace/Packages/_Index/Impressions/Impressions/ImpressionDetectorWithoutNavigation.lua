-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Impressions.Impressions.ImpressionDetectorWithoutNavigation
-- Decompile time: 16.76 ms

local CollectionService = game:GetService("CollectionService")
local Parent = script:FindFirstAncestor("Impressions").Parent
local Roact = require(Parent.Roact)
local ArgCheck = require(Parent.ArgCheck)
local t = require(Parent.t)
local SharedFlags = require(Parent.SharedFlags)
local Constants = require(script.Parent.Constants)
local FFlagLuaAppUseScreenFillBoundsForFrameBoundsImpressions = SharedFlags.FFlagLuaAppUseScreenFillBoundsForFrameBoundsImpressions
local FFlagLuaAppSduiGameDwell = SharedFlags.FFlagLuaAppSduiGameDwell
local u35 = game:DefineFastFlag("LuaAppImpressionsSkipHiddenItems", false)
local v1 = Roact.PureComponent:extend("ImpressionsDetectorWithoutNavigation")
v1.validateProps = t.strictInterface({
    scanDebounceSeconds = t.optional(t.number),
    viewFillPercent = t.optional(t.number),
    parentRef = t.optional(t.table),
    impressionsTag = t.string,
    onRequestImpressionsSignal = t.table,
    viewPortBounds = t.strictInterface({min = t.Vector2, max = t.Vector2}),
    viewPortFillBounds = if not FFlagLuaAppUseScreenFillBoundsForFrameBoundsImpressions then
        nil
    else
        t.optional(
            t.strictInterface({min = t.Vector2, max = t.Vector2})
        ),
    filterImpressionFunc = t.optional(t.callback),
    onImpressionsDetected = t.union(t.callback, t.table),
    skipZeroSizes = t.optional(t.boolean),
    visibilityObserver = if not FFlagLuaAppSduiGameDwell then nil else t.optional(t.table),
    isFocused = t.optional(t.boolean),
    navigation = t.optional(t.table),
})
v1.defaultProps = {scanDebounceSeconds = 1, viewFillPercent = 0.25}

function v1.init(a1) -- Line: 56; upvalues: FFlagLuaAppSduiGameDwell (val), u35 (val)
    a1.isMounted = false
    a1.lastImpressionTick = nil
    a1.nextImpressionTick = nil

    if FFlagLuaAppSduiGameDwell then
        a1.visibilityObserverCleanup = nil
    end

    if u35 then
        a1.hiddenAncestorConnections = {}
    end
end

local function findHiddenAncestor(a1, a2) -- Line: 72; types: a1: userdata, a2: table
    local v1
    local v2 = {}
    local v3 = false
    local Parent = a1
    local v4 = a2

    while Parent ~= nil do
        if Parent:IsA("LayerCollector") then
            break
        end

        v1 = v4[Parent]

        if v1 ~= nil then
            v3 = v1
            break
        end

        table.insert(v2, Parent)

        if Parent:IsA("GuiObject") and not Parent.Visible then
            v3 = Parent
            break
        end

        Parent = Parent.Parent
    end

    for i, j in v2 do
        v4[j] = v3
    end

    return v3 or nil
end

function v1:_disconnectHiddenAncestors() -- Line: 95
    for i, j in self.hiddenAncestorConnections do
        j:Disconnect()
    end

    table.clear(self.hiddenAncestorConnections)
end

function v1:_rescanWhenShown(a2) -- Line: 103; types: self: table, a2: userdata
    local hiddenAncestorConnections = self.hiddenAncestorConnections

    if hiddenAncestorConnections[a2] ~= nil then
        return
    end

    hiddenAncestorConnections[a2] = ((a2:GetPropertyChangedSignal("Visible")):Once(function()
        -- Line: 108
        -- upvalues: hiddenAncestorConnections (val), a2 (val), self (val)
        hiddenAncestorConnections[a2] = nil
        ;(game:GetService("RunService")).Heartbeat:Once(function() -- Line: 110; upvalues: self (upval)
            self:_requestImpressions()
        end)
    end))
end

if FFlagLuaAppSduiGameDwell then
    function v1:_attachVisibilityObserver() -- Line: 117
        if self.props.visibilityObserver then
            self.visibilityObserverCleanup = self.props.visibilityObserver.attach(
                function() -- Line: 119; upvalues: self (val)
                    self:_requestImpressions()
                end,
                self.props.scanDebounceSeconds
            )
        end
    end
end

function v1:_boundingBoxIntersectsView(a2) -- Line: 126; upvalues: ArgCheck (val)
    if not a2 then
        return false
    end

    local viewPortBounds = self.props.viewPortBounds
    ArgCheck.assert(viewPortBounds ~= nil)

    if not viewPortBounds then
        return false
    end

    local AbsoluteSize = a2.AbsoluteSize
    local AbsolutePosition = a2.AbsolutePosition
    local v1 = AbsolutePosition + AbsoluteSize
    local v2 = false

    if viewPortBounds.min.X < v1.X then
        v2 = AbsolutePosition.X < viewPortBounds.max.X
    end

    local v3 = false

    if viewPortBounds.min.Y < v1.Y then
        v3 = AbsolutePosition.Y < viewPortBounds.max.Y
    end

    if v2 and v3 then
        return true
    end

    return false
end

function v1:_isInstanceVisible(a2)
    -- Line: 151
    -- upvalues: ArgCheck (val), FFlagLuaAppUseScreenFillBoundsForFrameBoundsImpressions (val)
    if not self:_boundingBoxIntersectsView(a2) then
        return false
    end

    local viewPortBounds = self.props.viewPortBounds
    ArgCheck.assert(viewPortBounds ~= nil)

    local v1 = FFlagLuaAppUseScreenFillBoundsForFrameBoundsImpressions and self.props.viewPortFillBounds
        or viewPortBounds
    local v2 = v1.max - v1.min

    if not (v2.X <= 0) and not (v2.Y <= 0) then
        local v3 = v2 * self.props.viewFillPercent
        local assert_2 = ArgCheck.assert
        v2 = false

        if 0 < v3.X then
            v2 = 0 < v3.Y
        end

        assert_2(v2)

        if not (v3.X <= 0) and not (v3.Y <= 0) then
            local v4, v5, v6, v7, v8, v9, v10, v11
            local AbsolutePosition = a2.AbsolutePosition
            local AbsoluteSize = a2.AbsoluteSize

            if not self.props.skipZeroSizes then
                v8 = AbsolutePosition + AbsoluteSize / 2
                v9 = AbsolutePosition + AbsoluteSize
                v10 = false

                if viewPortBounds.min.X < v8.X then
                    v10 = v8.X < viewPortBounds.max.X
                end

                v11 = false

                if viewPortBounds.min.Y < v8.Y then
                    v11 = v8.Y < viewPortBounds.max.Y
                end

                if v10 and v11 then
                    return true
                end

                v4 = AbsolutePosition:Max(viewPortBounds.min)
                v5 = v9:Min(viewPortBounds.max) - v4
                v6 = v3.X <= v5.X

                if v11 and v6 then
                    return true
                end

                v7 = v3.Y <= v5.Y

                if v10 and v7 then
                    return true
                end

                if v6 and v7 then
                    return true
                end

                return false
            end

            if AbsoluteSize.X ~= 0 and AbsoluteSize.Y ~= 0 then
                v8 = AbsolutePosition + AbsoluteSize / 2
                v9 = AbsolutePosition + AbsoluteSize
                v10 = false

                if viewPortBounds.min.X < v8.X then
                    v10 = v8.X < viewPortBounds.max.X
                end

                v11 = false

                if viewPortBounds.min.Y < v8.Y then
                    v11 = v8.Y < viewPortBounds.max.Y
                end

                if v10 and v11 then
                    return true
                end

                v4 = AbsolutePosition:Max(viewPortBounds.min)
                v5 = v9:Min(viewPortBounds.max) - v4
                v6 = v3.X <= v5.X

                if v11 and v6 then
                    return true
                end

                v7 = v3.Y <= v5.Y

                if v10 and v7 then
                    return true
                end

                if v6 and v7 then
                    return true
                end

                return false
            end

            return false
        end

        return false
    end

    return false
end

function v1:_calculateImpressions()
    -- Line: 224
    -- upvalues: u35 (val), FFlagLuaAppSduiGameDwell (val), CollectionService (val), Constants (val)
    -- upvalues: findHiddenAncestor (val), ArgCheck (val)
    local Attribute, ItemIndex, impressionsTag, v1, v2, v3, v4, v5, v6

    if not self.isMounted or self.props.isFocused == false then
        return
    end

    self.lastImpressionTick = tick()

    if u35 then
        self:_disconnectHiddenAncestors()
    end

    if self.props.parentRef == nil then
        impressionsTag = self.props.impressionsTag
        v4 = {}
        v5 = if not FFlagLuaAppSduiGameDwell then
            nil
        else
            if not self.props.visibilityObserver then nil else {}
        v6 = if not u35 then nil else {}
        v1 = self

        for i2, i3 in ipairs((CollectionService:GetTagged(impressionsTag))) do
            ItemIndex = Constants.ItemIndex
            Attribute = i3:GetAttribute(ItemIndex)

            if Attribute then
                v2 = i3:IsA("GuiObject") and v1:_isInstanceVisible(i3)

                if v2 and v6 ~= nil then
                    v3 = findHiddenAncestor(i3, v6)

                    if v3 ~= nil then
                        v1:_rescanWhenShown(v3)

                        v2 = false
                    end
                end

                if v2 then
                    if FFlagLuaAppSduiGameDwell and v5 then
                        table.insert(v5, Attribute)
                    end

                    if v1.props.filterImpressionFunc == nil
                        or v1.props.filterImpressionFunc(Attribute) then
                        table.insert(v4, Attribute)
                    end
                end
            end
        end

        if FFlagLuaAppSduiGameDwell and v5 then
            v1.props.visibilityObserver.sample(v5, true)
        end

        if #v4 > 0 then
            ArgCheck.assert(v1.props.onImpressionsDetected ~= nil)
            v1.props.onImpressionsDetected(v4)
        end

        return
    end

    local current = self.props.parentRef.current

    if current ~= nil and self:_boundingBoxIntersectsView(current) then
        impressionsTag = self.props.impressionsTag
        v4 = {}
        v5 = if not FFlagLuaAppSduiGameDwell then
            nil
        else
            if not self.props.visibilityObserver then nil else {}
        v6 = if not u35 then nil else {}
        v1 = self

        for i, v in ipairs((CollectionService:GetTagged(impressionsTag))) do
            ItemIndex = Constants.ItemIndex
            Attribute = v:GetAttribute(ItemIndex)

            if Attribute then
                v2 = v:IsA("GuiObject") and v1:_isInstanceVisible(v)

                if v2 and v6 ~= nil then
                    v3 = findHiddenAncestor(v, v6)

                    if v3 ~= nil then
                        v1:_rescanWhenShown(v3)

                        v2 = false
                    end
                end

                if v2 then
                    if FFlagLuaAppSduiGameDwell and v5 then
                        table.insert(v5, Attribute)
                    end

                    if v1.props.filterImpressionFunc == nil
                        or v1.props.filterImpressionFunc(Attribute) then
                        table.insert(v4, Attribute)
                    end
                end
            end
        end

        if FFlagLuaAppSduiGameDwell and v5 then
            v1.props.visibilityObserver.sample(v5, true)
        end

        if #v4 > 0 then
            ArgCheck.assert(v1.props.onImpressionsDetected ~= nil)
            v1.props.onImpressionsDetected(v4)
        end

        return
    end

    if FFlagLuaAppSduiGameDwell and self.props.visibilityObserver then
        self.props.visibilityObserver.sample(
            {},
            current ~= nil
        )
    end
end

function v1:_requestImpressions() -- Line: 289; upvalues: ArgCheck (val)
    if not self.isMounted
        or self.props.isFocused == false
        or self.nextImpressionTick ~= nil
        or not self.props.impressionsTag then
        return
    end

    local v1 = 0

    if self.lastImpressionTick ~= nil then
        self.nextImpressionTick = self.lastImpressionTick + self.props.scanDebounceSeconds
        v1 = self.nextImpressionTick - tick()
    end

    if v1 > 0 then
        task.delay(
            v1,
            function() -- Line: 311; upvalues: ArgCheck (upval), self (val)
                local assert = ArgCheck.assert
                local v1 = false

                if self.nextImpressionTick ~= nil then
                    v1 = self.nextImpressionTick < (tick())
                end

                assert(v1)

                self.nextImpressionTick = nil
                self:_calculateImpressions()
            end
        )
        return
    end

    self.nextImpressionTick = nil
    self:_calculateImpressions()
end

function v1.render(a1) -- Line: 323
    return nil
end

function v1.didMount(a1) -- Line: 327; upvalues: FFlagLuaAppSduiGameDwell (val)
    a1.isMounted = true

    if FFlagLuaAppSduiGameDwell then
        a1:_attachVisibilityObserver()
    end

    a1:_requestImpressions()

    if a1.props.onRequestImpressionsSignal then
        a1.onRequestImpressionsConnection = a1.props.onRequestImpressionsSignal:connect(function()
            -- Line: 334
            -- upvalues: a1 (val)
            a1:_requestImpressions()
        end)
    end
end

function v1.willUnmount(a1) -- Line: 340; upvalues: u35 (val), FFlagLuaAppSduiGameDwell (val)
    a1.isMounted = false

    if u35 then
        a1:_disconnectHiddenAncestors()
    end

    if FFlagLuaAppSduiGameDwell and a1.visibilityObserverCleanup then
        a1.visibilityObserverCleanup("teardown")

        a1.visibilityObserverCleanup = nil
    end

    if a1.onRequestImpressionsConnection ~= nil then
        a1.onRequestImpressionsConnection:disconnect()

        a1.onRequestImpressionsConnection = nil
    end
end

function v1.didUpdate(a1, a2, a3) -- Line: 355; upvalues: FFlagLuaAppSduiGameDwell (val)
    if FFlagLuaAppSduiGameDwell then
        if a2.visibilityObserver ~= a1.props.visibilityObserver then
            if a1.visibilityObserverCleanup then
                a1.visibilityObserverCleanup("collectionReplaced")

                a1.visibilityObserverCleanup = nil
            end

            a1:_attachVisibilityObserver()
        elseif a1.props.visibilityObserver and a2.isFocused ~= a1.props.isFocused then
            a1.props.visibilityObserver.focusChanged(a1.props.isFocused ~= false)
        end
    end

    a1:_requestImpressions()
end

return v1