-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PopLatencyOverlay.PopLatencyOverlay
-- Decompile time: 9.56 ms

local React = require(script.Parent.React)
local Players = game:GetService("Players")
local ContentProvider = game:GetService("ContentProvider")
local HttpRbxApiService = game:GetService("HttpRbxApiService")
local HttpService = game:GetService("HttpService")
local GameplayOverlay = require(script.GameplayOverlay)
local Overlay = require(script.Overlay)
local fetchAdminStatus = require(script.fetchAdminStatus)
local observeAdminStatus = require(script.observeAdminStatus)

local function isUserAdmin(a1)
    -- Line: 30
    -- upvalues: fetchAdminStatus (val), HttpRbxApiService (val), HttpService (val), ContentProvider (val)
    return fetchAdminStatus(a1, HttpRbxApiService, HttpService, ContentProvider.BaseUrl)
end

local function PopLatencyOverlay(a1) -- Line: 34; upvalues: React (val), Overlay (val)
    return React.createElement(
        "ScreenGui",
        {Name = "PopLatencyOverlay", IgnoreGuiInset = true, ResetOnSpawn = false, DisplayOrder = 1000},
        React.createElement(Overlay, a1)
    )
end

local function useAdminAuthorization()
    -- Line: 44
    -- upvalues: React (val), observeAdminStatus (val), Players (val), isUserAdmin (val)
    local v1, u4 = React.useState(0)
    local u8 = React.useRef(nil)

    React.useEffect(
        function()
            -- Line: 48
            -- upvalues: observeAdminStatus (upval), Players (upval), isUserAdmin (upval), u4 (val), u8 (val)
            local v1, u5 = observeAdminStatus(
                Players,
                isUserAdmin,
                function() -- Line: 49; upvalues: u4 (upval)
                    u4(function(a1) -- Line: 50
                        return a1 + 1
                    end)
                end
            )
            u8.current = v1

            return function() -- Line: 56; upvalues: u8 (upval), u5 (val)
                u8.current = nil
                u5()
            end
        end,
        {}
    )

    return React.useCallback(
        function() -- Line: 62; upvalues: u8 (val)
            local current = u8.current
            local v1 = false

            if current ~= nil then
                v1 = current()
            end

            return v1
        end,
        {}
    ), v1
end

local function GameplayPopLatencyOverlay(a1) -- Line: 81; upvalues: React (val), GameplayOverlay (val)
    return React.createElement(
        "ScreenGui",
        {Name = "GameplayPopLatencyOverlay", ResetOnSpawn = false, DisplayOrder = 1000},
        React.createElement(GameplayOverlay, a1)
    )
end

return {
    ["jest.config"] = script["jest.config"],
    adminOnly = function(a1)
        -- Line: 70
        -- upvalues: useAdminAuthorization (val), React (val), PopLatencyOverlay (val)
        -- types: a1: table
        local v1, v2 = useAdminAuthorization()
        return React.createElement(
            PopLatencyOverlay,
            {
                deferServiceUntilToggle = true,
                failClosedOnProbeCheck = true,
                authorizationVersion = v2,
                authorizeToggle = v1,
            }
        )
    end,
    default = PopLatencyOverlay,
    gameplay = GameplayPopLatencyOverlay,
    gameplayAdminOnly = function(a1) -- Line: 89; upvalues: useAdminAuthorization (val), React (val), GameplayPopLatencyOverlay (val)
        local v1, v2 = useAdminAuthorization()
        return React.createElement(
            GameplayPopLatencyOverlay,
            {
                experienceService = a1.experienceService,
                authorizationVersion = v2,
                authorizeToggle = v1,
            }
        )
    end,
}