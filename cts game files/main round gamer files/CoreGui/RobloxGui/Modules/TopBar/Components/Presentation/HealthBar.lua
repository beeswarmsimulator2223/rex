-- Script path: game:GetService("CoreGui").RobloxGui.Modules.TopBar.Components.Presentation.HealthBar
-- Decompile time: 15.48 ms

local CorePackages = game:GetService("CorePackages")
local CoreGui = game:GetService("CoreGui")
local StarterGui = game:GetService("StarterGui")
local RobloxGui = CoreGui:WaitForChild("RobloxGui")

game:GetService("Workspace")

local Roact = require(CorePackages.Packages.Roact)
local RoactRodux = require(CorePackages.Packages.RoactRodux)
local t = require(CorePackages.Packages.t)
local Signals = require(CorePackages.Packages.Signals)
local Display = require(CorePackages.Workspace.Packages.Display)
local Parent = script.Parent.Parent.Parent
local Constants = require(Parent.Constants)
local CoreGuiCommon = require(CorePackages.Workspace.Packages.CoreGuiCommon)
local TenFootInterface = require(RobloxGui.Modules.TenFootInterface)
local SetKeepOutArea = require(Parent.Actions.SetKeepOutArea)
local RemoveKeepOutArea = require(Parent.Actions.RemoveKeepOutArea)

require(CorePackages.Workspace.Packages.SharedFlags)

local FFlagTopBarSignalizeHealthBar = CoreGuiCommon.Flags.FFlagTopBarSignalizeHealthBar
local FFlagTopBarSignalizeKeepOutAreas = CoreGuiCommon.Flags.FFlagTopBarSignalizeKeepOutAreas
local FFlagTopBarSignalizeScreenSize = CoreGuiCommon.Flags.FFlagTopBarSignalizeScreenSize
local Chrome = Parent.Parent.Chrome
local Enabled = require(CorePackages.Workspace.Packages.Chrome).Enabled

if Enabled() then
    require(Chrome.Service)
end

local u96 = Enabled()
local u109 = UDim2.new(0, 80, 0, 6)

if u96 then
    u109 = UDim2.new(0, 125, 0, 20)
end

local u115 = UDim2.new(0, 50, 0, 16)
local u121 = UDim2.new(0, 80, 0, 20)
local u127 = UDim2.new(0, 220, 0, 16)
local v1 = Roact.PureComponent:extend("HealthBar")
v1.validateProps = t.strictInterface({
    layoutOrder = t.optional(t.integer),
    screenSize = if not FFlagTopBarSignalizeScreenSize then t.Vector2 else nil,
    healthEnabled = if not FFlagTopBarSignalizeHealthBar then t.boolean else nil,
    health = if not FFlagTopBarSignalizeHealthBar then t.number else nil,
    maxHealth = if not FFlagTopBarSignalizeHealthBar then t.number else nil,
    setKeepOutArea = if not FFlagTopBarSignalizeKeepOutAreas then t.callback else nil,
    removeKeepOutArea = if not FFlagTopBarSignalizeKeepOutAreas then t.callback else nil,
})

local function color3ToVector3(a1) -- Line: 63
    return (Vector3.new(a1.r, a1.g, a1.b))
end

local u199 = {}
local HealthRedColor_2 = Constants.HealthRedColor
local r = HealthRedColor_2.r
local g = HealthRedColor_2.g
local b = HealthRedColor_2.b
u199[Vector3.new(r, g, b)] = 0.1
local HealthYellowColor = Constants.HealthYellowColor
local r_2 = HealthYellowColor.r
local g_2 = HealthYellowColor.g
local b_2 = HealthYellowColor.b
u199[Vector3.new(r_2, g_2, b_2)] = 0.5
local HealthGreenColor_2 = Constants.HealthGreenColor
local r_3 = HealthGreenColor_2.r
local g_3 = HealthGreenColor_2.g
local b_3 = HealthGreenColor_2.b
u199[Vector3.new(r_3, g_3, b_3)] = 0.8
local HealthRedColor = Constants.HealthRedColor
local HealthGreenColor = Constants.HealthGreenColor

