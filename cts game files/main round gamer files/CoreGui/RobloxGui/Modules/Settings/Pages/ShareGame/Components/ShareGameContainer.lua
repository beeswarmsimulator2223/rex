-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Settings.Pages.ShareGame.Components.ShareGameContainer
-- Decompile time: 2.35 ms

local CoreGui = game:GetService("CoreGui")
local CorePackages = game:GetService("CorePackages")
local HttpRbxApiService = game:GetService("HttpRbxApiService")
local Players = game:GetService("Players")
local Modules = CoreGui.RobloxGui.Modules
local ShareGame = Modules.Settings.Pages.ShareGame
local Roact = require(CorePackages.Packages.Roact)
local RoactRodux = require(CorePackages.Packages.RoactRodux)
local httpRequest = require(Modules.Common.httpRequest)
local ShareGamePageFrame = require(ShareGame.Components.ShareGamePageFrame)
local Constants = require(ShareGame.Constants)
local FetchUserFriends = require(ShareGame.Thunks.FetchUserFriends)
local ClosePage = require(ShareGame.Actions.ClosePage)
local v1 = Roact.PureComponent:extend("ShareGameContainer")
v1.defaultProps = {skeletonComponent = ShareGamePageFrame}

function v1.init(a1) -- Line: 30
    a1.props.reFetch(a1.props.requestImpl)
end

function v1.render(a1) -- Line: 34; upvalues: Roact (val)
    return Roact.createElement(a1.props.skeletonComponent, a1.props)
end

return (RoactRodux.UNSTABLE_connect2(
    function(a1, a2) -- Line: 38
        return {
            deviceLayout = a1.DeviceInfo.DeviceLayout,
            searchAreaActive = a1.ConversationsSearch.SearchAreaActive,
            searchText = a1.ConversationsSearch.SearchText,
        }
    end,
    function(a1)
        -- Line: 44
        -- upvalues: ClosePage (val), Constants (val), Players (val), httpRequest (val), HttpRbxApiService (val)
        -- upvalues: FetchUserFriends (val)
        return {
            closePage = function() -- Line: 46; upvalues: a1 (val), ClosePage (upval), Constants (upval)
                a1(ClosePage(Constants.PageRoute.SHARE_GAME))
            end,
            reFetch = function(a1_2)
                -- Line: 50
                -- upvalues: Players (upval), httpRequest (upval), HttpRbxApiService (upval), a1 (val)
                -- upvalues: FetchUserFriends (upval)
                local v1 = tostring(Players.LocalPlayer.UserId)
                local v2 = a1_2 or httpRequest(HttpRbxApiService)

                a1(FetchUserFriends(v2, v1))
            end,
        }
    end
)(v1))