-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceAnalytics.AvatarExperienceAnalytics.AvatarExperienceImpressionsDetector
-- Decompile time: 25.71 ms

local Parent = script:FindFirstAncestor("AvatarExperienceAnalytics").Parent
local Roact = require(Parent.Roact)
local RoactRodux = require(Parent.RoactRodux)
local ArgCheck = require(Parent.ArgCheck)
local t = require(Parent.t)
local FFlagUseNavigationSelectors = require(Parent.SharedFlags).FFlagUseNavigationSelectors
local Selectors = require(Parent.NavigationRodux).Selectors
local FFlagSignalsNavP3gAvatarExperience = require(Parent.SharedFlags).FFlagSignalsNavP3gAvatarExperience
local FFlagAXCatalogUseViewRecycler = require(Parent.AvatarExperienceFlags).FFlagAXCatalogUseViewRecycler
local ViewRecyclerImpressionsUtils = require(script.Parent.Utils.ViewRecyclerImpressionsUtils)
local React = require(Parent.React)
local Cryo = require(Parent.Cryo)
local useSignalState = require(Parent.SignalsReact).useSignalState
local GetLegacyNavigationStore = if not FFlagSignalsNavP3gAvatarExperience then
    nil
else
    require(Parent.NavigationRodux).GetLegacyNavigationStore
local v1 = Roact.PureComponent:extend("AvatarExperienceImpressionsDetector")

