-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AccountUpgrade.AccountUpgrade["AccountUpgrade.storybook"]
-- Decompile time: 8.49 ms

local AccountUpgrade = script:FindFirstAncestor("AccountUpgrade")
local Parent = AccountUpgrade.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local ReactRoblox = require(Parent.ReactRoblox)
local Http = require(Parent.Dev.Http)
local mockHttpResponse = require(Parent.Dev.UnitTestHelpers).mockHttpResponse
local Promise = require(Parent.Promise)
local RoactNetworking = require(Parent.RoactServiceTags).RoactNetworking
local mockServices = (require(Parent.Dev.AuthTestHelpers)).TestHelpers.mockServices
local FoundationProvider = Foundation.FoundationProvider
local ColorMode = Foundation.Enums.ColorMode
local Device = Foundation.Enums.Device
local StatusCodes = Http.StatusCodes

local function validationEndpoint(a1)
    -- Line: 23
    -- upvalues: Promise (val), mockHttpResponse (val), StatusCodes (val)
    -- types: a1: string
    return Promise.resolve(
        mockHttpResponse.new(
            a1,
            {code = 0},
            0,
            StatusCodes.OK
        )
    )
end

local u44 = {
    Default = {themeName = "Dark", fontName = "Gotham"},
    Dark = {themeName = "Dark", fontName = "Gotham"},
    Light = {themeName = "Light", fontName = "Gotham"},
}
local u48 = {Default = ColorMode.Dark, Dark = ColorMode.Dark, Light = ColorMode.Light}
local u52 = {
    Default = "Desktop",
    Desktop = "Desktop",
    Phone = "Phone",
    Tablet = "Tablet",
    Console = "Console",
}

return {
    name = "AccountUpgrade",
    roact = React,
    reactRoblox = ReactRoblox,
    mapStory = function(a1)
        -- Line: 47
        -- upvalues: u44 (val), u52 (val), u48 (val), mockServices (val), React (val), FoundationProvider (val)
        -- upvalues: Device (val), RoactNetworking (val), validationEndpoint (val)
        return function(a1_2)
            -- Line: 48
            -- upvalues: u44 (upval), u52 (upval), u48 (upval), mockServices (upval), React (upval)
            -- upvalues: FoundationProvider (upval), Device (upval), a1 (val), RoactNetworking (upval)
            -- upvalues: validationEndpoint (upval)
            local Default = a1_2 and u44[a1_2.theme] or u44.Default
            local v1 = a1_2 and u52[a1_2.platform] or "Desktop"
            local Default_2 = a1_2 and u48[a1_2.theme] or u48.Default
            local v2 = mockServices
            local v3 = {}
            local createElement = React.createElement
            local v4 = {colorMode = Default_2}
            local Desktop = a1_2 and Device[a1_2.platform] or Device.Desktop
            v4.device = Desktop
            v4.overlayGui = a1_2 and a1_2.focus
            local v5 = {Story = React.createElement(a1, a1_2)}
            v3.FoundationProvider = createElement(FoundationProvider, v4, v5)

            return v2(
                v3,
                {
                    includeStoreProvider = true,
                    appStyle = {
                        themeName = Default.themeName,
                        fontName = Default.fontName,
                        deviceType = v1,
                    },
                    extraServices = {[RoactNetworking] = validationEndpoint},
                }
            )
        end
    end,
    storyRoots = {AccountUpgrade},
}