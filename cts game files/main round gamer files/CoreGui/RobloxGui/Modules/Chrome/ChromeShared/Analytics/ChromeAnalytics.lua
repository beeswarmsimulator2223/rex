-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Chrome.ChromeShared.Analytics.ChromeAnalytics
-- Decompile time: 20.58 ms

local ChromeShared = script:FindFirstAncestor("ChromeShared")
local RbxAnalyticsService = game:GetService("RbxAnalyticsService")
local CorePackages = game:GetService("CorePackages")
local GuiService = game:GetService("GuiService")
local UserInputService = game:GetService("UserInputService")
local Players = game:GetService("Players")
local EngineFeature = game:GetEngineFeature("RbxAnalyticsServiceExposePlaySessionId")
local PlayerGui = Players.LocalPlayer:FindFirstChildOfClass("PlayerGui")
local Cryo = require(CorePackages.Packages.Cryo)
local Service = require(ChromeShared.Service)
local Constants = require(ChromeShared.Unibar.Constants)

require(CorePackages.Workspace.Packages.Chrome)

local isSideSheetEnabled = require(CorePackages.Workspace.Packages.InExperienceSideSheetUtils.isSideSheetEnabled)
local FFlagIntegrationsChromeShortcutTelemetry = require(ChromeShared.Parent.Flags.FFlagIntegrationsChromeShortcutTelemetry)
local Tracker = require(ChromeShared.Analytics.Tracker)
local u73 = {}
u73.__index = u73

local function getDynamicEventProps() -- Line: 94; upvalues: PlayerGui (val), Constants (val), UserInputService (val)
    local v1 = "Unknown"

    if PlayerGui then
        v1 = Constants.ANALYTICS.SCREEN_ORIENTATION_MAP[PlayerGui.CurrentScreenOrientation]
            or tostring(PlayerGui.CurrentScreenOrientation)
    end

    local v2 = Constants.ANALYTICS.INPUT_TYPE_MAP[UserInputService:GetLastInputType()]
        or tostring((UserInputService:GetLastInputType()))

    return {screen_orientation = v1, last_input_device = v2}
end

local function getTrackerName(a1, a2) -- Line: 111; types: a1: string
    return a1 .. a2
end

local function getIntegration(a1) -- Line: 115; upvalues: Service (val)
    return Service:integrations()[a1]
end

local function getInteractionSource(a1) -- Line: 119; upvalues: isSideSheetEnabled (val), Service (val)
    if isSideSheetEnabled and Service:withinOpenSideSheet(a1) then
        return "sidesheet"
    end

    if Service:withinCurrentSubmenu(a1) then
        return (Service:currentSubMenu():get())
    end

    if Service:withinCurrentTopLevelMenu(a1) then
        return "unibar"
    end

    return "unknown"
end

