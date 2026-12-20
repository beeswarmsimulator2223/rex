-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Providers.StudioWidgets.WidgetManager
-- Decompile time: 16.96 ms

local HttpService = game:GetService("HttpService")
local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local Dash = require(Parent.Dash)
local filter = Dash.filter
local values = Dash.values
local Flags = require(Foundation.Utility.Flags)
local StudioUri = require(Foundation.Utility.Plugin.StudioUri)
local Logger = require(Foundation.Utility.Logger)
local u29 = {}
u29.__index = u29

function u29.new(a1) -- Line: 54; upvalues: u29 (val); types: a1: table
    local v1 = setmetatable(
        {},
        u29
    )
    v1._widgetsApi = a1
    v1._pendingRegisters = {}
    v1._pendingDeregisters = {}
    v1._registeredWidgets = {}
    v1._signals = {}
    v1._deferredAncestrySignals = {}
    v1._running = false

    return v1
end

local function getWidgetHost(a1) -- Line: 70; types: a1: userdata
    local v1 = a1:FindFirstAncestorWhichIsA("PluginGui")

    if v1 then
        return v1
    end

    return a1:FindFirstAncestorWhichIsA("ScreenGui")
end

local function makeRegistration(a1, a2, a3) -- Line: 78; types: a2: userdata, a3: userdata
    return {
        Uri = a1,
        Widget = a2,
        DEPRECATED_PluginGui = a3,
        Position = a2.AbsolutePosition,
        Size = a2.AbsoluteSize,
        Visible = a2:GetStyled("Visible"),
    }
end

function u29.nextId(a1) -- Line: 89; upvalues: HttpService (val)
    return HttpService:GenerateGUID(false)
end

function u29:flush() -- Line: 93; upvalues: Flags (val)
    if not Flags.FoundationWidgetManagerSnapshotFlush then
        self:_flushWith(self._pendingDeregisters, self._pendingRegisters)

        self._pendingDeregisters = {}
        self._pendingRegisters = {}

        return
    end

    local _pendingDeregisters = self._pendingDeregisters
    local _pendingRegisters = self._pendingRegisters
    self._pendingDeregisters = {}
    self._pendingRegisters = {}

    self:_flushWith(_pendingDeregisters, _pendingRegisters)
end

function u29:_flushWith(a2, a3)
    -- Line: 108
    -- upvalues: Flags (val), filter (val), values (val), StudioUri (val)
    -- types: a2: table, a3: table
    local DEPRECATED_PluginGui, v1, v2
    local u3 = {}

    for i, j in a2 do
        table.insert(u3, j)

        self._registeredWidgets[i] = nil
    end

    if #u3 > 0 then
        pcall(function() -- Line: 119; upvalues: self (val), u3 (val)
            self._widgetsApi:DeregisterAsync(u3)
        end)
    end

    local u24 = if not Flags.FoundationWidgetManagerSnapshotFlush then nil else {}
    local v3 = filter(
        values(a3),
        function(a1) -- Line: 125; upvalues: Flags (upval), u24 (val)
            local v1 = a1.Widget:FindFirstAncestorWhichIsA("LayerCollector") ~= nil

            if Flags.FoundationWidgetManagerSnapshotFlush and not v1 then
                table.insert(u24, a1)
            end

            return v1
        end
    )

    if Flags.FoundationWidgetManagerSnapshotFlush then
        for k, n in u24 do
            local u50 = StudioUri.toString(n.Uri)

            if not self._deferredAncestrySignals[u50] then
                self._deferredAncestrySignals[u50] = (n.Widget.AncestryChanged:Connect(function(a1, a2)
                    -- Line: 137
                    -- upvalues: self (val), u50 (val), n (val)
                    local v1

                    if a2 == nil then
                        v1 = self._deferredAncestrySignals[u50]

                        if v1 then
                            v1:Disconnect()

                            self._deferredAncestrySignals[u50] = nil
                        end

                        return
                    end

                    if n.Widget:FindFirstAncestorWhichIsA("LayerCollector") then
                        v1 = self._deferredAncestrySignals[u50]

                        if v1 then
                            v1:Disconnect()

                            self._deferredAncestrySignals[u50] = nil
                        end

                        self:register(n.Uri, n.Widget)
                    end
                end))
            end
        end
    end

    local u183 = {}
    local v4 = nil
    local v5 = nil

    for m, i5 in v3, v4, v5 do
        i5.Position = i5.Widget.AbsolutePosition
        i5.Size = i5.Widget.AbsoluteSize
        i5.Visible = i5.Widget:GetStyled("Visible")
        v1 = StudioUri.toString(i5.Uri)
        DEPRECATED_PluginGui = i5.DEPRECATED_PluginGui
        v2 = self._signals[v1]

        if not v2 then
            self._signals[v1] = {
                Widget = i5.Widget,
                Host = DEPRECATED_PluginGui,
                PositionChanged = (i5.Widget:GetPropertyChangedSignal("AbsolutePosition")):Connect(function()
                    -- Line: 186
                    -- upvalues: self (val), i5 (val)
                    self:register(i5.Uri, i5.Widget)
                end),
                SizeChanged = (i5.Widget:GetPropertyChangedSignal("AbsoluteSize")):Connect(function()
                    -- Line: 189
                    -- upvalues: self (val), i5 (val)
                    self:register(i5.Uri, i5.Widget)
                end),
                VisibleChanged = (i5.Widget:GetStyledPropertyChangedSignal("Visible")):Connect(function()
                    -- Line: 192
                    -- upvalues: self (val), i5 (val)
                    self:register(i5.Uri, i5.Widget)
                end),
                AncestryChanged = i5.Widget.AncestryChanged:Connect(function(a1, a2) -- Line: 195; upvalues: self (val), i5 (val)
                    if not a2 then
                        self:deregister(i5.Uri)
                    end
                end),
            }
        elseif v2.Widget ~= i5.Widget then
            v2.PositionChanged:Disconnect()
            v2.SizeChanged:Disconnect()
            v2.VisibleChanged:Disconnect()
            v2.AncestryChanged:Disconnect()

            self._signals[v1] = {
                Widget = i5.Widget,
                Host = DEPRECATED_PluginGui,
                PositionChanged = (i5.Widget:GetPropertyChangedSignal("AbsolutePosition")):Connect(function()
                    -- Line: 186
                    -- upvalues: self (val), i5 (val)
                    self:register(i5.Uri, i5.Widget)
                end),
                SizeChanged = (i5.Widget:GetPropertyChangedSignal("AbsoluteSize")):Connect(function()
                    -- Line: 189
                    -- upvalues: self (val), i5 (val)
                    self:register(i5.Uri, i5.Widget)
                end),
                VisibleChanged = (i5.Widget:GetStyledPropertyChangedSignal("Visible")):Connect(function()
                    -- Line: 192
                    -- upvalues: self (val), i5 (val)
                    self:register(i5.Uri, i5.Widget)
                end),
                AncestryChanged = i5.Widget.AncestryChanged:Connect(function(a1, a2) -- Line: 195; upvalues: self (val), i5 (val)
                    if not a2 then
                        self:deregister(i5.Uri)
                    end
                end),
            }
        elseif v2.Host ~= DEPRECATED_PluginGui then
            v2.Host = DEPRECATED_PluginGui
            table.insert(u183, i5.Uri)
        end
    end

    if #u183 > 0 then
        pcall(function() -- Line: 204; upvalues: self (val), u183 (val)
            self._widgetsApi:DeregisterAsync(u183)
        end)
    end

    if #v3 > 0 then
        self._widgetsApi:RegisterAsync(v3)
    end
