-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FlyoutSidePanel.FlyoutSidePanel.FlyoutTooltipManager
-- Decompile time: 3.12 ms

local AppStorageService = game:GetService("AppStorageService")
local u10 = game:DefineFastInt("IAFlyoutTooltipMaxShownCount", 5)
local u16 = game:DefineFastInt("IAFlyoutDailyTooltipMaxShownCount", 3)
local u17 = {}
u17.__index = u17

local function isSameDate(a1, a2) -- Line: 23; types: a1: number, a2: number
    local v1 = os.date("*t", a1)
    local v2 = os.date("*t", a2)
    local v3 = false

    if v1.year == v2.year then
        v3 = false

        if v1.month == v2.month then
            v3 = v1.day == v2.day
        end
    end

    return v3
end

local function readStorage() -- Line: 29; upvalues: AppStorageService (val)
    local success, err = pcall(function() -- Line: 30; upvalues: AppStorageService (upval)
        return AppStorageService:GetItem("IAFlyoutEntryPointTooltip")
    end)

    if success and err then
        if err == "FLYOUT_OPENED" then
            return 0, 0, 0
        end

        if string.find(err, ",") then
            local v1, v2, v3 = string.match(err, "(%d+),(%d+),(%d+)")
            local v4 = tonumber(v1) or 0
            local v5 = tonumber(v2) or 0
            local v6 = tonumber(v3)

            if v6 then
                return v4, v5, v6
            end
        end
    end

    return 0, 0, 0
end

function u17.new() -- Line: 51; upvalues: u17 (val)
    return (setmetatable(
        {
            _hasChecked = false,
            _dailyCount = 0,
            _totalCount = 0,
            _getTime = function() -- Line: 56
                return os.time()
            end,
        },
        u17
    ))
end

function u17.setTimeProvider(a1, a2) -- Line: 63; types: a2: function
    a1._getTime = a2
end

function u17.flyoutSidePanelOpened(a1) -- Line: 67; upvalues: u10 (val), AppStorageService (val)
    if a1._dailyCount < u10 then
        a1._dailyCount = u10
        AppStorageService:SetItem("IAFlyoutEntryPointTooltip", (string.format("%d,%d,%d", a1:_getTime(), a1._dailyCount, a1._totalCount)))
        AppStorageService:Flush()
    end
end

function u17.getTooltipCount(a1) -- Line: 78
    return a1._totalCount
end

function u17:tooltipSeenTimeHelper(a2) -- Line: 82; upvalues: u16 (val), u10 (val); types: a2: number
    local v1 = os.date("*t", (self:_getTime()))
    local v2 = os.date("*t", a2)
    local v3 = false

    if v1.year == v2.year then
        v3 = false

        if v1.month == v2.month then
            v3 = v1.day == v2.day
        end
    end

    if not v3 then
        self._dailyCount = 0
    end

    v3 = false

    if self._dailyCount < u16 then
        v3 = self._totalCount < u10
    end

    return v3
end

function u17:updateTooltipAppStorageValue() -- Line: 92; upvalues: AppStorageService (val)
    self._dailyCount = self._dailyCount + 1
    self._totalCount = self._totalCount + 1

    AppStorageService:SetItem("IAFlyoutEntryPointTooltip", (string.format("%d,%d,%d", self:_getTime(), self._dailyCount, self._totalCount)))
    AppStorageService:Flush()
end

function u17.isTooltipActive(a1) -- Line: 101; upvalues: readStorage (val), u10 (val)
    if a1._hasChecked then
        return false
    end

    a1._hasChecked = true
    local v1, v2, v3 = readStorage()
    a1._dailyCount = v2
    a1._totalCount = v3

    if not (u10 <= a1._dailyCount) and not (u10 <= a1._totalCount) then
        if not a1:tooltipSeenTimeHelper(v1) then
            return false
        end

        a1:updateTooltipAppStorageValue()

        return true
    end

    return false
end

return u17.new()