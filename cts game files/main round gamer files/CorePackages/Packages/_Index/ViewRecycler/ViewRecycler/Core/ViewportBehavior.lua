-- Script path: game:GetService("CorePackages").Packages._Index.ViewRecycler.ViewRecycler.Core.ViewportBehavior
-- Decompile time: 1.40 ms

local FFlagViewRecyclerReact084 = require(script:FindFirstAncestor("ViewRecycler").Flags).FFlagViewRecyclerReact084
local FFlagViewRecyclerReact08 = require(script:FindFirstAncestor("ViewRecycler").Flags).FFlagViewRecyclerReact08
local AutoScroll = require(script.AutoScroll)
local ChatPreset = require(script.ChatPreset)
local PaginationEdges = require(script.PaginationEdges)
local ReachedThreshold = require(script.ReachedThreshold)
local InitialScrollPosition = require(script.InitialScrollPosition)
local ScrollPolicy = require(script.ScrollPolicy)

return {
    ChatPreset = ChatPreset,
    PaginationEdges = PaginationEdges,
    ReachedThreshold = ReachedThreshold,
    AutoScroll = if not FFlagViewRecyclerReact084 then if not FFlagViewRecyclerReact08 then AutoScroll else nil else nil,
    createInitialScrollPosition = if not FFlagViewRecyclerReact084 then
        if not FFlagViewRecyclerReact08 then InitialScrollPosition else nil
    else
        nil,
    createScrollPolicy = if not FFlagViewRecyclerReact084 then
        if not FFlagViewRecyclerReact08 then ScrollPolicy else nil
    else
        nil,
}