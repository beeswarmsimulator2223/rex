-- Script path: game:GetService("CoreGui").RobloxGui.Modules.DevConsole.Reducers.MainView
-- Decompile time: 1.03 ms

local Immutable = require(script.Parent.Parent.Immutable)
local SetActiveTab = require(script.Parent.Parent.Actions.SetActiveTab)
local SetTabList = require(script.Parent.Parent.Actions.SetTabList)
local FFlagDevConsoleTabReselectKeepsClientView = require(script.Parent.Flags.FFlagDevConsoleTabReselectKeepsClientView)

return function(a1, a2)
    -- Line: 16
    -- upvalues: SetActiveTab (val), FFlagDevConsoleTabReselectKeepsClientView (val), Immutable (val), SetTabList (val)
    -- types: a1: table?, a2: table
    local v1 = a1 or {isDeveloperView = false, isClientView = true, tabList = {}}

    if a2.type ~= SetActiveTab.name then
        if a2.type == SetTabList.name and a2.tabList[a2.initIndex] then
            return Immutable.JoinDictionaries(
                v1,
                {
                    isClientView = true,
                    currTabIndex = a2.initIndex,
                    tabList = a2.tabList,
                    isDeveloperView = a2.isDeveloperView,
                }
            )
        end

        return v1
    end

    if not v1.tabList[a2.newTabIndex] then
        return v1
    end

    local v2 = {currTabIndex = a2.newTabIndex, isClientView = a2.isClientView}

    if v1.currTabIndex ~= a2.newTabIndex then
        v2.isClientView = true
    end

    if FFlagDevConsoleTabReselectKeepsClientView and v2.isClientView == nil then
        v2.isClientView = true
    end

    local v3 = Immutable.JoinDictionaries(v1, v2)

    if v2.isClientView == nil then
        v3 = Immutable.RemoveFromDictionary(v3, "isClientView")
    end

    return v3
end