local function v2(a1) -- Line: 28; upvalues: FFlagUseNavigationSelectors (val), Selectors (val)
    if FFlagUseNavigationSelectors then
        return Selectors.selectCurrentPageName(a1)
    end

    local history = a1.Navigation.history
    local v1 = history[#history]

    return v1[#v1].name
end

v1.validateProps = t.strictInterface({
    scanDebounceSeconds = t.optional(t.number),
    viewFillPercent = t.optional(t.number),
    parentRef = t.optional(t.table),
    onRequestImpressionsSignal = t.table,
    viewPortBounds = t.strictInterface({min = t.Vector2, max = t.Vector2}),
    appPage = t.optional(t.string),
    currentPage = t.optional(t.string),
    pageEligible = if not FFlagSignalsNavP3gAvatarExperience then nil else t.optional(t.boolean),
    pageFilter = t.optional(t.callback),
    collectObjectsFunc = t.optional(t.callback),
    filterImpressionFunc = t.optional(t.callback),
    onImpressionsDetected = t.union(t.callback, t.table),
})
v1.defaultProps = {scanDebounceSeconds = 1, viewFillPercent = 0.25}

function v1.init(a1) -- Line: 68
    a1.isMounted = false
    a1.lastImpressionTick = nil
    a1.nextImpressionTick = nil
end

function v1:_isInstanceVisible(a2) -- Line: 74; upvalues: ArgCheck (val)
    if not a2 then
        return false
    end

    local viewPortBounds = self.props.viewPortBounds
    ArgCheck.assert(viewPortBounds ~= nil)

    if not viewPortBounds then
        return false
    end

    local v1 = viewPortBounds.max - viewPortBounds.min
    ArgCheck.assert(0 < v1.X)
    ArgCheck.assert(0 < v1.Y)

    local v2 = v1 * self.props.viewFillPercent
    local assert_4 = ArgCheck.assert
    local v3 = false

    if 0 < v2.X then
        v3 = 0 < v2.Y
    end

    assert_4(v3)

    if not (v2.X <= 0) and not (v2.Y <= 0) then
        if not (a2.AbsoluteSize.X <= 0) and not (a2.AbsoluteSize.Y <= 0) then
            local AbsolutePosition = a2.AbsolutePosition
            v3 = AbsolutePosition + a2.AbsoluteSize / 2
            local v4 = AbsolutePosition + a2.AbsoluteSize
            local v5 = false

            if viewPortBounds.min.X < v3.X then
                v5 = v3.X < viewPortBounds.max.X
            end

            local v6 = false

            if viewPortBounds.min.Y < v3.Y then
                v6 = v3.Y < viewPortBounds.max.Y
            end

            if v5 and v6 then
                return true
            end

            local v7 = AbsolutePosition:Max(viewPortBounds.min)
            local v8 = v4:Min(viewPortBounds.max) - v7
            local v9 = v2.X <= v8.X

            if v6 and v9 then
                return true
            end

            local v10 = v2.Y <= v8.Y

            if v5 and v10 then
                return true
            end

            if v9 and v10 then
                return true
            end

            return false
        end

        return false
    end

    return false
end

function v1._defaultObjectCollector(a1) -- Line: 142
    return a1:GetChildren()
end

function v1:_calculateImpressions()
    -- Line: 146
    -- upvalues: FFlagSignalsNavP3gAvatarExperience (val), FFlagAXCatalogUseViewRecycler (val)
    -- upvalues: ViewRecyclerImpressionsUtils (val), ArgCheck (val)
    local parentRef, v1, v2, v3, v4

    if not self.isMounted then
        return
    end

    if self.props.pageFilter then
        if not self.props.pageFilter(self.props.currentPage) then
            return
        end

        parentRef = self.props.parentRef and self.props.parentRef.current

        if parentRef and self:_isInstanceVisible(parentRef) then
            self.lastImpressionTick = tick()
            v1 = {}
            v2 = (self.props.collectObjectsFunc or self._defaultObjectCollector)(parentRef)

            if v2 then
                v3 = nil
                v4 = nil

                for m, i5 in v2, v3, v4 do
                    if i5:IsA("GuiObject") and self:_isInstanceVisible(i5) then
                        if not FFlagAXCatalogUseViewRecycler
                            or not ViewRecyclerImpressionsUtils.isInHiddenRow(i5, parentRef) then
                            if self.props.filterImpressionFunc == nil
                                or self.props.filterImpressionFunc(i5) then
                                table.insert(v1, i5)
                            end
                        end
                    end
                end
            end

            if #v1 > 0 then
                ArgCheck.assert(self.props.onImpressionsDetected ~= nil)
                self.props.onImpressionsDetected(v1)
            end

            return
        end

        return
    end

    if FFlagSignalsNavP3gAvatarExperience then
        if not self.props.pageEligible then
            return
        end

        parentRef = self.props.parentRef and self.props.parentRef.current

        if parentRef and self:_isInstanceVisible(parentRef) then
            self.lastImpressionTick = tick()
            v1 = {}
            v2 = (self.props.collectObjectsFunc or self._defaultObjectCollector)(parentRef)

            if v2 then
                v3 = nil
                v4 = nil

                for k, n in v2, v3, v4 do
                    if n:IsA("GuiObject") and self:_isInstanceVisible(n) then
                        if not FFlagAXCatalogUseViewRecycler
                            or not ViewRecyclerImpressionsUtils.isInHiddenRow(n, parentRef) then
                            if self.props.filterImpressionFunc == nil
                                or self.props.filterImpressionFunc(n) then
                                table.insert(v1, n)
                            end
                        end
                    end
                end
            end

            if #v1 > 0 then
                ArgCheck.assert(self.props.onImpressionsDetected ~= nil)
                self.props.onImpressionsDetected(v1)
            end

            return
        end

        return
    end

    if self.props.appPage ~= self.props.currentPage then
        return
    end

    parentRef = self.props.parentRef and self.props.parentRef.current

    if parentRef and self:_isInstanceVisible(parentRef) then
        self.lastImpressionTick = tick()
        v1 = {}
        v2 = (self.props.collectObjectsFunc or self._defaultObjectCollector)(parentRef)

        if v2 then
            v3 = nil
            v4 = nil

            for i, j in v2, v3, v4 do
                if j:IsA("GuiObject") and self:_isInstanceVisible(j) then
                    if not FFlagAXCatalogUseViewRecycler
                        or not ViewRecyclerImpressionsUtils.isInHiddenRow(j, parentRef) then
                        if self.props.filterImpressionFunc == nil
                            or self.props.filterImpressionFunc(j) then
                            table.insert(v1, j)
                        end
                    end
                end
            end
        end

        if #v1 > 0 then
            ArgCheck.assert(self.props.onImpressionsDetected ~= nil)
            self.props.onImpressionsDetected(v1)
        end
    end
end

function v1:_requestImpressions() -- Line: 196; upvalues: ArgCheck (val)
    if not self.isMounted or self.nextImpressionTick ~= nil then
        return
    end

    if self.props.parentRef and self.props.parentRef.current then
        local v1 = 0

        if self.lastImpressionTick ~= nil then
            self.nextImpressionTick = self.lastImpressionTick + self.props.scanDebounceSeconds
            v1 = self.nextImpressionTick - tick()
        end

        if v1 > 0 then
            task.delay(
                v1,
                function() -- Line: 215; upvalues: ArgCheck (upval), self (val)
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
end

function v1.render(a1) -- Line: 227
    return nil
end

function v1.didMount(a1) -- Line: 231
    a1.isMounted = true
    a1:_requestImpressions()

    if a1.props.onRequestImpressionsSignal then
        a1.onRequestImpressionsConnection = a1.props.onRequestImpressionsSignal:connect(function()
            -- Line: 235
            -- upvalues: a1 (val)
            a1:_requestImpressions()
        end)
    end
end

function v1.willUnmount(a1) -- Line: 241
    a1.isMounted = false

    if a1.onRequestImpressionsConnection ~= nil then
        a1.onRequestImpressionsConnection:disconnect()

        a1.onRequestImpressionsConnection = nil
    end
end

function v1.didUpdate(a1, a2, a3) -- Line: 249
    a1:_requestImpressions()
end

if not FFlagSignalsNavP3gAvatarExperience then
    return (RoactRodux.connect(function(a1, a2)
        -- Line: 268
        -- upvalues: FFlagUseNavigationSelectors (val), Selectors (val)
        local name
        local v1 = {}

        if not FFlagUseNavigationSelectors then
            local history = a1.Navigation.history
            local v2 = history[#history]
            name = v2[#v2].name
        else
            name = Selectors.selectCurrentPageName(a1)
        end

        v1.currentPage = name

        return v1
    end)(v1))
end

local u129 = v1

return function(a1)
    -- Line: 255
    -- upvalues: GetLegacyNavigationStore (val), useSignalState (val), React (val), u129 (val), Cryo (val)
    local v1 = useSignalState((GetLegacyNavigationStore(false)).getCurrentPageName)
    return React.createElement(
        u129,
        Cryo.Dictionary.union(
            a1,
            if not a1.pageFilter then {pageEligible = a1.appPage == v1} else {currentPage = v1}
        )
    )
end