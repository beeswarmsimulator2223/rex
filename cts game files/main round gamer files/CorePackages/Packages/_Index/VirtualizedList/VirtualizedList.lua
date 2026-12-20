-- Script path: game:GetService("CorePackages").Packages._Index.VirtualizedList.VirtualizedList
-- Decompile time: 1.74 ms

local Components = script.Components
local Lists = script.Lists
local ScrollView = require(Components.ScrollView.ScrollView)
local VirtualizedList = require(Lists.VirtualizedList)
local default = (require(Lists.SectionList)).default
local FlatList = require(Lists.FlatList)
local BidirectionalFlatList_3 = (require(Lists.BidirectionalFlatList)).BidirectionalFlatList
local View = require(Components.View.View)

require(Lists.ViewabilityHelper)

local Hooks = require(Lists.Hooks)

return {
    ScrollView = ScrollView,
    VirtualizedList = VirtualizedList,
    SectionList = default,
    FlatList = FlatList,
    BidirectionalFlatList = BidirectionalFlatList_3,
    View = View,
    AnimatedFlatList = require(Lists.AnimatedFlatList),
    Hooks = Hooks,
}