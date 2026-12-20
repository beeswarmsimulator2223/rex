-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PlayerList.PlayerList.Common.PlayerContextualMenuStore
-- Decompile time: 24.18 ms

local Parent_2 = script.Parent.Parent
local Parent = Parent_2.Parent
local GuiService = game:GetService("GuiService")
local Players = game:GetService("Players")
local Signals = require(Parent.Signals)
local resolveDisplayName = require(Parent_2.Common.resolveDisplayName)
local getHeadshotThumbnail = require(Parent_2.Common.getHeadshotThumbnail)

require(script.Parent.PlayerListContextMenuTelemetryAction)

local u30 = nil

local function getContextMenuTelemetry() -- Line: 15; upvalues: u30 (ref)
    if u30 == nil then
        u30 = require(script.Parent.PlayerListContextMenuTelemetry)
    end

    return u30
end

local v1, v2 = Signals.createSignal(nil)
local u38 = v1
local u39 = v2
local v3, v4 = Signals.createSignal(nil)
local u46 = v3
local u47 = v4
local u48 = {}
local u49 = 0

local function consumeOnceGroup(a1) -- Line: 79; upvalues: u49 (ref), u48 (val); types: a1: string
    u49 = u49 + 1
    local u3 = u49
    u48[a1] = u3

    task.delay(
        5,
        function() -- Line: 83; upvalues: u48 (upval), a1 (val), u3 (val)
            if u48[a1] == u3 then
                u48[a1] = nil
            end
        end
    )
end

local function setMenuData(a1) -- Line: 90; upvalues: u38 (ref), u47 (ref), u48 (val), u39 (ref), u30 (ref)
    local v1 = false

    if a1 ~= nil then
        v1 = u38(false) == nil
    end

    u47(nil)
    table.clear(u48)
    u39(a1)

    if v1 then
        if u30 == nil then
            u30 = require(script.Parent.PlayerListContextMenuTelemetry)
        end

        u30.logAction("menu_open", a1.telemetry)
    end
end

local u52 = nil
local u53 = nil
local u54 = false
local u55 = 0

local function closeContextMenu()
    -- Line: 112
    -- upvalues: u38 (ref), u55 (ref), u47 (ref), u30 (ref), u48 (val), u39 (ref), u53 (ref)
    local v1 = u38(false)
    u55 = u55 + 1

    u47(nil)

    if v1 == nil then
        return
    end

    if u30 == nil then
        u30 = require(script.Parent.PlayerListContextMenuTelemetry)
    end

    u30.logAction("menu_close", v1.telemetry)
    u47(nil)
    table.clear(u48)
    u39(nil)

    if u53 then
        u53()
    end
end

local function fallbackMenuData(a1, a2)
    -- Line: 160
    -- upvalues: GuiService (val), closeContextMenu (val), Players (val), resolveDisplayName (val)
    -- upvalues: getHeadshotThumbnail (val)
    -- types: a2: userdata?
    local v1 = {}

    if GuiService:GetInspectMenuEnabled() then
        table.insert(
            v1,
            {
                key = "examine",
                label = "Examine avatar",
                telemetryAction = "avatar_examine",
                onActivated = function() -- Line: 167; upvalues: GuiService (upval), a1 (val), closeContextMenu (upval)
                    GuiService:InspectPlayerFromUserIdWithCtx(a1.UserId, "leaderBoard")
                    closeContextMenu()
                end,
            }
        )
    end

    local LocalPlayer = Players.LocalPlayer
    local v2 = {
        player = a1,
        header = {
            displayName = resolveDisplayName(a1),
            username = ("@%*"):format(a1.Name),
            thumbnail = getHeadshotThumbnail(a1.UserId),
        },
        items = v1,
        anchorPosition = a2,
    }
    local v3 = {}
    local v4 = false

    if LocalPlayer ~= nil then
        v4 = a1 == LocalPlayer
    end

    v3.isSelf = v4
    v2.telemetry = v3

    return v2
end

local u64 = nil
local u65 = nil

local function logItemActivated(a1) -- Line: 247; upvalues: u38 (ref), u30 (ref); types: a1: table
    if a1.telemetryAction ~= nil then
        local v1 = u38(false)

        if u30 == nil then
            u30 = require(script.Parent.PlayerListContextMenuTelemetry)
        end

        u30.logAction(a1.telemetryAction, v1 and v1.telemetry)
    end
end

