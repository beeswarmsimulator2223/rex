-- Script path: game:GetService("CoreGui").RobloxGui.Modules.TopBar.Components.Presentation.HurtOverlay
-- Decompile time: 10.16 ms

local CorePackages = game:GetService("CorePackages")
local CoreGui = game:GetService("CoreGui")
local StarterGui = game:GetService("StarterGui")
local Roact = require(CorePackages.Packages.Roact)
local RoactRodux = require(CorePackages.Packages.RoactRodux)
local t = require(CorePackages.Packages.t)
local Signals = require(CorePackages.Packages.Signals)
local Otter = require(CorePackages.Packages.Otter)
local RobloxGui = CoreGui:WaitForChild("RobloxGui")
local CachedPolicyService = require(CorePackages.Workspace.Packages.CachedPolicyService)

RobloxGui:FindFirstChild("Modules"):FindFirstChild("Common")

local Parent_3 = script.Parent.Parent.Parent
local Constants = require(Parent_3.Constants)
local CoreGuiCommon = require(CorePackages.Workspace.Packages.CoreGuiCommon)
local FFlagTopBarSignalizeHealthBar = CoreGuiCommon.Flags.FFlagTopBarSignalizeHealthBar
local FFlagUseNewHurtOverlayImage = CoreGuiCommon.Flags.FFlagUseNewHurtOverlayImage
local FFlagUseNewHurtOverlayAnimation = CoreGuiCommon.Flags.FFlagUseNewHurtOverlayAnimation
local u70 = {frequency = 0.75, dampingRatio = 1}
local u75 = Color3.fromRGB(187, 0, 4)
local u80 = Color3.new(1, 1, 1)
local v1 = Roact.PureComponent:extend("HurtOverlay")
v1.validateProps = t.strictInterface(
    if not FFlagTopBarSignalizeHealthBar then
        {
            healthEnabled = t.boolean,
            health = t.number,
            maxHealth = t.number,
            isDead = t.boolean,
        }
    else
        {}
)

function v1.init(a1)
    -- Line: 46
    -- upvalues: Roact (val), FFlagUseNewHurtOverlayAnimation (val), FFlagTopBarSignalizeHealthBar (val)
    -- upvalues: Constants (val), Otter (val), u70 (val), CoreGuiCommon (val), Signals (val), StarterGui (val)
    local v1, v2 = Roact.createBinding(0)
    a1.animationBinding = v1
    a1.animationBindingUpdate = v2

    if not FFlagUseNewHurtOverlayAnimation then
        a1.positionBinding = a1.animationBinding:map(function(a1) -- Line: 51
            return UDim2.new(-10 * a1, 0, -10 * a1, 0)
        end)
        a1.sizeBinding = a1.animationBinding:map(function(a1) -- Line: 54
            return UDim2.new(1 + 19 * a1, 0, 1 + 19 * a1, 0)
        end)
    end

    if not FFlagTopBarSignalizeHealthBar then
        a1.state = {isAnimating = false}
    else
        v1, v2 = Roact.createBinding(false)
        a1.isAnimating = v1
        a1.setIsAnimating = v2
        v1, v2 = Roact.createBinding(Constants.InitialHealth)
        a1.health = v1
        a1.setHealth = v2
        v1, v2 = Roact.createBinding(Constants.InitialHealth)
        a1.maxHealth = v1
        a1.setMaxHealth = v2
        v1, v2 = Roact.createBinding(false)
        a1.isDead = v1
        a1.setIsDead = v2
        a1.prevHealth = a1.health:getValue()
        a1.prevIsDead = a1.isDead:getValue()
        a1.showHurtOverlay = (Roact.joinBindings({a1.isAnimating, a1.health, a1.maxHealth, a1.isDead})):map(function(a1_2)
            -- Line: 67
            -- upvalues: a1 (val), Constants (upval), FFlagUseNewHurtOverlayAnimation (upval), Otter (upval)
            -- upvalues: u70 (upval)
            local v1 = a1_2[1]
            local v2 = a1_2[2]
            local v3 = a1_2[3]
            local v4 = a1_2[4]
            local prevHealth = a1.prevHealth
            local prevIsDead = a1.prevIsDead
            a1.prevHealth = v2
            a1.prevIsDead = v4

            if v2 < prevHealth then
                if v4 and prevIsDead then
                    return v1
                end

                local v5 = (prevHealth - v2) / v3

                if Constants.HealthPercentForOverlay <= v5 then
                    if not FFlagUseNewHurtOverlayAnimation then
                        a1.motor:setGoal((Otter.instant(0)))
                        a1.motor:step(0)

                        local v6 = u70
                        a1.motor:setGoal((Otter.spring(1, v6)))
                        a1.motor:start()
                        a1.setIsAnimating(true)
                    else
                        a1.setIsAnimating(true)

                        a1.motor:setGoal(
                            (Otter.ease(
                                0,
                                {duration = 0.1}
                            ))
                        )

                        a1.motor:start()
                    end

                    return true
                end
            end

            return v1
        end)

        if CoreGuiCommon.Stores.GetLocalHumanoidStore then
            a1.localHumanoidStore = CoreGuiCommon.Stores.GetLocalHumanoidStore(false)
            a1.disposeHealthConnection = Signals.createEffect(function(a1_2)
                -- Line: 104
                -- upvalues: a1 (val), Constants (upval)
                local v1 = a1.localHumanoidStore.getHealthValue(a1_2)
                a1.setHealth(v1.health or Constants.InitialHealth)
                a1.setMaxHealth(v1.maxHealth or Constants.InitialHealth)
                a1.setIsDead(v1.isDead)
            end)
        end
    end

    v2 = if not FFlagUseNewHurtOverlayAnimation then 0 else 1
    a1.motor = Otter.createSingleMotor(v2)

    a1.motor:onStep(function(a1_2) -- Line: 119; upvalues: a1 (val)
        a1.animationBindingUpdate(a1_2)
    end)

    a1.motor:onComplete(
        if not FFlagUseNewHurtOverlayAnimation then
            function() -- Line: 138; upvalues: FFlagTopBarSignalizeHealthBar (upval), a1 (val)
                if FFlagTopBarSignalizeHealthBar then
                    a1.setIsAnimating(false)
                    return
                end

                a1:setState({isAnimating = false})
            end
        else
            function(a1_2) -- Line: 123; upvalues: a1 (val), Otter (upval), FFlagTopBarSignalizeHealthBar (upval)
                if a1_2 == 0 then
                    a1.motor:setGoal(
                        (Otter.ease(
                            1,
                            {duration = 0.5}
                        ))
                    )

                    a1.motor:start()

                    return
                end

                if a1_2 == 1 then
                    if FFlagTopBarSignalizeHealthBar then
                        a1.setIsAnimating(false)
                        return
                    end

                    a1:setState({isAnimating = false})
                end
            end
    )

    if FFlagTopBarSignalizeHealthBar then
        local function getHealthEnabled() -- Line: 149; upvalues: StarterGui (upval)
            return StarterGui:GetCoreGuiEnabled(Enum.CoreGuiType.Health)
        end

        a1.coreGuiChangedSignalConn = StarterGui.CoreGuiChangedSignal:Connect(function(a1_2, a2)
            -- Line: 154
            -- upvalues: a1 (val)
            -- types: a2: boolean
            if a1_2 == Enum.CoreGuiType.Health or a1_2 == Enum.CoreGuiType.All then
                a1:setState({mountHurtOverlay = a2})
            end
        end)

        a1:setState({mountHurtOverlay = StarterGui:GetCoreGuiEnabled(Enum.CoreGuiType.Health)})
    end