function u73.new()
    -- Line: 133
    -- upvalues: RbxAnalyticsService (val), Tracker (val), u73 (val), EngineFeature (val), Service (val), Cryo (val)
    -- upvalues: getDynamicEventProps (val), GuiService (val), FFlagIntegrationsChromeShortcutTelemetry (val)
    local v1 = {
        _target = "client",
        _context = "chrome",
        _defaultProps = {
            screen_width = 0,
            screen_height = 0,
            is_game_menu_opened = false,
            universeid = tostring(game.GameId),
            placeid = tostring(game.PlaceId),
            sessionid = RbxAnalyticsService:GetSessionId(),
        },
        _tracker = Tracker.new(),
    }
    local u19 = setmetatable(v1, u73)

    if EngineFeature then
        u19._defaultProps.playsessionid = RbxAnalyticsService:GetPlaySessionId()
    end

    function u19._observeIntegration(a1) -- Line: 154; upvalues: Service (upval), u19 (val)
        local u5 = Service:integrations()[a1]

        if u5 and u5.windowSize then
            u19._tracker:set("window_size_" .. a1, (u5.windowSize:get()))

            u5.windowSize:connect(function(a1_2) -- Line: 163; upvalues: u5 (val), u19 (upval), a1 (val)
                if typeof(a1_2) ~= "UDim2" then
                    return
                end

                local v1 = u5.windowSize:get()
                local v2 = u19._tracker:get("window_status_" .. a1)
                local v3 = "window_size_" .. a1

                if v2 == 1 then
                    if u19._tracker:get(v3) then
                        u19:onWindowResize(a1, v1)
                    end

                    u19._tracker:set(v3, v1)
                end
            end)
        end
    end

    function u19._resetWindowTrackers(a1) -- Line: 186; upvalues: u19 (val)
        u19._tracker:reset("window_dposition_" .. a1)
        u19._tracker:reset("window_position_" .. a1)
        u19._tracker:reset("window_size_" .. a1)
        u19._tracker:reset("window_drag_" .. a1)
        u19._tracker:reset("window_status_" .. a1)
    end

    function u19._defaultWindowTrackers(a1) -- Line: 194; upvalues: u19 (val)
        u19._resetWindowTrackers(a1)
        u19._tracker:startTime("window_time_" .. a1)
        u19._tracker:set("window_status_" .. a1, 1)
    end

    function u19._sendEvent(a1, a2)
        -- Line: 200
        -- upvalues: Cryo (upval), getDynamicEventProps (upval), u19 (val), RbxAnalyticsService (upval)
        -- types: a1: string
        local v1 = a2 or {}
        local v2 = Cryo.Dictionary.join(getDynamicEventProps(), u19._defaultProps, v1)

        RbxAnalyticsService:SendEventDeferred(u19._target, u19._context, a1, v2)
    end

    function u19._calculateWindowAbsolutePosition(a1, a2)
        -- Line: 205
        -- upvalues: u19 (val)
        -- types: a1: Vector2, a2: Vector2
        return Vector2.new(a1.X.Scale * u19._defaultProps.screen_width + a1.X.Offset - a2.Width.Offset / 2, a1.Y.Scale * u19._defaultProps.screen_height + a1.Y.Offset - a2.Height.Offset / 2)
    end

    function u19._setWindowLastPosition(a1, a2) -- Line: 214; upvalues: u19 (val); types: a2: userdata
        u19._tracker:set("window_position_" .. a1, a2)
    end

    GuiService.MenuOpened:Connect(function() -- Line: 218; upvalues: u19 (val)
        u19._defaultProps.is_game_menu_opened = not u19._defaultProps.is_game_menu_opened
    end)

    for i, j in Service:integrations() do
        u19._observeIntegration(j.id)
    end

    ;(Service:onIntegrationRegistered()):connect(function(a1) -- Line: 226; upvalues: u19 (val)
        u19._observeIntegration(a1)
    end)

    ;(Service:onIntegrationActivated()):connect(function(a1, a2)
        -- Line: 230
        -- upvalues: FFlagIntegrationsChromeShortcutTelemetry (upval), u19 (val)
        if FFlagIntegrationsChromeShortcutTelemetry then
            u19:onIconActivated(a1, a2)
            return
        end

        u19:onIconActivated(a1)
    end)

    ;(Service:onIntegrationStatusChanged()):connect(function(a1, a2)
        -- Line: 238
        -- upvalues: Service (upval), u19 (val)
        -- types: a2: number
        local v1 = Service:integrations()[a1]

        if v1 and v1.components.Window then
            if a2 == Service.IntegrationStatus.Window then
                u19:onWindowOpened(a1)
                return
            end

            u19:onWindowClosed(a1)
        end
    end)

    return u19
end

function u73.setScreenSize(a1, a2) -- Line: 252; types: a1: table, a2: userdata
    a1._defaultProps.screen_width = a2.X
    a1._defaultProps.screen_height = a2.Y

    return nil
end

function u73:onIconActivated(a2, a3)
    -- Line: 258
    -- upvalues: Service (val), Constants (val), isSideSheetEnabled (val)
    -- upvalues: FFlagIntegrationsChromeShortcutTelemetry (val)
    local v1 = Service:integrations()[a2]

    if v1 then
        local v2 = v1.notification:get()
        local v3 = 0

        if v2.type == "count" then
            v3 = tonumber(v2.value) or 0
        end

        local v4 = nil

        if v1.isActivated then
            v4 = not v1.isActivated:get()
        end

        local _sendEvent = self._sendEvent
        local ICON_ACTIVATED = Constants.ANALYTICS.ICON_ACTIVATED
        local v5 = {integration_id = a2}
        v5.source = if not isSideSheetEnabled then
            if not Service:withinCurrentSubmenu(a2) then
                if not Service:withinCurrentTopLevelMenu(a2) then "unknown" else "unibar"
            else
                Service:currentSubMenu():get()
        else
            if not Service:withinOpenSideSheet(a2) then
                if not Service:withinCurrentSubmenu(a2) then
                    if not Service:withinCurrentTopLevelMenu(a2) then "unknown" else "unibar"
                else
                    Service:currentSubMenu():get()
            else
                "sidesheet"
        v5.notification_count = v3
        v5.is_toggle_on = v4
        v5.used_shortcut = if not FFlagIntegrationsChromeShortcutTelemetry then
            nil
        else
            if not a3 then nil else a3.fromShortcut or false

        _sendEvent(ICON_ACTIVATED, v5)
    end

    return nil
