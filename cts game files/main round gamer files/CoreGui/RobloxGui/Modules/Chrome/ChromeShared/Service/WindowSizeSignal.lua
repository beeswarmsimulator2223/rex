-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Chrome.ChromeShared.Service.WindowSizeSignal
-- Decompile time: 4.72 ms

local ChromeShared = script:FindFirstAncestor("ChromeShared")
local CorePackages = game:GetService("CorePackages")
local Signal = (require(CorePackages.Workspace.Packages.AppCommonLib)).Signal

require(CorePackages.Workspace.Packages.Chrome)

local ViewportUtil = require(ChromeShared.Service.ViewportUtil)
local Constants = require(ChromeShared.Unibar.Constants)
local SharedFlags = require(CorePackages.Workspace.Packages.SharedFlags)
local FFlagChromeWindowSignalConstraintsToggle = SharedFlags.FFlagChromeWindowSignalConstraintsToggle
local FFlagKeepSideSheetOpenBesideMenu = SharedFlags.FFlagKeepSideSheetOpenBesideMenu

local function getConstrainedWindowSize(a1, a2, a3)
    -- Line: 19
    -- upvalues: ViewportUtil (val), FFlagChromeWindowSignalConstraintsToggle (val), Constants (val)
    -- types: a1: number, a2: number, a3: boolean?
    local v1 = ViewportUtil.mobileDevice:get()
    local v2 = ViewportUtil.screenSize:get()
    local v3 = v2.X < v2.Y
    local v4 = a1
    local v5 = a2

    if v1 then
        if not FFlagChromeWindowSignalConstraintsToggle or not a3 then
            if v3 then
                v5 = math.min(a2, Constants.MAX_HEIGHT_PORTRAIT)
                v4 = math.min(a1, Constants.MAX_WIDTH_PORTRAIT)
            elseif not v3 then
                v5 = math.min(a2, Constants.MAX_HEIGHT_LANDSCAPE)
                v4 = math.min(a1, Constants.MAX_WIDTH_LANDSCAPE)
            end
        end
    end

    return UDim2.new(0, v4, 0, v5)
end

local u37 = {}
u37.__index = u37

function u37.new(a1, a2, a3, a4)
    -- Line: 44
    -- upvalues: FFlagChromeWindowSignalConstraintsToggle (val), getConstrainedWindowSize (val), Constants (val)
    -- upvalues: Signal (val), u37 (val)
    -- types: a1: number?, a2: number?, a3: boolean?, a4: boolean?
    local v1 = {}
    local v2 = if not FFlagChromeWindowSignalConstraintsToggle then
        getConstrainedWindowSize(a1 or Constants.DEFAULT_WIDTH, a2 or Constants.DEFAULT_HEIGHT)
    else
        getConstrainedWindowSize(a1 or Constants.DEFAULT_WIDTH, a2 or Constants.DEFAULT_HEIGHT, a4 or false)
    v1._state = v2
    v1._isLarge = a3 or false
    v1._ignoreConstraints = if not FFlagChromeWindowSignalConstraintsToggle then nil else a4 or false
    v1._changeSignal = Signal.new()

    return (setmetatable(v1, u37))
end

function u37:connect(a2) -- Line: 68
    return self._changeSignal:connect(a2)
end

function u37:requestSize(a2, a3, a4)
    -- Line: 77
    -- upvalues: FFlagKeepSideSheetOpenBesideMenu (val), FFlagChromeWindowSignalConstraintsToggle (val)
    -- upvalues: getConstrainedWindowSize (val)
    -- types: self: table, a2: number, a3: number, a4: boolean?
    if FFlagKeepSideSheetOpenBesideMenu then
        self._requestIgnoreConstraints = a4 == true
    end

    local v1 = if not FFlagKeepSideSheetOpenBesideMenu then
        if not FFlagChromeWindowSignalConstraintsToggle then
            getConstrainedWindowSize(a2, a3)
        else
            getConstrainedWindowSize(a2, a3, self._ignoreConstraints)
    else
        if a4 ~= true then
            if not FFlagChromeWindowSignalConstraintsToggle then
                getConstrainedWindowSize(a2, a3)
            else
                getConstrainedWindowSize(a2, a3, self._ignoreConstraints)
        else
            UDim2.new(0, a2, 0, a3)

    if self._state ~= v1 then
        self._state = v1
        self._changeSignal:fire(v1)
    end
end

function u37.toggleIsLarge(a1) -- Line: 97
    local v1 = not a1._isLarge
    a1._isLarge = v1

    a1._changeSignal:fire(v1)
end

function u37:get() -- Line: 103
    return self._state
end

function u37.getIsLarge(a1) -- Line: 107
    return a1._isLarge
end

function u37.updateConstraints(a1) -- Line: 112; upvalues: FFlagKeepSideSheetOpenBesideMenu (val)
    a1:requestSize(a1._state.Width.Offset, a1._state.Height.Offset, if not FFlagKeepSideSheetOpenBesideMenu then nil else a1._requestIgnoreConstraints)
end

return u37