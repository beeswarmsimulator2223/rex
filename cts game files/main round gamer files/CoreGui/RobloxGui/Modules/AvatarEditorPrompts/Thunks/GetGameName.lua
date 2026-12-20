-- Script path: game:GetService("CoreGui").RobloxGui.Modules.AvatarEditorPrompts.Thunks.GetGameName
-- Decompile time: 1.91 ms

local CoreGui = game:GetService("CoreGui")
local CorePackages = game:GetService("CorePackages")
local HttpRbxApiService = game:GetService("HttpRbxApiService")
local RobloxGui = CoreGui:WaitForChild("RobloxGui")
local Promise = require(CorePackages.Packages.Promise)
local u30 = require(RobloxGui.Modules.Common.httpRequest)(HttpRbxApiService)
local Parent = script.Parent.Parent
local GameNameFetched = require(Parent.Actions.GameNameFetched)
local GetGameNameAndDescription = (require(CorePackages.Workspace.Packages.GameDetailRodux)).GetGameNameAndDescription

return function(a1)
    -- Line: 20
    -- upvalues: Promise (val), GetGameNameAndDescription (val), u30 (val), GameNameFetched (val)
    if game.GameId == 0 then
        return Promise.resolve()
    end

    return (GetGameNameAndDescription(u30, game.GameId)):andThen(
        function(a1_2) -- Line: 25; upvalues: a1 (val), GameNameFetched (upval)
            a1:dispatch((GameNameFetched(a1_2.Name)))
            return a1_2.Name
        end,
        function() -- Line: 29; upvalues: Promise (upval)
            warn("Unable to get game name for Avatar Editor Prompts")
            return Promise.reject()
        end
    )
end