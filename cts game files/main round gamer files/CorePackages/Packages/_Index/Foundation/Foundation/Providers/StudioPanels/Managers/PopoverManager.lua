-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Providers.StudioPanels.Managers.PopoverManager
-- Decompile time: 21.20 ms

local HttpService = game:GetService("HttpService")
local Foundation = script:FindFirstAncestor("Foundation")
local Flags = require(Foundation.Utility.Flags)
local StudioUri = require(Foundation.Utility.Plugin.StudioUri)

require(script.Parent.Parent.Types)

local function bindToClose(a1, a2) -- Line: 19; types: a1: userdata, a2: function
    if a1:IsA("PluginGui") then
        a1:BindToClose(a2)
    end
end

local function isStrictDescendantOf(a1, a2, a3) -- Line: 40; types: a1: table, a2: table, a3: table
    local v1
    local parentPopoverId = a3.parentPopoverId

    while parentPopoverId do
        if parentPopoverId == a2.id then
            return true
        end

        v1 = a1[parentPopoverId]

        if not v1 then
            break
        end

        parentPopoverId = v1.parentPopoverId
    end

    return false
end

local u27 = {}
u27.__index = u27

function u27.new(a1, a2)
    -- Line: 73
    -- upvalues: u27 (val), StudioUri (val), Flags (val)
    -- types: a1: userdata, a2: string?
    local v1 = setmetatable(
        {},
        u27
    )
    v1._uriScope = a2
    v1._plugin = a1
    v1._panels = a1:GetPluginComponent("Panels")
    v1._pluginUri = StudioUri.wrap(a1:GetUri())
    v1._active = {}
    v1._pool = {}
    v1._didPrewarm = false

    if Flags.FoundationPopoverPluginPoolReclaim then
        v1._destroyed = false
    end

    return v1
end

