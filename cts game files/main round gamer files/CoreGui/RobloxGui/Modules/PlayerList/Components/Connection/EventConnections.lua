-- Script path: game:GetService("CoreGui").RobloxGui.Modules.PlayerList.Components.Connection.EventConnections
-- Decompile time: 1.11 ms

local CorePackages = game:GetService("CorePackages")
local Roact = require(CorePackages.Packages.Roact)
local PlayerServiceConnector = require(script.Parent.PlayerServiceConnector)
local CoreGuiConnector = require(script.Parent.CoreGuiConnector)
local SocialConnector = require(script.Parent.SocialConnector)
local GuiServiceConnector = require(script.Parent.GuiServiceConnector)
local UserInputServiceConnector = require(script.Parent.UserInputServiceConnector)
local ScreenSizeConnector = require(script.Parent.ScreenSizeConnector)
local v1 = Roact.PureComponent:extend("EventConnections")

function v1.render(a1)
    -- Line: 17
    -- upvalues: Roact (val), PlayerServiceConnector (val), CoreGuiConnector (val), SocialConnector (val)
    -- upvalues: GuiServiceConnector (val), UserInputServiceConnector (val), ScreenSizeConnector (val)
    return Roact.createFragment({
        PlayerServiceConnector = Roact.createElement(PlayerServiceConnector),
        CoreGuiConnector = Roact.createElement(CoreGuiConnector),
        SocialConnector = Roact.createElement(SocialConnector),
        GuiServiceConnector = Roact.createElement(GuiServiceConnector),
        UserInputServiceConnector = Roact.createElement(UserInputServiceConnector),
        ScreenSizeConnector = Roact.createElement(ScreenSizeConnector),
    })
end

return v1