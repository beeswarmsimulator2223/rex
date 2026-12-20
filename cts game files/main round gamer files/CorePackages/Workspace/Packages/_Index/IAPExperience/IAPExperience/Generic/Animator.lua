-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.IAPExperience.IAPExperience.Generic.Animator
-- Decompile time: 5.85 ms

local LocalizationService = game:GetService("LocalizationService")
local Parent_2 = script.Parent.Parent
local Parent = Parent_2.Parent
local Localization = require(Parent.RobloxAppLocales).Localization
local LocaleProvider = require(Parent_2.Locale.LocaleProvider)
local LocalizationProvider = require(Parent.Localization).LocalizationProvider
local Roact = require(Parent.Roact)
local Otter = require(Parent.Otter)
local v1 = Roact.Component:extend(script.Name)
local u33 = {dampingRatio = 1, frequency = 1.6}

function v1.init(a1) -- Line: 35; upvalues: Roact (val), Otter (val), u33 (val)
    a1.state = {shouldRenderChildren = a1.props.shouldShow}
    local v1, v2 = Roact.createBinding(1)
    a1.motor = Otter.createSingleMotor(1)

    a1.motor:start()
    a1.motor:onStep(v2)

    a1.animationProgress = v1
    a1.motor:onComplete(function() -- Line: 48; upvalues: a1 (val)
        local props = a1.props

        if props.shouldShow then
            if props.onShown == nil then
                return
            end

            props.onShown()

            return
        end

        a1:setState({shouldRenderChildren = false})

        if props.onHidden ~= nil then
            props.onHidden()
        end
    end)

    local v3 = if not a1.props.shouldShow then 1 else 0

    if a1.props.skipAnimation then
        a1.motor:setGoal((Otter.instant(v3)))
        return
    end

    a1.motor:setGoal((Otter.spring(v3, u33)))
end

function v1.didUpdate(a1, a2, a3) -- Line: 72; upvalues: Otter (val), u33 (val); types: a1: table, a2: table
    local props = a1.props

    if a2.shouldShow ~= props.shouldShow then
        if props.shouldShow then
            a1:setState({shouldRenderChildren = props.shouldShow})
        end

        local v1 = if not a1.props.shouldShow then 1 else 0

        if a1.props.skipAnimation then
            a1.motor:setGoal((Otter.instant(v1)))
            return
        end

        a1.motor:setGoal((Otter.spring(v1, u33)))
    end
end

function v1.willUnmount(a1) -- Line: 90
    a1.motor:destroy()
end

function v1:renderWithoutLocale() -- Line: 94; upvalues: Roact (val)
    local props = self.props

    if not props.shouldAnimate then
        if props.shouldShow then
            return props.renderChildren()
        end

        return nil
    end

    local createElement = Roact.createElement
    local v1 = {BorderSizePixel = 0, BackgroundTransparency = 1, Size = UDim2.new(1, 0, 1, 0)}
    v1.Position = self.animationProgress:map(function(a1) -- Line: 102; upvalues: props (val)
        if props.animateDown then
            return UDim2.new(0, 0, -1 * a1, 0)
        end

        return UDim2.new(0, 0, 1 * a1, 0)
    end)
    v1.ZIndex = props.ZIndex

    return createElement("Frame", v1, self.state.shouldRenderChildren and props.renderChildren() or nil)
end

function v1.render(a1)
    -- Line: 120
    -- upvalues: Roact (val), LocaleProvider (val), LocalizationService (val), LocalizationProvider (val)
    -- upvalues: Localization (val)
    return Roact.createElement(
        LocaleProvider,
        {locale = LocalizationService and LocalizationService.RobloxLocaleId},
        {
            Roact.createElement(
                LocalizationProvider,
                {localization = Localization.new(LocalizationService.RobloxLocaleId)},
                {a1:renderWithoutLocale()}
            ),
        }
    )
end

return v1