function u27.openAtAsync(a1, a2, a3, a4, a5, a6, a7)
    -- Line: 108
    -- upvalues: Flags (val), StudioUri (val)
    -- types: a3: function?, a4: number?, a5: string?, a6: boolean?, a7: userdata?
    local v1 = a6 == true
    local u27 = a1:_acquirePanelAsync(a3, if a4 ~= nil then a4 else 0, a5, v1)
    u27.panel.Enabled = false

    a1._panels:SetAttachmentAsync(
        u27.uri,
        {
            TargetWidgetUri = a2.targetWidgetUri,
            TargetAnchorPoint = a2.targetAnchorPoint,
            SubjectAnchorPoint = a2.subjectAnchorPoint,
            Offset = a2.offset,
        }
    )

    if not Flags.FoundationPopoverPluginPoolReclaim then
        a1._panels:SetSizeAsync(u27.uri, (Vector2.new(0, 0)))
    else
        local v2 = a7 or Vector2.new(0, 0)
        a1._panels:SetSizeAsync(u27.uri, (Vector2.new(math.ceil((math.min(3000, v2.X))), (math.ceil((math.min(3000, v2.Y)))))))
    end

    u27.panel.Enabled = true
    u27.open = true

    if Flags.FoundationPopoverPluginPoolReclaim then
        u27.openingThread = nil
    end

    if not Flags.FoundationPopoverPluginPoolReclaim then
        local generation_2 = u27.generation
        return {
            container = u27.panel,
            popoverId = u27.id,
            setSizeAsync = function(a1_2) -- Line: 210; upvalues: u27 (val), generation_2 (val), a1 (val); types: a1_2: userdata
                if u27.generation == generation_2 and u27.open then
                    a1._panels:SetSizeAsync(u27.uri, (Vector2.new(math.ceil((math.min(3000, a1_2.X))), (math.ceil((math.min(3000, a1_2.Y)))))))
                end
            end,
            updateAsync = function(a1_2) -- Line: 218; upvalues: u27 (val), generation_2 (val), a1 (val)
                if u27.generation == generation_2 and u27.open and u27.uri then
                    a1._panels:SetAttachmentAsync(
                        u27.uri,
                        {
                            TargetWidgetUri = a1_2.targetWidgetUri,
                            TargetAnchorPoint = a1_2.targetAnchorPoint,
                            SubjectAnchorPoint = a1_2.subjectAnchorPoint,
                            Offset = a1_2.offset,
                        }
                    )
                end
            end,
            close = function() -- Line: 230; upvalues: a1 (val), u27 (val), generation_2 (val)
                a1:_closePopover(u27, true, generation_2)
            end,
        }
    end

    local generation = u27.generation
    local u102 = table.clone(a2)
    local u105 = nil
    local u106 = 0
    local u107 = 0

    return {
        container = u27.panel,
        popoverId = u27.id,
        setSizeAsync = function(a1_2)
            -- Line: 156
            -- upvalues: u27 (val), generation (val), u105 (ref), u107 (ref), a1 (val)
            -- types: a1_2: userdata
            if u27.generation == generation and u27.open then
                local v1 = Vector2.new(math.ceil((math.min(3000, a1_2.X))), (math.ceil((math.min(3000, a1_2.Y)))))

                if u105 == v1 then
                    return
                end

                u105 = nil
                u107 = u107 + 1
                local v2 = u107

                a1._panels:SetSizeAsync(u27.uri, v1)

                if u107 == v2 then
                    u105 = v1
                end
            end
        end,
        updateAsync = function(a1_2)
            -- Line: 174
            -- upvalues: u27 (val), generation (val), u102 (ref), StudioUri (upval), u106 (ref), a1 (val)
            if u27.generation == generation and u27.open then
                if u102
                    and StudioUri.equals(u102.targetWidgetUri, a1_2.targetWidgetUri)
                    and u102.targetAnchorPoint == a1_2.targetAnchorPoint
                    and u102.subjectAnchorPoint == a1_2.subjectAnchorPoint
                    and u102.offset == a1_2.offset then
                    return
                end

                local v1 = table.clone(a1_2)
                u102 = nil
                u106 = u106 + 1
                local v2 = u106

                a1._panels:SetAttachmentAsync(
                    u27.uri,
                    {
                        TargetWidgetUri = v1.targetWidgetUri,
                        TargetAnchorPoint = v1.targetAnchorPoint,
                        SubjectAnchorPoint = v1.subjectAnchorPoint,
                        Offset = v1.offset,
                    }
                )

                if u106 == v2 then
                    u102 = v1
                end
            end
        end,
        close = function() -- Line: 201; upvalues: a1 (val), u27 (val), generation (val)
            a1:_closePopover(u27, true, generation)
        end,
    }
end

function u27:_createPanelAsync(a2, a3, a4)
    -- Line: 244
    -- upvalues: Flags (val), StudioUri (val)
    -- types: a2: string, a3: number, a4: boolean
    local v1 = self._plugin:CreateQWidgetPluginGui(
        a2,
        {
            Tooltip = true,
            Transparent = true,
            Resizable = true,
            Id = a2,
            InitialEnabled = not Flags.FoundationPopoverPluginPoolReclaim,
            Focusable = a4,
            Title = a2,
            ZIndex = a3 + 200,
        }
    )
    v1.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

    return v1, StudioUri.join(
        self._pluginUri,
        {Category = "Panels", ItemId = a2}
    )
end

function u27:_makePopoverId() -- Line: 271; upvalues: HttpService (val)
    return (("Popovers%*/%*"):format(if not self._uriScope then "" else ("/%*"):format(self._uriScope), (HttpService:GenerateGUID(false))))
end