end

function u73.onIconTouchBegan(a1, a2) -- Line: 286
    a1._tracker:set("icon_drag_" .. a2, 1)
    return nil
end

function u73.onIconDrag(a1, a2) -- Line: 291; upvalues: Constants (val), isSideSheetEnabled (val), Service (val)
    local v1 = "icon_drag_" .. a2

    if a1._tracker:get(v1) == 1 then
        a1._tracker:set(v1, 2)

        local _sendEvent = a1._sendEvent
        local ICON_DRAG_START = Constants.ANALYTICS.ICON_DRAG_START
        local v2 = {integration_id = a2}
        v2.source = if not isSideSheetEnabled then
            if not Service:withinCurrentSubmenu(a2) then
                if not Service:withinCurrentTopLevelMenu(a2) then "unknown" else "unibar"
            else
                Service:currentSubMenu():get()
        else
            if not Service:withinOpenSideSheet(a2) then
                if not Service:withinCurrentSubmenu(a2) then
                    if not Service:withinCurrentTopLevelMenu(a2) then "unknown" else "unibar"
                else
                    Service:currentSubMenu():get()
            else
                "sidesheet"

        _sendEvent(ICON_DRAG_START, v2)
    end

    return nil
end

function u73:onIconTouchEnded(a2, a3, a4)
    -- Line: 304
    -- upvalues: Service (val), Constants (val), isSideSheetEnabled (val)
    -- types: self: table, a3: userdata, a4: boolean
    local v1 = "icon_drag_" .. a2
    local v2 = self._tracker:get(v1)
    local v3 = Service:integrations()[a2]

    if v3 and v3.windowSize and v2 == 2 then
        self._tracker:reset(v1)
        self._setWindowLastPosition(a2, a3)

        local v4 = v3.windowSize:get()
        local _sendEvent = self._sendEvent
        local ICON_DRAG_END = Constants.ANALYTICS.ICON_DRAG_END
        local v5 = {integration_id = a2}
        v5.source = if not isSideSheetEnabled then
            if not Service:withinCurrentSubmenu(a2) then
                if not Service:withinCurrentTopLevelMenu(a2) then "unknown" else "unibar"
            else
                Service:currentSubMenu():get()
        else
            if not Service:withinOpenSideSheet(a2) then
                if not Service:withinCurrentSubmenu(a2) then
                    if not Service:withinCurrentTopLevelMenu(a2) then "unknown" else "unibar"
                else
                    Service:currentSubMenu():get()
            else
                "sidesheet"
        v5.window_position_x = a3.X
        v5.window_position_y = a3.Y
        v5.window_width = v4.Width.Offset
        v5.window_height = v4.Height.Offset
        v5.will_reposition = a4

        _sendEvent(ICON_DRAG_END, v5)
    end

    return nil
end

function u73:onWindowOpened(a2) -- Line: 331; upvalues: Service (val), Constants (val)
    local v1 = Service:integrations()[a2]
    local v2 = self._tracker:get("window_status_" .. a2)

    if v1 and v2 ~= 1 then
        self._defaultWindowTrackers(a2)

        if not self._tracker:get("window_dposition_" .. a2) and v1.windowSize then
            local v3 = v1.windowSize:get()

            if v3 then
                self:setWindowDefaultPosition(a2, (self._calculateWindowAbsolutePosition(Service:windowPosition(v1.id) or v1.startingWindowPosition or UDim2.fromOffset(0, 0), v3)))
            end
        end

        self._sendEvent(
            Constants.ANALYTICS.WINDOW_OPENED,
            {integration_id = a2}
        )
    end

    return nil
end

function u73:onWindowClosed(a2) -- Line: 357; upvalues: Constants (val)
    if self._tracker:get("window_status_" .. a2) == 1 then
        self._sendEvent(
            Constants.ANALYTICS.WINDOW_CLOSED,
            {
                integration_id = a2,
                total_open_time = self._tracker:finishTime("window_time_" .. a2),
            }
        )

        self._resetWindowTrackers(a2)
    end

    return nil