end

function u29:_run() -- Line: 214
    if self._running then
        return
    end

    self._running = true
    task.defer(function() -- Line: 219; upvalues: self (val)
        self._running = false
        self:flush()
    end)
end

function u29:register(a2, a3) -- Line: 229; upvalues: StudioUri (val), Flags (val); types: a3: userdata
    local v1 = a3:FindFirstAncestorWhichIsA("PluginGui")
    local v2 = if not v1 then a3:FindFirstAncestorWhichIsA("ScreenGui") else v1

    if v2 then
        v1 = StudioUri.toString(a2)

        if Flags.FoundationWidgetManagerSnapshotFlush then
            local v3 = self._deferredAncestrySignals[v1]

            if v3 then
                v3:Disconnect()

                self._deferredAncestrySignals[v1] = nil
            end
        end

        self._registeredWidgets[v1] = a3
        self._pendingRegisters[v1] = {Uri = a2, Widget = a3, DEPRECATED_PluginGui = v2}
        self._pendingDeregisters[v1] = nil

        self:_run()
    end
end

function u29.refreshAsync(a1, a2) -- Line: 250; upvalues: StudioUri (val)
    local v1
    local v2 = a1._registeredWidgets[(StudioUri.toString(a2))]

    if not v2 then
        return false
    end

    local v3 = v2:FindFirstAncestorWhichIsA("PluginGui")

    if not (if not v3 then v2:FindFirstAncestorWhichIsA("ScreenGui") else v3) then
        return false
    end

    a1._widgetsApi:RegisterAsync({
        {
            Uri = a2,
            Widget = v2,
            DEPRECATED_PluginGui = v1,
            Position = v2.AbsolutePosition,
            Size = v2.AbsoluteSize,
            Visible = v2:GetStyled("Visible"),
        },
    })

    return true
end

function u29:deregister(a2, a3)
    -- Line: 266
    -- upvalues: StudioUri (val), Flags (val), Logger (val)
    -- types: a3: userdata?
    local v1
    local v2 = StudioUri.toString(a2)
    self._pendingDeregisters[v2] = a2

    if Flags.FoundationWidgetManagerSnapshotFlush then
        self._pendingRegisters[v2] = nil
        v1 = self._deferredAncestrySignals[v2]

        if v1 then
            v1:Disconnect()

            self._deferredAncestrySignals[v2] = nil
        end
    end

    v1 = self._signals[v2]

    if v1 then
        if a3 == nil then
            v1.PositionChanged:Disconnect()
            v1.SizeChanged:Disconnect()
            v1.VisibleChanged:Disconnect()
            v1.AncestryChanged:Disconnect()

            self._signals[v2] = nil
        elseif v1.Widget ~= a3 then
            Logger:warning((("WidgetManager:deregister called with mismatched widget for uri %*"):format(v2)))
        else
            v1.PositionChanged:Disconnect()
            v1.SizeChanged:Disconnect()
            v1.VisibleChanged:Disconnect()
            v1.AncestryChanged:Disconnect()

            self._signals[v2] = nil
        end
    end

    self:_run()
end

function u29.destroy(a1) -- Line: 292; upvalues: Flags (val)
    for i, j in a1._signals do
        j.PositionChanged:Disconnect()
        j.SizeChanged:Disconnect()
        j.VisibleChanged:Disconnect()
        j.AncestryChanged:Disconnect()
    end

    if Flags.FoundationWidgetManagerSnapshotFlush then
        for k, n in a1._deferredAncestrySignals do
            n:Disconnect()
        end

        a1._deferredAncestrySignals = {}
    end

    a1._signals = {}
    a1._pendingRegisters = {}
    a1._pendingDeregisters = {}
    a1._registeredWidgets = {}
end

return u29