function u27:_createPopoverAsync(a2, a3, a4)
    -- Line: 276
    -- upvalues: Flags (val)
    -- types: a2: string, a3: number, a4: boolean
    local v1, v2 = self:_createPanelAsync(a2, a3, a4)

    if Flags.FoundationPopoverPluginPoolReclaim and self._destroyed then
        v1:Destroy()
        error("PopoverManager is destroyed")
    end

    local u20 = {
        open = false,
        generation = 0,
        id = a2,
        uri = v2,
        panel = v1,
        depth = a3,
        isFocusable = a4,
    }

    if v1:IsA("PluginGui") then
        v1:BindToClose(function() -- Line: 301; upvalues: self (val), u20 (val)
            self:_closePopover(u20, false, u20.generation)
        end)
    end

    if v1:IsA("PluginGui") then
        v1.InputBegan:Connect(function(a1) -- Line: 312; upvalues: u20 (val), self (val); types: a1: userdata
            if a1.UserInputType == Enum.UserInputType.MouseButton1 and u20.open then
                self:_closeChildPopovers(u20)
            end
        end)
    end

    return u20
end

function u27:_createTrackedPopoverAsync(a2, a3, a4) -- Line: 322; types: a2: string, a3: number, a4: boolean
    local u5 = coroutine.running()
    local u6 = false
    local u7 = false
    local u8 = false
    local u9 = nil

    task.spawn(function()
        -- Line: 334
        -- upvalues: u8 (ref), u9 (ref), self (val), a2 (val), a3 (val), a4 (val), u6 (ref), u5 (val), u7 (ref)
        local success, err = pcall(self._createPopoverAsync, self, a2, a3, a4)
        u6 = true

        if success then
            local v1 = err
            v1.openingThread = u5
            self._active[a2] = v1

            if coroutine.status(u5) == "dead" then
                self:_closePopover(v1, true, v1.generation)
            end
        end

        if u7 and coroutine.status(u5) == "suspended" then
            task.spawn(u5)
        end
    end)

    if not u6 then
        u7 = true
        coroutine.yield()
    end

    if not u8 then
        error(u9)
    end

    self._active[a2] = nil
    u9.openingThread = nil

    return u9
end

function u27:_activatePopover(a2, a3, a4)
    -- Line: 361
    -- upvalues: Flags (val)
    -- types: a2: table, a3: function?, a4: string?
    a2.generation = a2.generation + 1
    a2.onClose = a3
    a2.parentPopoverId = a4
    a2.open = false

    if Flags.FoundationPopoverPluginPoolReclaim then
        a2.openingThread = coroutine.running()
    end

    self._active[a2.id] = a2
end

function u27:_reclaimAbandonedPopovers() -- Line: 385
    local generation, openingThread
    local v1 = {}

    for i, j in self._active do
        openingThread = j.openingThread

        if openingThread and coroutine.status(openingThread) == "dead" then
            table.insert(v1, j)
        end
    end

    for k, n in v1 do
        generation = n.generation
        self:_closePopover(n, true, generation)
    end
end

function u27:_tryAcquireFromPool(a2, a3, a4, a5)
    -- Line: 402
    -- types: a2: function?, a3: number, a4: string?, a5: boolean
    local v1 = self._pool[a3]
    local v2 = nil

    if v1 then
        for i = #v1, 1, -1 do
            if v1[i].isFocusable == a5 then
                v2 = table.remove(v1, i)
                break
            end
        end
    end

    if not v2 then
        return nil
    end

    self:_activatePopover(v2, a2, a4)

    return v2
end

function u27:_acquirePanelAsync(a2, a3, a4, a5)
    -- Line: 432
    -- upvalues: Flags (val)
    -- types: a2: function?, a3: number, a4: string?, a5: boolean
    local v1

    if Flags.FoundationPopoverPluginPoolReclaim then
        if self._destroyed then
            error("PopoverManager is destroyed")
        end

        self:_reclaimAbandonedPopovers()
    end

    local v2 = self:_tryAcquireFromPool(a2, a3, a4, a5)

    if v2 then
        return v2
    end

    local v3 = self:_makePopoverId()
    self:_activatePopover(if not Flags.FoundationPopoverPluginPoolReclaim then self:_createPopoverAsync(v3, a3, a5) else self:_createTrackedPopoverAsync(v3, a3, a5), a2, a4)

    return v1
