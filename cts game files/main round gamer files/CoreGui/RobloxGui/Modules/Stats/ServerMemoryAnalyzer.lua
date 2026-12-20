-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Stats.ServerMemoryAnalyzer
-- Decompile time: 2.75 ms

local CoreGui = game:GetService("CoreGui")
local BaseMemoryAnalyzer = require(CoreGui.RobloxGui.Modules.Stats.BaseMemoryAnalyzer)
local TreeViewItem = require(CoreGui.RobloxGui.Modules.Stats.TreeViewItem)

require(CoreGui.RobloxGui.Modules.Common.CommonUtil)

local function __ReadAndSumValues(a1, a2) -- Line: 25
    local v1
    local v2 = 0

    for k, v in pairs(a2) do
        v1 = v / 1048576
        v2 = v2 + v1

        a1:getOrMakeChildById(k):setLabelAndValue(k, v1)
    end

    return v2
end

local u24 = {}

setmetatable(u24, BaseMemoryAnalyzer)

u24.__index = u24

function u24.new(a1) -- Line: 52; upvalues: BaseMemoryAnalyzer (val), u24 (val)
    local v1 = BaseMemoryAnalyzer.new(a1)
    setmetatable(v1, u24)

    v1._cachedRootTreeViewItem = nil
    v1._coreTreeViewItem = nil
    v1._placeTreeViewItem = nil
    v1._untrackedTreeViewItem = nil
    v1._isVisible = false

    return v1
end

function u24.filterServerMemoryTreeStats(a1, a2) -- Line: 78
    if a2.ServerMemoryTree == nil then
        return {}
    end

    return a2.ServerMemoryTree
end

function u24.updateWithTreeStats(a1, a2) -- Line: 86; upvalues: TreeViewItem (val), __ReadAndSumValues (val)
    local v1 = 0

    if a1._cachedRootTreeViewItem == nil then
        a1._cachedRootTreeViewItem = TreeViewItem.new("root", nil)
        a1._coreTreeViewItem = a1._cachedRootTreeViewItem:getOrMakeChildById("CoreMemory")
        a1._placeTreeViewItem = a1._cachedRootTreeViewItem:getOrMakeChildById("PlaceMemory")
        a1._untrackedTreeViewItem = a1._cachedRootTreeViewItem:getOrMakeChildById("UntrackedMemory")
    end

    for k, v in pairs(a2) do
        if k == "totalServerMemory" then
            v1 = v / 1048576
        elseif k == "developerTags" then
            a1._placeTreeViewItem:setLabelAndValue("PlaceMemory", (__ReadAndSumValues(a1._placeTreeViewItem, v)))
        elseif k == "internalCategories" then
            a1._coreTreeViewItem:setLabelAndValue("CoreMemory", (__ReadAndSumValues(a1._coreTreeViewItem, v)))
        end
    end

    a1._cachedRootTreeViewItem:setLabelAndValue("Memory", v1)
    a1._untrackedTreeViewItem:setLabelAndValue("UntrackedMemory", v1 - ((a1._coreTreeViewItem:getValue()) + a1._placeTreeViewItem:getValue()))
    a1:renderUpdates()
end

function u24.getMemoryUsageTree(a1) -- Line: 123
    return a1._cachedRootTreeViewItem
end

function u24.setVisible(a1, a2) -- Line: 127
    a1._isVisible = a2

    if a1._isVisible then
        a1:renderUpdates()
    end
end

return u24