-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Shell.ScreenManager
-- Decompile time: 9.81 ms

local CoreGui = game:GetService("CoreGui")
local CorePackages = game:GetService("CorePackages")
local RobloxGui = CoreGui.RobloxGui
local Shell = RobloxGui:FindFirstChild("Modules"):FindFirstChild("Shell")
local Analytics = require(script.Parent.Analytics)
local AppState = require(script.Parent.AppState)
local GlobalSettings = require(script.Parent.GlobalSettings)
local ScreenItem = require(script.Parent.Models.ScreenItem)
local PageHeartbeatTimer = require(script.Parent.PageHeartbeatTimer)
local InsertScreen = require(script.Parent.Actions.InsertScreen)
local RemoveScreen = require(script.Parent.Actions.RemoveScreen)
local contentHistory = require(Shell.XboxPrimaryNav:FindFirstChild("contentHistory"))
local GetFIntXboxPrimaryNavABLogging = require(Shell.Flags.GetFIntXboxPrimaryNavABLogging)
local Create = (require(CorePackages.Workspace.Packages.AppCommonLib)).Create
local u74 = {}
local u75 = {}
local u76 = {RobloxGui}

local function getScreenPriority(a1) -- Line: 25; upvalues: GlobalSettings (val)
    local DefaultPriority = GlobalSettings.DefaultPriority

    if a1.GetPriority ~= nil then
        DefaultPriority = a1:GetPriority()
    end

    return DefaultPriority
end

local function setRBXEventStream_Screen(a1, a2) -- Line: 33; upvalues: Analytics (val)
    if a1 and type(a1.GetAnalyticsInfo) == "function" then
        local AnalyticsInfo = a1:GetAnalyticsInfo()

        if type(AnalyticsInfo) == "table" and AnalyticsInfo[Analytics.WidgetNames("WidgetId")] then
            AnalyticsInfo.Status = a2
            Analytics.SetRBXEventStream("Widget", AnalyticsInfo)
        end
    end
end

function u74.GetScreenGuiByPriority(a1, a2) -- Line: 43; upvalues: u76 (val), Create (val), CoreGui (val)
    local v1 = math.max(1, a2)

    if not u76[v1] then
        local ScreenGui, v2

        for i = 1, v1 do
            if not u76[i] then
                ScreenGui = Create("ScreenGui")
                v2 = {Name = "AppShell" .. tostring(i), Parent = CoreGui}
                u76[i] = (ScreenGui(v2))
            end
        end
    end

    return u76[v1]
end

function u74.OpenScreen(a1, a2, a3)
    -- Line: 60
    -- upvalues: u75 (val), ScreenItem (val), GlobalSettings (val), GetFIntXboxPrimaryNavABLogging (val), u74 (val)
    -- upvalues: contentHistory (val), AppState (val), InsertScreen (val)
    if a3 == nil then
        a3 = true
    end

    local v1 = tostring(a2)
    u75[v1] = {isShown = false, screen = a2}
    local new = ScreenItem.new
    local DefaultPriority = GlobalSettings.DefaultPriority

    if a2.GetPriority ~= nil then
        DefaultPriority = a2:GetPriority()
    end

    local v2 = new(
        v1,
        DefaultPriority,
        {hidePrevious = a3}
    )

    if 0 < GetFIntXboxPrimaryNavABLogging() then
        local TopScreen = u74:GetTopScreen()

        if TopScreen then
            contentHistory:setLastSelectedContent(TopScreen)
        end
    end

    AppState.store:dispatch((InsertScreen(v2)))
end

function u74.CloseCurrent(a1, a2) -- Line: 87; upvalues: AppState (val), u75 (val), RemoveScreen (val)
    local ScreenList = AppState.store:getState().ScreenList
    local v1 = false

    if #ScreenList > 0 then
        v1 = ScreenList[1]
    end

    if v1 and u75[v1.id] then
        if a2 and v1.id ~= tostring(a2) then
            return
        end

        AppState.store:dispatch((RemoveScreen(v1)))
    end
end

local function handleScreensRemoved(a1) -- Line: 104; upvalues: u75 (val), setRBXEventStream_Screen (val)
    local screen, v1
    local v2 = {}

    for i, v in ipairs(a1) do
        v2[v.id] = true
    end

    local v3 = {}

    for k, i2 in pairs(u75) do
        if not v2[k] then
            table.insert(v3, k)
        end
    end

    for i3, j in ipairs(v3) do
        v1 = u75[j]

        if v1 then
            screen = v1.screen
            screen:RemoveFocus()
            screen:Hide()

            if screen.ScreenRemoved then
                screen:ScreenRemoved()
            end

            setRBXEventStream_Screen(screen, "Close")
        end

        u75[j] = nil
    end
end

local function handleScreensAdded(a1)
    -- Line: 136
    -- upvalues: u75 (val), setRBXEventStream_Screen (val), PageHeartbeatTimer (val), Analytics (val)
    local GetAnalyticsInfo, hidePrevious, screen, v1, v2
    local v3 = a1

    for i = #a1, 1, -1 do
        v1 = u75[v3[i].id]

        if v1 then
            screen = v1.screen

            if i <= 1 then
                if not v1.isShown then
                    screen:Show()

                    v1.isShown = true
                    setRBXEventStream_Screen(screen, "Show")
                end

                screen:Focus()
                setRBXEventStream_Screen(screen, "Focus")

                GetAnalyticsInfo = v1.screen.GetAnalyticsInfo
                    and v1.screen.GetAnalyticsInfo()

                if GetAnalyticsInfo then
                    PageHeartbeatTimer.onPageChanged(GetAnalyticsInfo[Analytics.WidgetNames("WidgetId")])
                end
            else
                hidePrevious = true
                v2 = v3[i - 1]

                if v2 and v2.data then
                    hidePrevious = v2.data.hidePrevious
                end

                screen:RemoveFocus()

                if hidePrevious then
                    screen:Hide()

                    v1.isShown = false
                end

                if not v1.isShown and not hidePrevious then
                    screen:Show()

                    v1.isShown = true
                end
            end
        end
    end

    Analytics.reportPageChanged()
end

local function update(a1) -- Line: 181; upvalues: handleScreensRemoved (val), handleScreensAdded (val)
    handleScreensRemoved(a1)
    handleScreensAdded(a1)
end

AppState.store.changed:connect(function(a1, a2)
    -- Line: 186
    -- upvalues: handleScreensRemoved (val), handleScreensAdded (val)
    local ScreenList = a1.ScreenList

    if ScreenList == a2.ScreenList then
        return
    end

    handleScreensRemoved(ScreenList)
    handleScreensAdded(ScreenList)
end)

function u74.GetTopScreen(a1) -- Line: 197; upvalues: AppState (val), u75 (val)
    local ScreenList = AppState.store:getState().ScreenList

    if ScreenList and #ScreenList > 0 then
        return u75[ScreenList[1].id].screen
    end

    return nil
end

return u74