end

function u27.prewarmPoolAsync(a1, a2) -- Line: 463; upvalues: Flags (val); types: a2: number
    local v1, v2

    if Flags.FoundationPopoverPluginPoolReclaim and a1._destroyed then
        return
    end

    if a1._didPrewarm then
        return
    end

    local v3 = a1

    for i = 0, (math.max(0, a2)) do
        if v3._pool[i] == nil then
            v3._pool[i] = {}
        end

        v1 = v3._pool[i]

        if #v1 == 0 then
            v2 = if not Flags.FoundationPopoverPluginPoolReclaim then
                v3:_createPopoverAsync(v3:_makePopoverId(), i, false)
            else
                v3:_createTrackedPopoverAsync(v3:_makePopoverId(), i, false)
            v2.panel.Enabled = false

            table.insert(v1, v2)
        end
    end

    v3._didPrewarm = true
end

function u27:_closeChildPopovers(a2) -- Line: 497; types: a2: table
    local _active_2, parentPopoverId, v1, v2
    local v3 = {}
    local _active = self._active
    local v4 = nil
    local v5 = nil
    local v6, v7 = self, a2

    for i, j in _active, v4, v5 do
        if j.open and j.id ~= v7.id then
            _active_2 = v6._active
            parentPopoverId = j.parentPopoverId

            while parentPopoverId do
                if parentPopoverId ~= v7.id then
                    v1 = _active_2[parentPopoverId]

                    if not v1 then
                        break
                    end

                    parentPopoverId = v1.parentPopoverId
                    continue
                else
                    v2 = true
                end

                if v2 then
                    table.insert(v3, j)
                end

                break
            end

            if false then
                table.insert(v3, j)
            end
        end
    end

    for k, n in v3 do
        v6:_closePopover(n)
    end
end

function u27:_closePopover(a2, a3, a4)
    -- Line: 523
    -- upvalues: Flags (val)
    -- types: a2: table, a3: boolean?, a4: number?
    if a4 ~= nil and a2.generation ~= a4 then
        return
    end

    if not Flags.FoundationPopoverPluginPoolReclaim then
        if not a2.open then
            return
        end

        a2.open = false
        a2.panel.Enabled = false

        if not a3 and a2.onClose then
            a2.onClose()
        end

        self._active[a2.id] = nil
        local depth_2 = a2.depth

        if not self._pool[depth_2] then
            self._pool[depth_2] = {}
        end

        table.insert(self._pool[depth_2], a2)

        return
    end

    if self._active[a2.id] ~= a2 then
        return
    end

    local openingThread = a2.openingThread

    if openingThread then
        if coroutine.status(openingThread) == "suspended" then
            task.cancel(openingThread)
        end

        a2.openingThread = nil
    end

    a2.open = false
    a2.panel.Enabled = false
    self._active[a2.id] = nil
    local onClose = a2.onClose
    a2.onClose = nil
    local depth = a2.depth

    if not self._pool[depth] then
        self._pool[depth] = {}
    end

    table.insert(self._pool[depth], a2)

    if not a3 and onClose then
        onClose()
    end
end

function u27:closeAll() -- Line: 581
    local v1 = {}

    for i, j in self._active do
        table.insert(v1, j)
    end

    for k, n in v1 do
        self:_closePopover(n)
    end
end

function u27.destroy(a1) -- Line: 595; upvalues: Flags (val)
    if Flags.FoundationPopoverPluginPoolReclaim then
        a1._destroyed = true
        a1:_reclaimAbandonedPopovers()
    end

    a1:closeAll()

    local v1 = nil
    local v2 = nil

    for i, j in a1._pool, v1, v2 do
        for k, n in j do
            if n.panel then
                n.panel:Destroy()
            end
        end
    end

    a1._pool = {}
end

return u27