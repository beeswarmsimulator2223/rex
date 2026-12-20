-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Impressions.Impressions.ImpressionsDetector
-- Decompile time: 9.98 ms

local CollectionService = game:GetService("CollectionService")
local Parent = script:FindFirstAncestor("Impressions").Parent
local Roact = require(Parent.Roact)
local ArgCheck = require(Parent.ArgCheck)
local t = require(Parent.t)
local withNavigationFocus = require(Parent.RoactNavigation).withNavigationFocus
local SharedFlags = require(Parent.SharedFlags)
local FFlagLuaAppUseScreenFillBoundsForFrameBoundsImpressions = SharedFlags.FFlagLuaAppUseScreenFillBoundsForFrameBoundsImpressions
local FFlagEnableOnScreenAPIIntegration = SharedFlags.FFlagEnableOnScreenAPIIntegration
local Constants = require(script.Parent.Constants)
local ImpressionDetectorWithoutNavigation = require(script.Parent.ImpressionDetectorWithoutNavigation)
local v1 = Roact.PureComponent:extend("ImpressionsDetector")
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
    isFocused = t.boolean,
    navigation = t.table,
})
v1.defaultProps = {scanDebounceSeconds = 1, viewFillPercent = 0.25}

function v1.init(a1) -- Line: 56
    a1.isMounted = false
    a1.lastImpressionTick = nil
    a1.nextImpressionTick = nil
end

function v1:_boundingBoxIntersectsView(a2) -- Line: 62; upvalues: ArgCheck (val)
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
    -- Line: 87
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

function v1:_calculateImpressions() -- Line: 160; upvalues: CollectionService (val), Constants (val), ArgCheck (val)
    local Attribute, ItemIndex, v1, v2

    if not self.isMounted or not self.props.isFocused then
        return
    end

    self.lastImpressionTick = tick()

    if self.props.parentRef == nil then
        v2 = {}
        v1 = self

        for i2, i3 in ipairs((CollectionService:GetTagged(self.props.impressionsTag))) do
            ItemIndex = Constants.ItemIndex
            Attribute = i3:GetAttribute(ItemIndex)

            if Attribute and i3:IsA("GuiObject") and v1:_isInstanceVisible(i3) then
                if v1.props.filterImpressionFunc == nil
                    or v1.props.filterImpressionFunc(Attribute) then
                    table.insert(v2, Attribute)
                end
            end
        end

        if #v2 > 0 then
            ArgCheck.assert(v1.props.onImpressionsDetected ~= nil)
            v1.props.onImpressionsDetected(v2)
        end

        return
    end

    local current = self.props.parentRef.current

    if current ~= nil and self:_boundingBoxIntersectsView(current) then
        v2 = {}
        v1 = self

        for i, v in ipairs((CollectionService:GetTagged(self.props.impressionsTag))) do
            ItemIndex = Constants.ItemIndex
            Attribute = v:GetAttribute(ItemIndex)

            if Attribute and v:IsA("GuiObject") and v1:_isInstanceVisible(v) then
                if v1.props.filterImpressionFunc == nil
                    or v1.props.filterImpressionFunc(Attribute) then
                    table.insert(v2, Attribute)
                end
            end
        end

        if #v2 > 0 then
            ArgCheck.assert(v1.props.onImpressionsDetected ~= nil)
            v1.props.onImpressionsDetected(v2)
        end
    end
end

function v1:_requestImpressions() -- Line: 199; upvalues: ArgCheck (val)
    if not self.isMounted
        or not self.props.isFocused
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
            function() -- Line: 222; upvalues: ArgCheck (upval), self (val)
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

function v1.render(a1) -- Line: 234
    return nil
end

function v1.didMount(a1) -- Line: 238
    a1.isMounted = true
    a1:_requestImpressions()

    if a1.props.onRequestImpressionsSignal then
        a1.onRequestImpressionsConnection = a1.props.onRequestImpressionsSignal:connect(function()
            -- Line: 242
            -- upvalues: a1 (val)
            a1:_requestImpressions()
        end)
    end
end

function v1.willUnmount(a1) -- Line: 248
    a1.isMounted = false

    if a1.onRequestImpressionsConnection ~= nil then
        a1.onRequestImpressionsConnection:disconnect()

        a1.onRequestImpressionsConnection = nil
    end
end

function v1.didUpdate(a1, a2, a3) -- Line: 256
    a1:_requestImpressions()
end

if not FFlagEnableOnScreenAPIIntegration then
    return (withNavigationFocus(ImpressionDetectorWithoutNavigation))
end

local useIsRouteOnScreen = require(Parent.RobloxAppNavigation).useIsRouteOnScreen

return function(a1)
    -- Line: 262
    -- upvalues: useIsRouteOnScreen (val), Roact (val), ImpressionDetectorWithoutNavigation (val)
    local v1 = useIsRouteOnScreen()

    if v1 == a1.isFocused then
        return Roact.createElement(ImpressionDetectorWithoutNavigation, a1)
    end

    local v2 = table.clone(a1)
    v2.isFocused = v1

    return Roact.createElement(ImpressionDetectorWithoutNavigation, v2)
end