local function getHealthBarColor(a1) -- Line: 77; upvalues: HealthRedColor (val), HealthGreenColor (val), u199 (val)
    local v1, v2

    if a1 <= 0.1 then
        return HealthRedColor
    end

    if a1 >= 0.8 then
        return HealthGreenColor
    end

    local v3 = Vector3.new(0, 0, 0)
    local v4 = 0

    for k, v in pairs(u199) do
        v1 = a1 - v

        if v1 == 0 then
            return Color3.new(k.x, k.y, k.z)
        end

        v2 = 1 / (v1 * v1)
        v3 = v3 + v2 * k
        v4 = v4 + v2
    end

    local v5 = v3 / v4

    return Color3.new(v5.x, v5.y, v5.z)
end

function v1.init(a1)
    -- Line: 102
    -- upvalues: Roact (val), FFlagTopBarSignalizeHealthBar (val), Constants (val), CoreGuiCommon (val), Signals (val)
    -- upvalues: StarterGui (val), FFlagTopBarSignalizeKeepOutAreas (val), FFlagTopBarSignalizeScreenSize (val)
    -- upvalues: Display (val), TenFootInterface (val), u127 (val), u96 (val), u115 (val), u121 (val), u109 (ref)
    local v1
    a1.rootRef = Roact.createRef()

    if FFlagTopBarSignalizeHealthBar then
        local v2
        v2, v1 = Roact.createBinding(Constants.InitialHealth)
        a1.health = v2
        a1.setHealth = v1
        v2, v1 = Roact.createBinding(Constants.InitialHealth)
        a1.maxHealth = v2
        a1.setMaxHealth = v1
        v2, v1 = Roact.createBinding(false)
        a1.isDead = v2
        a1.setIsDead = v1
        a1.healthPercent = Roact.joinBindings({a1.health, a1.maxHealth, a1.isDead}):map(function(a1) -- Line: 108
            local v1 = a1[1]
            local v2 = a1[2]
            local v3 = 1

            if a1[3] then
                return 0
            end

            if v2 > 0 then
                v3 = math.clamp(v1 / v2, 0, 1)
            end

            return v3
        end)
        a1.healthVisible = Roact.joinBindings({a1.health, a1.maxHealth}):map(function(a1) -- Line: 122
            return a1[1] < a1[2]
        end)

        if CoreGuiCommon.Stores.GetLocalHumanoidStore then
            a1.localHumanoidStore = CoreGuiCommon.Stores.GetLocalHumanoidStore(false)
            a1.disposeHealthConnection = Signals.createEffect(function(a1_2)
                -- Line: 128
                -- upvalues: a1 (val), Constants (upval)
                local v1 = a1.localHumanoidStore.getHealthValue(a1_2)
                a1.setHealth(v1.health or Constants.InitialHealth)
                a1.setMaxHealth(v1.maxHealth or Constants.InitialHealth)
                a1.setIsDead(v1.isDead)
            end)
        end

        local function getHealthEnabled() -- Line: 137; upvalues: StarterGui (upval)
            return StarterGui:GetCoreGuiEnabled(Enum.CoreGuiType.Health)
        end

        a1.coreGuiChangedSignalConn = StarterGui.CoreGuiChangedSignal:Connect(function(a1_2, a2)
            -- Line: 142
            -- upvalues: a1 (val)
            -- types: a2: boolean
            if a1_2 == Enum.CoreGuiType.Health or a1_2 == Enum.CoreGuiType.All then
                a1:setState({mountHealthBar = a2})
            end
        end)

        a1:setState({mountHealthBar = StarterGui:GetCoreGuiEnabled(Enum.CoreGuiType.Health)})
    end

    if FFlagTopBarSignalizeKeepOutAreas then
        a1.keepOutAreasStore = CoreGuiCommon.Stores.GetKeepOutAreasStore(false)
    end

    if FFlagTopBarSignalizeScreenSize then
        local v3
        local getViewportSize = Display.GetDisplayStore(false).getViewportSize
        v1, v3 = Roact.createBinding(getViewportSize(false))
        a1.screenSizeBinding = v1
        a1.setScreenSizeBinding = v3
        a1.disposeScreenSize = Signals.createEffect(function(a1_2)
            -- Line: 162
            -- upvalues: a1 (val), getViewportSize (val)
            a1.setScreenSizeBinding(getViewportSize(a1_2))
        end)
        a1.healthbarSizeBinding = a1.screenSizeBinding:map(function(a1)
            -- Line: 166
            -- upvalues: TenFootInterface (upval), u127 (upval), u96 (upval), u115 (upval), u121 (upval), u109 (upval)
            if TenFootInterface:IsEnabled() then
                return u127
            end

            if u96 and a1.X <= 320 then
                return u115
            end

            if u96 and a1.X <= 393 then
                return u121
            end

            return u109
        end)
    end