return {
    getMenuData = u38,
    setMenuData = setMenuData,
    setMenuDataIfCurrent = function(a1, a2) -- Line: 144; upvalues: u55 (ref), setMenuData (val); types: a2: number
        if a2 ~= u55 then
            return false
        end

        setMenuData(a1)

        return true
    end,
    openContextMenu = function(a1, a2, a3)
        -- Line: 186
        -- upvalues: u55 (ref), u47 (ref), u52 (ref), setMenuData (val), fallbackMenuData (val)
        -- types: a2: userdata?
        u55 = u55 + 1
        u47(nil)

        if u52 then
            u52(a1, a2, u55, a3)
            return
        end

        setMenuData((fallbackMenuData(a1, a2)))
    end,
    toggleContextMenu = function(a1, a2, a3)
        -- Line: 214
        -- upvalues: u38 (ref), closeContextMenu (val), u65 (ref), u64 (ref), u55 (ref), u47 (ref), u52 (ref)
        -- upvalues: setMenuData (val), fallbackMenuData (val)
        -- types: a2: userdata?, a3: userdata?
        local v1 = u38(false)

        if v1 ~= nil and v1.player == a1 then
            closeContextMenu()
            return
        end

        u65 = a1
        u64 = a3
        u55 = u55 + 1

        u47(nil)

        if u52 then
            u52(a1, a2, u55, nil)
            return
        end

        setMenuData((fallbackMenuData(a1, a2)))
    end,
    getAnchorRow = function() -- Line: 205; upvalues: u38 (ref), u65 (ref), u64 (ref)
        local v1 = u38(false)

        if v1 ~= nil and v1.player == u65 then
            return u64
        end

        return nil
    end,
    closeContextMenu = closeContextMenu,
    setContextMenuOpener = function(a1) -- Line: 225; upvalues: u52 (ref); types: a1: function?
        u52 = a1
    end,
    setOnDismiss = function(a1) -- Line: 130; upvalues: u53 (ref); types: a1: function?
        u53 = a1
    end,
    setSuppressNextDismissRestore = function(a1) -- Line: 134; upvalues: u54 (ref); types: a1: boolean
        u54 = a1
    end,
    takeSuppressNextDismissRestore = function() -- Line: 138; upvalues: u54 (ref)
        local v1 = u54
        u54 = false

        return v1
    end,
    buildMenuHeader = function(a1) -- Line: 152; upvalues: resolveDisplayName (val), getHeadshotThumbnail (val)
        return {
            displayName = resolveDisplayName(a1),
            username = ("@%*"):format(a1.Name),
            thumbnail = getHeadshotThumbnail(a1.UserId),
        }
    end,
    reset = function()
        -- Line: 234
        -- upvalues: u55 (ref), u47 (ref), u48 (val), u39 (ref), u52 (ref), u53 (ref), u54 (ref), u64 (ref), u65 (ref)
        u55 = u55 + 1
        u47(nil)
        table.clear(u48)
        u39(nil)
        u47(nil)

        u52 = nil
        u53 = nil
        u54 = false
        u64 = nil
        u65 = nil
    end,
    getPendingConfirmKey = u46,
    activateMenuItem = function(a1)
        -- Line: 254
        -- upvalues: u48 (val), u46 (ref), u49 (ref), u47 (ref), u38 (ref), u30 (ref)
        -- types: a1: table
        local v1

        if a1.onceGroup ~= nil and u48[a1.onceGroup] ~= nil then
            return
        end

        if not a1.requiresConfirm then
            if u46() ~= nil then
                u47(nil)
            end

            if a1.onceGroup ~= nil then
                local onceGroup_2 = a1.onceGroup
                u49 = u49 + 1
                local u63 = u49
                u48[onceGroup_2] = u63

                task.delay(
                    5,
                    function() -- Line: 83; upvalues: u48 (upval), onceGroup_2 (val), u63 (val)
                        if u48[onceGroup_2] == u63 then
                            u48[onceGroup_2] = nil
                        end
                    end
                )
            end

            if a1.telemetryAction ~= nil then
                v1 = u38(false)

                if u30 == nil then
                    u30 = require(script.Parent.PlayerListContextMenuTelemetry)
                end

                u30.logAction(a1.telemetryAction, v1 and v1.telemetry)
            end

            if a1.onActivated then
                a1.onActivated()
            end

            return
        end

        if u46() ~= a1.key then
            u47(a1.key)
            return
        end

        if a1.onceGroup ~= nil then
            local onceGroup = a1.onceGroup
            u49 = u49 + 1
            local u14 = u49
            u48[onceGroup] = u14

            task.delay(
                5,
                function() -- Line: 83; upvalues: u48 (upval), onceGroup (val), u14 (val)
                    if u48[onceGroup] == u14 then
                        u48[onceGroup] = nil
                    end
                end
            )
        end

        u47(nil)

        if a1.telemetryAction ~= nil then
            v1 = u38(false)

            if u30 == nil then
                u30 = require(script.Parent.PlayerListContextMenuTelemetry)
            end

            u30.logAction(a1.telemetryAction, v1 and v1.telemetry)
        end

        if not a1.onActivated then
            return
        end

        a1.onActivated()
    end,
}