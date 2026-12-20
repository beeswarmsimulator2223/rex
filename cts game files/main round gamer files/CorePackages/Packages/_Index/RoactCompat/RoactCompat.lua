-- Script path: game:GetService("CorePackages").Packages._Index.RoactCompat.RoactCompat
-- Decompile time: 0.75 ms

local Parent = script.Parent
local React = require(Parent.React)
local ReactRoblox = require(Parent.ReactRoblox)
local Shared = require(Parent.Shared)
local RoactTree = require(script.RoactTree)

return {
    Ref = "ref",
    Children = "children",
    Component = React.Component,
    PureComponent = React.PureComponent,
    createElement = React.createElement,
    createRef = React.createRef,
    forwardRef = React.forwardRef,
    createContext = React.createContext,
    None = React.None,
    mount = RoactTree.mount,
    update = RoactTree.update,
    unmount = RoactTree.unmount,
    createFragment = require(script.createFragment),
    oneChild = require(script.oneChild),
    setGlobalConfig = require(script.setGlobalConfig),
    Portal = require(script.Portal),
    Event = Shared.Event,
    Change = Shared.Change,
    createBinding = React.createBinding,
    joinBindings = React.joinBindings,
    act = ReactRoblox.act,
}