end

function v1.onUnmount(a1)
    -- Line: 180
    -- upvalues: FFlagTopBarSignalizeHealthBar (val), FFlagTopBarSignalizeScreenSize (val)
    if FFlagTopBarSignalizeHealthBar then
        a1.coreGuiChangedSignalConn:Disconnect()
        a1.disposeHealthConnection()
    end

    if FFlagTopBarSignalizeScreenSize then
        a1.disposeScreenSize()
    end
end

function v1:renderHealth()
    -- Line: 189
    -- upvalues: FFlagTopBarSignalizeHealthBar (val), FFlagTopBarSignalizeScreenSize (val), u96 (val), u115 (val)
    -- upvalues: u121 (val), u109 (ref), TenFootInterface (val), u127 (val), FFlagTopBarSignalizeKeepOutAreas (val)
    -- upvalues: Constants (val), getHealthBarColor (val), Roact (val), Enabled (val)
    local v1, v2, v3
    local u12 = nil

    if not FFlagTopBarSignalizeHealthBar then
        u12 = self.props.healthEnabled
            and self.props.health < self.props.maxHealth
    end

    local v4 = 1

    if not FFlagTopBarSignalizeHealthBar then
        if self.props.isDead then
            v4 = 0
        elseif 0 < self.props.maxHealth then
            v4 = math.clamp(self.props.health / self.props.maxHealth, 0, 1)
        end
    end

    local v5 = nil

    if not FFlagTopBarSignalizeScreenSize then
        v5 = if not u96 then
            u109
        else
            if not (self.props.screenSize.X <= 320) then
                if not (self.props.screenSize.X <= 393) then u109 else u121
            else
                u115

        if TenFootInterface:IsEnabled() then
            v5 = u127
        end
    end

    local v6 = 4

    if TenFootInterface:IsEnabled() then
        v6 = 0
    end

    if not u96 then
        v1 = "rbxasset://textures/ui/TopBar/HealthBarBase.png"
        v2 = "rbxasset://textures/ui/TopBar/HealthBar.png"
        v3 = Rect.new(3, 3, 4, 4)

        if TenFootInterface:IsEnabled() then
            v1 = "rbxasset://textures/ui/TopBar/HealthBarBaseTV.png"
            v2 = "rbxasset://textures/ui/TopBar/HealthBarTV.png"
            v3 = Rect.new(8, 8, 9, 9)
        end
    else
        v1 = "rbxasset://textures/ui/TopBar/HealthBarBaseTV.png"
        v2 = "rbxasset://textures/ui/TopBar/HealthBarTV.png"
        v3 = Rect.new(8, 8, 9, 9)
    end

    local function v7(a1)
        -- Line: 249
        -- upvalues: u96 (upval), FFlagTopBarSignalizeHealthBar (upval), self (val), u12 (ref)
        -- upvalues: FFlagTopBarSignalizeKeepOutAreas (upval), Constants (upval)
        if not u96 then
            if FFlagTopBarSignalizeHealthBar and self.healthVisible then
                if a1 then
                    if FFlagTopBarSignalizeKeepOutAreas then
                        self.keepOutAreasStore.setKeepOutArea(Constants.HealthBarKeepOutAreaId, a1.AbsolutePosition, a1.AbsoluteSize)
                        return
                    end

                    self.props.setKeepOutArea(Constants.HealthBarKeepOutAreaId, a1.AbsolutePosition, a1.AbsoluteSize)

                    return
                end

                if FFlagTopBarSignalizeKeepOutAreas then
                    self.keepOutAreasStore.removeKeepOutArea(Constants.HealthBarKeepOutAreaId)
                    return
                end

                self.props.removeKeepOutArea(Constants.HealthBarKeepOutAreaId)

                return
            end

            if not FFlagTopBarSignalizeHealthBar and u12 and a1 then
                if FFlagTopBarSignalizeKeepOutAreas then
                    self.keepOutAreasStore.setKeepOutArea(Constants.HealthBarKeepOutAreaId, a1.AbsolutePosition, a1.AbsoluteSize)
                    return
                end

                self.props.setKeepOutArea(Constants.HealthBarKeepOutAreaId, a1.AbsolutePosition, a1.AbsoluteSize)

                return
            end

            if FFlagTopBarSignalizeKeepOutAreas then
                self.keepOutAreasStore.removeKeepOutArea(Constants.HealthBarKeepOutAreaId)
                return
            end

            self.props.removeKeepOutArea(Constants.HealthBarKeepOutAreaId)
        end
    end

    if self.rootRef.current then
        v7(self.rootRef.current)
    end

    local v8 = if not FFlagTopBarSignalizeHealthBar then
        getHealthBarColor(v4)
    else
        self.healthPercent:map(getHealthBarColor)
    local createElement = Roact.createElement
    local v9 = {AnchorPoint = if not u96 then nil else Vector2.new(1, 0)}
    v9.Position = if not u96 then nil else UDim2.new(1, 0, 0, 0)
    local healthVisible = if not FFlagTopBarSignalizeHealthBar then u12 else self.healthVisible
    v9.Visible = healthVisible
    v9.BackgroundTransparency = 1
    local v10 = if not FFlagTopBarSignalizeScreenSize then
        UDim2.new(v5.X, UDim.new(1, 0))
    else
        self.healthbarSizeBinding:map(function(a1) -- Line: 277
            return UDim2.new(a1.X, UDim.new(1, 0))
        end)
    v9.Size = v10
    v9.LayoutOrder = self.props.layoutOrder
    v9[Roact.Change.AbsoluteSize] = v7
    v9[Roact.Change.AbsolutePosition] = v7
    v9[Roact.Ref] = self.rootRef
    v10 = {}
    local v11 = not Enabled
        and Roact.createElement(
            "UIPadding",
            {PaddingTop = UDim.new(0, v6)}
        )
        or nil
    v10.Padding = v11
    local createElement_3 = Roact.createElement
    local v12 = {
        BackgroundTransparency = 1,
        Image = v1,
        ScaleType = Enum.ScaleType.Slice,
        SliceCenter = v3,
        Size = if not FFlagTopBarSignalizeScreenSize then v5 else self.healthbarSizeBinding,
        Position = UDim2.fromScale(0, 0.5),
        AnchorPoint = Vector2.new(0, 0.5),
    }
    local v13 = {}
    local createElement_4 = Roact.createElement
    local v14 = {
        BackgroundTransparency = 1,
        Image = v2,
        ImageColor3 = v8,
        ScaleType = Enum.ScaleType.Slice,
        SliceCenter = v3,
    }
    local v15 = if not FFlagTopBarSignalizeHealthBar then
        UDim2.fromScale(v4, 1)
    else
        self.healthPercent:map(function(a1) -- Line: 305
            return UDim2.fromScale(a1, 1)
        end)
    v14.Size = v15
    v13.Fill = createElement_4("ImageLabel", v14)
    v10.HealthBar = createElement_3("ImageLabel", v12, v13)

    return (createElement("Frame", v9, v10))
