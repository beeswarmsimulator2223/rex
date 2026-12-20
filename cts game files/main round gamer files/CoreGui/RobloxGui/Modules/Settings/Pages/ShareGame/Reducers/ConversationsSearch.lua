-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Settings.Pages.ShareGame.Reducers.ConversationsSearch
-- Decompile time: 1.31 ms

local CoreGui = game:GetService("CoreGui")
local CorePackages = game:GetService("CorePackages")
local ShareGame = CoreGui.RobloxGui.Modules.Settings.Pages.ShareGame
local Immutable = require(CorePackages.Workspace.Packages.AppCommonLib).Immutable
local ClosePage = require(ShareGame.Actions.ClosePage)
local SetSearchAreaActive = require(ShareGame.Actions.SetSearchAreaActive)
local SetSearchText = require(ShareGame.Actions.SetSearchText)
local u33 = {SearchAreaActive = false, SearchText = ""}

return function(a1, a2)
    -- Line: 19
    -- upvalues: u33 (val), SetSearchAreaActive (val), Immutable (val), SetSearchText (val), ClosePage (val)
    local v1 = a1 or u33

    if a2.type == SetSearchAreaActive.name then
        return (Immutable.Set(v1, "SearchAreaActive", a2.isActive))
    end

    if a2.type == SetSearchText.name then
        return (Immutable.Set(v1, "SearchText", a2.searchText))
    end

    if a2.type == ClosePage.name then
        v1 = u33
    end

    return v1
end