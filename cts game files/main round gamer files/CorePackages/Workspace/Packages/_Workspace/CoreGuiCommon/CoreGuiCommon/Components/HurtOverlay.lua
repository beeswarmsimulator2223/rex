-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CoreGuiCommon.CoreGuiCommon.Components.HurtOverlay
-- Decompile time: 7.50 ms

local StarterGui = game:GetService("StarterGui")
local CoreGuiCommon = script:FindFirstAncestor("CoreGuiCommon")
local Parent = CoreGuiCommon.Parent
local Constants = require(CoreGuiCommon.Constants)
local CachedPolicyService = require(Parent.CachedPolicyService)
local Foundation = require(Parent.Foundation)
local Motion = require(Parent.Motion)
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local FFlagUseNewHurtOverlayImage = require(CoreGuiCommon.Flags).FFlagUseNewHurtOverlayImage
local FFlagUseNewHurtOverlayAnimation = require(CoreGuiCommon.Flags).FFlagUseNewHurtOverlayAnimation
local GetLocalHumanoidStore = require(CoreGuiCommon.Stores).GetLocalHumanoidStore
local Image = Foundation.Image
local u49 = Color3.fromRGB(187, 0, 4)
local u54 = Color3.new(1, 1, 1)
local u55 = {}
u55.showOverlay = Motion.createState(
    {
        transparency = 0,
        size = if not FFlagUseNewHurtOverlayAnimation then UDim2.fromScale(1.5, 1.5) else nil,
    },
    {
        default = Motion.transition(
            Motion.TransitionPreset.Default,
            {duration = if not FFlagUseNewHurtOverlayAnimation then 0 else 0.1}
        ),
    }
)
u55.hideOverlay = Motion.createState(
    {
        transparency = 1,
        size = if not FFlagUseNewHurtOverlayAnimation then UDim2.fromScale(3, 3) else nil,
    },
    {
        default = Motion.transition(
            Motion.TransitionPreset.Default,
            {duration = if not FFlagUseNewHurtOverlayAnimation then 0.3 else 0.5}
        ),
    }
)

function HurtOverlay(a1)
    -- Line: 51
    -- upvalues: StarterGui (val), Motion (val), u55 (val), React (val), SignalsReact (val), GetLocalHumanoidStore (val)
    -- upvalues: Signals (val), Constants (val), FFlagUseNewHurtOverlayImage (val), u49 (val), CachedPolicyService (val)
    -- upvalues: u54 (val), Image (val), FFlagUseNewHurtOverlayAnimation (val)
    -- types: a1: table
    local mockStarterGui = a1.mockStarterGui

    if not mockStarterGui then
        mockStarterGui = StarterGui
    end

    local v1, u8 = Motion.useMotion(u55.hideOverlay)
    local v2, u17 = React.useState(mockStarterGui:GetCoreGuiEnabled(Enum.CoreGuiType.Health))
    local u21 = SignalsReact.useSignalState(GetLocalHumanoidStore)
    local u27 = React.useRef(u21.getHealthValue(false))
    local v3 = {u21}

    React.useEffect(
        function()
            -- Line: 60
            -- upvalues: Signals (upval), u21 (val), u27 (val), Constants (upval), u8 (val), u55 (upval)
            -- upvalues: mockStarterGui (val), u17 (val)
            local u3 = Signals.createEffect(function(a1)
                -- Line: 61
                -- upvalues: u21 (upval), u27 (upval), Constants (upval), u8 (upval), u55 (upval)
                local v1 = u21.getHealthValue(a1)
                local current = u27.current
                u27.current = v1

                if v1.health and v1.maxHealth and current.health then
                    if v1.isDead and current.isDead then
                        return
                    end

                    if (current.health - v1.health) / v1.maxHealth
                        < Constants.HealthPercentForOverlay then
                        return
                    end

                    u8(
                        u55.showOverlay,
                        {
                            onAnimationComplete = function(a1) -- Line: 79; upvalues: u8 (upval), u55 (upval)
                                if a1 == true then
                                    u8(u55.hideOverlay)
                                end
                            end,
                        }
                    )
                end
            end)
            local u9 = mockStarterGui.CoreGuiChangedSignal:Connect(function(a1, a2)
                -- Line: 88
                -- upvalues: u17 (upval)
                -- types: a2: boolean
                if a1 == Enum.CoreGuiType.Health or a1 == Enum.CoreGuiType.All then
                    u17(a2)
                end
            end)

            return function() -- Line: 95; upvalues: u3 (val), u9 (val)
                u3()
                u9:Disconnect()
            end
        end,
        v3
    )

    local v4 = if not FFlagUseNewHurtOverlayImage then
        "rbxasset://textures/ui/TopBar/WhiteOverlayAsset.png"
    else
        "rbxasset://textures/ui/TopBar/HurtOverlayAsset.png"
    local u42 = u49

    if CachedPolicyService:IsSubjectToChinaPolicies() then
        u42 = u54
    end

    if not v2 then
        v3 = nil
    else
        local createElement = React.createElement
        local v5 = {
            tag = "anchor-center-center position-center-center",
            testId = "hurt-overlay",
            Image = v4,
            imageStyle = v1.transparency:map(function(a1) -- Line: 114; upvalues: u42 (ref)
                return {Color3 = u42, Transparency = a1}
            end),
            ScaleType = Enum.ScaleType.Crop,
        }
        local size = if not FFlagUseNewHurtOverlayAnimation then v1.size else UDim2.fromScale(1, 1)
        v5.Size = size
        v3 = createElement(Image, v5)
    end

    return v3
end

return React.memo(HurtOverlay)