end

function v1.render(a1) -- Line: 313; upvalues: FFlagTopBarSignalizeHealthBar (val)
    if not FFlagTopBarSignalizeHealthBar then
        return a1:renderHealth()
    end

    if a1.state.mountHealthBar then
        return (a1:renderHealth())
    end

    return nil
end

return (RoactRodux.UNSTABLE_connect2(
    function(a1) -- Line: 321; upvalues: FFlagTopBarSignalizeScreenSize (val), FFlagTopBarSignalizeHealthBar (val)
        return {
            screenSize = if not FFlagTopBarSignalizeScreenSize then a1.displayOptions.screenSize else nil,
            health = if not FFlagTopBarSignalizeHealthBar then a1.health.currentHealth else nil,
            maxHealth = if not FFlagTopBarSignalizeHealthBar then a1.health.maxHealth else nil,
            healthEnabled = if not FFlagTopBarSignalizeHealthBar then
                a1.coreGuiEnabled[Enum.CoreGuiType.Health]
            else
                nil,
        }
    end,
    if not FFlagTopBarSignalizeKeepOutAreas then
        function(a1)
            -- Line: 330
            -- upvalues: FFlagTopBarSignalizeKeepOutAreas (val), SetKeepOutArea (val), RemoveKeepOutArea (val)
            if FFlagTopBarSignalizeKeepOutAreas then
                return {}
            end

            return {
                setKeepOutArea = function(a1_2, a2, a3) -- Line: 335; upvalues: a1 (val), SetKeepOutArea (upval)
                    return a1(SetKeepOutArea(a1_2, a2, a3))
                end,
                removeKeepOutArea = function(a1_2) -- Line: 338; upvalues: a1 (val), RemoveKeepOutArea (upval)
                    return a1(RemoveKeepOutArea(a1_2))
                end,
            }
        end
    else
        nil
)(v1))