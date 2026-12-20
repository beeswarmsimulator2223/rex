-- Script path: game:GetService("CorePackages").Packages._Index.SocialLibraries.SocialLibraries.dependencies
-- Decompile time: 2.38 ms

local Parent = script.Parent.Parent
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local UIBlox = require(Parent.UIBlox)
local RoduxPresence = require(Parent.RoduxPresence)
local RoduxFriends = require(Parent.RoduxFriends)

return {
    Roact = require(Parent.Roact),
    React = require(Parent.React),
    UIBlox = UIBlox,
    Foundation = require(Parent.Foundation),
    RoactFitComponents = require(Parent.RoactFitComponents),
    GenericPagination = require(Parent.GenericPagination),
    Cryo = require(Parent.Cryo),
    RoactNavigation = require(Parent.RoactNavigation),
    Rodux = require(Parent.Rodux),
    Lumberyak = require(Parent.Lumberyak),
    tutils = require(Parent.tutils),
    t = require(Parent.t),
    Promise = require(Parent.Promise),
    Symbol = require(Parent.Symbol),
    LuauPolyfill = require(Parent.LuauPolyfill),
    Otter = require(Parent.Otter),
    llama = require(Parent.llama),
    RoduxPresence = RoduxPresence.config({keyPath = "SocialLibraries.Presence"}),
    RoduxFriends = RoduxFriends.config({keyPath = "SocialLibraries.Friends"}),
    enumerate = require(Parent.enumerate),
    Players = Players,
    UserInputService = UserInputService,
    Text = require(script.Parent.temp.Text),
    UserModel = require(script.Parent.temp.User),
}