end

function v1:renderOverlay()
    -- Line: 168
    -- upvalues: FFlagTopBarSignalizeHealthBar (val), FFlagUseNewHurtOverlayImage (val), u75 (val)
    -- upvalues: CachedPolicyService (val), u80 (val), Roact (val), FFlagUseNewHurtOverlayAnimation (val)
    local v1 = nil

    if not FFlagTopBarSignalizeHealthBar then
        v1 = self.props.healthEnabled and self.state.isAnimating
    end

    local v2 = u75

    if CachedPolicyService:IsSubjectToChinaPolicies() then
        v2 = u80
    end

    local createElement = Roact.createElement
    local v3 = {
        BackgroundTransparency = 1,
        Visible = if not FFlagTopBarSignalizeHealthBar then v1 else self.showHurtOverlay,
        Image = if not FFlagUseNewHurtOverlayImage then
            "rbxasset://textures/ui/TopBar/WhiteOverlayAsset.png"
        else
            "rbxasset://textures/ui/TopBar/HurtOverlayAsset.png",
        ImageColor3 = v2,
        ImageTransparency = if not FFlagUseNewHurtOverlayAnimation then nil else self.animationBinding,
    }
    local sizeBinding = if not FFlagUseNewHurtOverlayAnimation then
        self.sizeBinding
    else
        UDim2.fromScale(1, 1)
    v3.Size = sizeBinding
    v3.AnchorPoint = if not FFlagUseNewHurtOverlayAnimation then nil else Vector2.new(0.5, 0.5)
    local positionBinding = if not FFlagUseNewHurtOverlayAnimation then
        self.positionBinding
    else
        UDim2.fromScale(0.5, 0.5)
    v3.Position = positionBinding

    return createElement("ImageLabel", v3)
end

function v1.render(a1) -- Line: 194; upvalues: FFlagTopBarSignalizeHealthBar (val)
    if not FFlagTopBarSignalizeHealthBar then
        return a1:renderOverlay()
    end

    if a1.state.mountHurtOverlay then
        return (a1:renderOverlay())
    end

    return nil
end

function v1.didUpdate(a1, a2, a3)
    -- Line: 202
    -- upvalues: FFlagTopBarSignalizeHealthBar (val), Constants (val), Otter (val), u70 (val)
    if FFlagTopBarSignalizeHealthBar then
        return
    end

    if a1.props.health < a2.health then
        if not a1.props.isDead then
            if Constants.HealthPercentForOverlay
                <= (a2.health - a1.props.health) / a1.props.maxHealth then
                a1.motor:setGoal((Otter.instant(0)))
                a1.motor:step(0)
                a1.motor:setGoal((Otter.spring(1, u70)))
                a1.motor:start()
                a1:setState({isAnimating = true})
            end
        elseif not a2.isDead
            and Constants.HealthPercentForOverlay
                <= (a2.health - a1.props.health) / a1.props.maxHealth then
            a1.motor:setGoal((Otter.instant(0)))
            a1.motor:step(0)
            a1.motor:setGoal((Otter.spring(1, u70)))
            a1.motor:start()
            a1:setState({isAnimating = true})
        end
    end
end

if FFlagTopBarSignalizeHealthBar then
    function v1.onUnmount(a1) -- Line: 224
        a1.coreGuiChangedSignalConn:Disconnect()
        a1.disposeHealthConnection()
    end
end

if FFlagTopBarSignalizeHealthBar then
    return v1
end

return RoactRodux.UNSTABLE_connect2(
    function(a1) -- Line: 230
        return {
            health = a1.health.currentHealth,
            maxHealth = a1.health.maxHealth,
            isDead = a1.health.isDead,
            healthEnabled = a1.coreGuiEnabled[Enum.CoreGuiType.Health],
        }
    end,
    nil
)(v1)