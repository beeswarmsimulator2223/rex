-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Settings.Pages.ShareGame.Reducers.Page
-- Decompile time: 1.62 ms

local CorePackages = game:GetService("CorePackages")
local ShareGame = game:GetService("CoreGui").RobloxGui.Modules.Settings.Pages.ShareGame
local Immutable = require(CorePackages.Workspace.Packages.AppCommonLib).Immutable
local Constants = require(ShareGame.Constants)
local OpenPage = require(ShareGame.Actions.OpenPage)
local ClosePage = require(ShareGame.Actions.ClosePage)

return function(a1, a2) -- Line: 11; upvalues: Constants (val), OpenPage (val), Immutable (val), ClosePage (val)
    local v1
    local v2 = a1 or {IsOpen = false, Route = Constants.PageRoute.NONE}

    if a2.type == OpenPage.name then
        local JoinDictionaries = Immutable.JoinDictionaries
        v1 = {IsOpen = true}
        local route = a2.route or Constants.PageRoute.NONE
        v1.Route = route

        return (JoinDictionaries(v2, v1))
    end

    if a2.type == ClosePage.name then
        local JoinDictionaries_2 = Immutable.JoinDictionaries
        v1 = {IsOpen = false}
        local route_2 = a2.route or Constants.PageRoute.NONE
        v1.Route = route_2
        v2 = JoinDictionaries_2(v2, v1)
    end

    return v2
end