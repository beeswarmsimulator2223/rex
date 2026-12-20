-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Display.Display.Stores.GetDisplayStore.createDisplayStore
-- Decompile time: 14.77 ms

local GuiService = game:GetService("GuiService")
local Parent_2 = script.Parent.Parent.Parent
local Parent = Parent_2.Parent
local Signals = require(Parent.Signals)
local AppCommonLib = require(Parent.AppCommonLib)
local VRConstants = require(Parent.VrCompatibility.VRConstants)
local getGlobalGuiInset = require(Parent_2.getGlobalGuiInset)
local FIntLuaAppSmallScreenDesignWidth = require(Parent_2.Flags.FIntLuaAppSmallScreenDesignWidth)
local FFlagDisableLuaAppConsoleScale = require(Parent_2.Flags.FFlagDisableLuaAppConsoleScale)
local EngineFeature = game:GetEngineFeature("EnableDisplaySize")
local v1 = game:DefineFastFlag("FFlagLuaAppEnableWindowsHandheldScale", false)
local u47 = game:DefineFastFlag("DebugLuaAppEnableScale", false)
local u49 = u47

if not u49 then
    u49 = v1 and EngineFeature
end

local FFlagDebugForceConsoleSafeInsets = require(Parent.SharedFlags).FFlagDebugForceConsoleSafeInsets
local u57 = if not FFlagDisableLuaAppConsoleScale then 1.5 else 1
local u61 = AppCommonLib.isTenFootInterface()

local function forceConsoleSafeInsets(a1) -- Line: 43; upvalues: Parent (val), u57 (val); types: a1: userdata
    local MessageBus = require(Parent.MessageBus).MessageBus
    local t = require(Parent.t)

    MessageBus.publish(
        {
            mid = MessageBus.getMessageId("Screen", "safeAreaInsets"),
            validateParams = t.strictInterface({
                left = t.number,
                top = t.number,
                right = t.number,
                bottom = t.number,
            }),
        },
        {
            left = a1.X * 0.05 / u57,
            top = a1.Y * 0.05 / u57,
            right = a1.X * 0.05 / u57,
            bottom = a1.Y * 0.05 / u57,
        }
    )
end

