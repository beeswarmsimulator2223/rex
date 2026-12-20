-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.UiShellEvents.UiShellEvents.Hooks.useLogOrientationChanged
-- Decompile time: 5.91 ms

local UiShellEvents = script:FindFirstAncestor("UiShellEvents")
local Parent = UiShellEvents.Parent
local React = require(Parent.React)
local useNavigation = require(Parent.Navigation).useNavigation
local useCurrentCamera = require(Parent.RobloxAppHooks).useCurrentCamera
local useDeviceOrientation = require(Parent.RobloxAppHooks).useDeviceOrientation
local getCurrentRouteState = require(Parent.Navigation).getCurrentRouteState

require(Parent.RobloxAppEnums)

local orientationChangedEvent = require(UiShellEvents.Analytics.orientationChangedEvent)
local u37 = game:DefineFastFlag("LogSessionOnOrientationChange", false)
local SessionService = if not u37 then nil else game:GetService("SessionService")
local u44 = {
    [Enum.ScreenOrientation.LandscapeLeft] = "LandscapeLeft",
    [Enum.ScreenOrientation.LandscapeRight] = "LandscapeRight",
    [Enum.ScreenOrientation.LandscapeSensor] = "LandscapeSensor",
    [Enum.ScreenOrientation.Portrait] = "Portrait",
    [Enum.ScreenOrientation.Sensor] = "Sensor",
}

local function round(a1) -- Line: 25; types: a1: number
    return (math.floor(a1 or 0.5))
end

return function(a1, a2, a3)
    -- Line: 29
    -- upvalues: useNavigation (val), useCurrentCamera (val), useDeviceOrientation (val), getCurrentRouteState (val)
    -- upvalues: u44 (val), React (val), u37 (val), SessionService (val), orientationChangedEvent (val)
    -- types: a3: string?
    local v1 = useNavigation()
    local u6 = useCurrentCamera()
    local u8 = useDeviceOrientation()
    local v2 = getCurrentRouteState(v1) or {}
    local name = a3

    if not name then
        name = v2.name
    end

    local u20 = u44[a2]
    local v3 = {a1, u8, u20}

    React.useEffect(
        function()
            -- Line: 42
            -- upvalues: u8 (val), u20 (val), u37 (upval), SessionService (upval), orientationChangedEvent (upval)
            -- upvalues: a1 (val), name (val), u6 (val)
            local v1 = tostring(game.GameId)
            local v2 = if v1 ~= "0" then "experience" else "app"

            if u8 or u20 then
                local v3 = nil
                local v4 = nil
                local v5 = nil
                local v6 = nil

                if u37 and SessionService then
                    if SessionService:SessionExists("level2a") then
                        v3 = SessionService:GetSessionID("level2a")
                        v5 = SessionService:GetSessionTag("level2a")
                    end

                    if SessionService:SessionExists("level2b") then
                        v4 = SessionService:GetSessionID("level2b")
                        v6 = SessionService:GetSessionTag("level2b")
                    end
                end

                orientationChangedEvent(
                    a1,
                    v2,
                    {
                        deviceOrientation = u8,
                        experienceOrientation = u20,
                        page = name,
                        viewportX = math.floor(u6.ViewportSize.X or 0.5),
                        viewportY = math.floor(u6.ViewportSize.Y or 0.5),
                        universeId = v1,
                        l2a_session_id = v3,
                        l2b_session_id = v4,
                        l2a_session_tag = v5,
                        l2b_session_tag = v6,
                    }
                )
            end
        end,
        v3
    )
end