end

function u73.onWindowTouchBegan(a1, a2, a3) -- Line: 370; upvalues: Service (val); types: a1: table, a3: userdata
    local v1 = Service:integrations()[a2]

    if v1 and v1.windowSize then
        a1._tracker:set("window_drag_" .. a2, 1)
    end

    return nil
end

function u73.onWindowDrag(a1, a2, a3)
    -- Line: 378
    -- upvalues: Service (val), Constants (val)
    -- types: a1: table, a3: vector
    local v1 = "window_drag_" .. a2
    local v2 = a1._tracker:get(v1)
    local v3 = Service:integrations()[a2]

    if v3 and v3.windowSize and v2 == 1 then
        local v4 = a1._tracker:get("window_position_" .. a2)

        if v4 then
            local v5 = Vector2.new(a3.X - v4.X, a3.Y - v4.Y)

            if v5.X ~= 0 or v5.Y ~= 0 then
                a1._tracker:set(v1, 2)

                local v6 = v3.windowSize:get()
                a1._sendEvent(
                    Constants.ANALYTICS.WINDOW_DRAG_START,
                    {
                        integration_id = a2,
                        position_x = v4.X,
                        position_y = v4.Y,
                        width = v6.Width.Offset,
                        height = v6.Height.Offset,
                        is_starting_position = (a1._tracker:get("window_dposition_" .. a2)) == v4,
                    }
                )
            end
        end
    end

    return nil
end

function u73.onWindowTouchEnded(a1, a2, a3, a4)
    -- Line: 411
    -- upvalues: Service (val), Constants (val)
    -- types: a1: table, a3: userdata, a4: boolean
    local v1 = a1._tracker:get("icon_drag_" .. a2)
    local v2 = Service:integrations()[a2]

    if v1 == 2 then
        return a1:onIconTouchEnded(a2, a3, a4)
    end

    local v3 = "window_drag_" .. a2
    local v4 = a1._tracker:get(v3)

    if v2 and v2.windowSize and v4 == 2 then
        local v5 = v2.windowSize:get()
        a1._tracker:reset(v3)
        a1._setWindowLastPosition(a2, a3)

        a1._sendEvent(
            Constants.ANALYTICS.WINDOW_DRAG_END,
            {
                integration_id = a2,
                position_x = a3.X,
                position_y = a3.Y,
                width = v5.Width.Offset,
                height = v5.Height.Offset,
                will_autoposition = a4,
            }
        )
    end

    return nil
end

function u73:setWindowDefaultPosition(a2, a3) -- Line: 443; types: self: table, a3: userdata
    self._tracker:set("window_dposition_" .. a2, a3)
    self._setWindowLastPosition(a2, a3)

    return nil
end

function u73:onWindowResize(a2, a3)
    -- Line: 449
    -- upvalues: Service (val), Constants (val)
    -- types: self: table, a3: Vector2
    local v1 = Service:integrations()[a2]

    if v1 and v1.windowSize then
        local v2 = "window_size_" .. a2
        local v3 = "window_position_" .. a2
        local v4 = self._tracker:get(v2)
        local v5 = self._tracker:get(v3)
        local v6 = nil

        if v5 then
            local v7 = (v4.Height.Offset - a3.Height.Offset) / 2
            v6 = Vector2.new(v5.X + (v4.Width.Offset - a3.Width.Offset) / 2, v5.Y + v7)
        end

        if v6 then
            self._setWindowLastPosition(a2, v6)
        end

        self._tracker:set(v2, a3)

        local _sendEvent = self._sendEvent
        local WINDOW_RESIZE = Constants.ANALYTICS.WINDOW_RESIZE
        local v8 = {integration_id = a2}
        v8.previous_position_x = v5 and v5.X or nil
        v8.previous_position_y = v5 and v5.Y or nil
        v8.previous_width = v4 and v4.Width.Offset or nil
        v8.previous_height = v4 and v4.Height.Offset or nil
        v8.current_position_x = v6 and v6.X or nil
        v8.current_position_y = v6 and v6.Y or nil
        v8.current_width = a3.Width.Offset
        v8.current_height = a3.Height.Offset

        _sendEvent(WINDOW_RESIZE, v8)
    end

    return nil
end

u73.default = u73.new()

return u73