return function()
    -- Line: 67
    -- upvalues: Signals (val), AppCommonLib (val), GuiService (val), VRConstants (val)
    -- upvalues: FFlagDebugForceConsoleSafeInsets (val), forceConsoleSafeInsets (val), EngineFeature (val)
    -- upvalues: getGlobalGuiInset (val), u47 (val), FIntLuaAppSmallScreenDesignWidth (val), u49 (val), u61 (val)
    -- upvalues: u57 (val)
    local u5, u6 = Signals.createSignal(workspace.CurrentCamera)
    local u16 = (workspace:GetPropertyChangedSignal("CurrentCamera")):Connect(function()
        -- Line: 70
        -- upvalues: u6 (val)
        u6(workspace.CurrentCamera)
    end)
    local u23, u24 = Signals.createSignal(AppCommonLib.isSpatial())
    local u29 = AppCommonLib.connectToIsSpatialChanged(function(a1)
        -- Line: 76
        -- upvalues: u24 (val)
        -- types: a1: boolean
        u24(a1)
    end)

    local function calculateDeviceSafePadding() -- Line: 80; upvalues: GuiService (upval)
        local InsetArea = GuiService:GetInsetArea(Enum.ScreenInsets.None)
        local InsetArea_2 = GuiService:GetInsetArea(Enum.ScreenInsets.DeviceSafeInsets)

        return {
            left = InsetArea_2.Min.X - InsetArea.Min.X,
            top = InsetArea_2.Min.Y - InsetArea.Min.Y,
            right = InsetArea.Max.X - InsetArea_2.Max.X,
            bottom = InsetArea.Max.Y - InsetArea_2.Max.Y,
        }
    end

    local v1, u36 = Signals.createSignal((calculateDeviceSafePadding()))
    local ViewportSize = Vector2.new(1, 1)
    local v2 = u5(false)

    if v2 then
        ViewportSize = v2.ViewportSize
    end

    local u49_2, u50 = Signals.createSignal(ViewportSize)
    local u51 = nil
    local u59 = Signals.createEffect(function(a1)
        -- Line: 100
        -- upvalues: u5 (val), u51 (ref), u23 (val), u50 (val), VRConstants (upval), u36 (val)
        -- upvalues: calculateDeviceSafePadding (val), FFlagDebugForceConsoleSafeInsets (upval)
        -- upvalues: forceConsoleSafeInsets (upval), u49_2 (val)
        local u3 = u5(a1)

        if u3 then
            if u51 then
                u51:Disconnect()

                u51 = nil
            end

            if u23(a1) then
                u50(VRConstants.MainScreenResolution)
                return
            end

            u51 = (u3:GetPropertyChangedSignal("ViewportSize")):Connect(function()
                -- Line: 111
                -- upvalues: u50 (upval), u3 (val), u36 (upval), calculateDeviceSafePadding (upval)
                -- upvalues: FFlagDebugForceConsoleSafeInsets (upval), forceConsoleSafeInsets (upval), u49_2 (upval)
                -- upvalues: a1 (val)
                u50(u3.ViewportSize)
                u36((calculateDeviceSafePadding()))

                if FFlagDebugForceConsoleSafeInsets then
                    forceConsoleSafeInsets(u49_2(a1))
                end
            end)
        end
    end)
    local ViewportDisplaySize = nil

    if EngineFeature then
        ViewportDisplaySize = GuiService.ViewportDisplaySize
    end

    local u68, u69 = Signals.createSignal(ViewportDisplaySize)
    local u81 = nil

    if EngineFeature then
        u81 = (GuiService:GetPropertyChangedSignal("ViewportDisplaySize")):Connect(function()
            -- Line: 130
            -- upvalues: u69 (val), GuiService (upval)
            u69(GuiService.ViewportDisplaySize)
        end)
    end

    local v3 = getGlobalGuiInset()
    local v4, v5 = Signals.createSignal(v3)
    local v6, v7 = Signals.createSignal(v3.top)
    local u100 = Signals.createComputed(function(a1)
        -- Line: 139
        -- upvalues: u68 (val), u49_2 (val), u47 (upval), FIntLuaAppSmallScreenDesignWidth (upval), u49 (upval)
        local v1 = u68(a1)
        local v2 = u49_2(a1)

        if v1 ~= nil and v2.X ~= 0 then
            local v3 = true

            if v1 ~= Enum.DisplaySize.Small then
                v3 = u47
            end

            local X = v2.X
            local v4 = FIntLuaAppSmallScreenDesignWidth < X

            if u49 and v3 and v4 then
                return v2.X / FIntLuaAppSmallScreenDesignWidth
            end

            return 1
        end

        return 1
    end)
    local u104 = Signals.createComputed(function(a1) -- Line: 157; upvalues: u61 (upval), u57 (upval), u100 (val)
        if u61 then
            return u57
        end

        return u100(a1)
    end)

    return {
        getViewportSize = u49_2,
        getDisplaySize = u68,
        getGuiInset = v4,
        getTopBarHeight = v6,
        getUIScale = u100,
        getPlatformScale = u104,
        getDesignSpaceViewportWidth = Signals.createComputed(function(a1) -- Line: 166; upvalues: u49_2 (val), u104 (val)
            local v1 = u49_2(a1)
            local v2 = u104(a1)

            if not v2 or v2 == 0 then
                v2 = 1
            end

            return v1.X / v2
        end),
        getIsSpatial = u23,
        setGuiInset = v5,
        setTopBarHeight = v7,
        getDeviceSafePadding = v1,
        cleanUp = function() -- Line: 187; upvalues: u81 (ref), u51 (ref), u16 (ref), u29 (ref), u59 (val)
            if u81 then
                u81:Disconnect()

                u81 = nil
            end

            if u51 then
                u51:Disconnect()

                u51 = nil
            end

            if u16 then
                u16:Disconnect()

                u16 = nil
            end

            if u29 then
                u29:Disconnect()

                u29 = nil
            end

            if u59 then
                u59()
            end
        end,
        forceConsoleSafeInsets = if not FFlagDebugForceConsoleSafeInsets then
            nil
        else
            function() -- Line: 209; upvalues: forceConsoleSafeInsets (upval), u49_2 (val)
                forceConsoleSafeInsets(u49_2())
            end,
    }
end