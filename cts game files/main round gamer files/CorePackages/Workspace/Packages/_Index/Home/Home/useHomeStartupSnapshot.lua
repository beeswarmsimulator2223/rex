-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Home.Home.useHomeStartupSnapshot
-- Decompile time: 3.95 ms

local GuiService = game:GetService("GuiService")
local TelemetryService = game:GetService("TelemetryService")
local Home = script:FindFirstAncestor("Home")
local Parent = Home.Parent
local React = require(Parent.React)
local getSduiApiStore = require(Parent.SduiSharedUtilities).getSduiApiStore
local HomeConstants = require(Home.HomeConstants)
local v1 = game:DefineFastInt("SduiHomeStartupSnapshotHundredthsPercent", 10000)
local u32 = {3, 10}
local u35 = {
    eventName = "sduiHomeStartupSnapshot",
    description = "SDUI Home feed, mount and selection state shortly after Home mounts",
    backends = {"EventIngest", "Points"},
    throttlingPercentage = v1,
}
u35.lastUpdated = {26, 11, 12}

local function getSelectionBucket(a1) -- Line: 27; upvalues: GuiService (val); types: a1: userdata?
    local SelectedCoreObject = GuiService.SelectedCoreObject or GuiService.SelectedObject

    if SelectedCoreObject == nil then
        return "none"
    end

    if a1 and SelectedCoreObject:IsDescendantOf(a1) then
        return "home"
    end

    return "outside"
end

local function getSelectableBucket(a1) -- Line: 35; types: a1: userdata?
    if a1 == nil then
        return "noFrame"
    end

    local v1 = 0

    for i, j in a1:GetDescendants() do
        if j:IsA("GuiObject") and j.Selectable and j.Visible then
            v1 = v1 + 1

            if v1 >= 6 then
                return "6+"
            end
        end
    end

    if v1 == 0 then
        return "0"
    end

    return "1-5"
end

local function logSnapshot(a1, a2, a3)
    -- Line: 53
    -- upvalues: getSduiApiStore (val), HomeConstants (val), TelemetryService (val), u35 (val), GuiService (val)
    -- upvalues: getSelectableBucket (val)
    -- types: a1: string, a2: userdata?, a3: table?
    local v1 = getSduiApiStore()
    local ConfigKey = HomeConstants.ConfigKey
    local v2 = v1.getData(ConfigKey).status(false)
    local v3 = {}
    local v4 = {stage = a1}
    v4.status = if v2 == "Ready" then
        v2
    else
        if v2 == "NotReady" then v2 else if v2 ~= "Failed" then "unknown" else v2
    v4.hasRoot = tostring(v1.getRootConfig(ConfigKey, false, HomeConstants.FeedEntryCacheKey) ~= nil)
    v4.inFlight = tostring((v1.isInFlight(ConfigKey)))
    v4.navFocused = if not a3 then "unknown" else tostring((a3.isFocused()))
    local SelectedCoreObject = GuiService.SelectedCoreObject or GuiService.SelectedObject
    v4.selection = if SelectedCoreObject ~= nil then
        if not a2 then
            "outside"
        else
            if not SelectedCoreObject:IsDescendantOf(a2) then "outside" else "home"
    else
        "none"
    v4.selectables = getSelectableBucket(a2)
    v3.customFields = v4
    v3.standardizedFields = {
        Enum.TelemetryStandardizedField.AddSessionInfo,
        Enum.TelemetryStandardizedField.AddOsInfo,
    }

    TelemetryService:LogEvent(u35, v3)
end

return function(a1, a2)
    -- Line: 78
    -- upvalues: React (val), u32 (val), logSnapshot (val)
    -- types: a1: userdata?, a2: table?
    local u5 = React.useRef(a1)
    u5.current = a1
    local u9 = React.useRef(a2)
    u9.current = a2

    React.useEffect(
        function() -- Line: 84; upvalues: u32 (upval), logSnapshot (upval), u5 (val), u9 (val)
            local delay
            local u0 = {}

            for i, j in u32 do
                delay = task.delay
                u0[i] = (delay(
                    j,
                    function()
                        -- Line: 87
                        -- upvalues: u0 (val), i (val), logSnapshot (upval), j (val), u5 (upval), u9 (upval)
                        u0[i] = nil
                        pcall(logSnapshot, ("%*s"):format(j), u5.current, u9.current)
                    end
                ))
            end

            return function() -- Line: 93; upvalues: u0 (val)
                for i, j in u0 do
                    task.cancel(j)
                end
            end
        end,
        {}
    )
end