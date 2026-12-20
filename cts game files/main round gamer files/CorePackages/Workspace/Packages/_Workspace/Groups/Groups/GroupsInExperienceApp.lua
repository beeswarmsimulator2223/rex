-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Groups.Groups.GroupsInExperienceApp
-- Decompile time: 3.69 ms

local Parent_2 = script.Parent
local Parent = Parent_2.Parent
local HttpService = game:GetService("HttpService")
local React = require(Parent.React)
local RoactCompat = require(Parent.RoactCompat)
local RoactNetworking = require(Parent.RoactServiceTags).RoactNetworking
local RoactServices = require(Parent.RoactServices).RoactServices
local requestInternalWrapper = require(Parent.Http).NetworkLayers.requestInternalWrapper
local CoreScriptsRootProvider = require(Parent.CoreScriptsRoactCommon).CoreScriptsRootProvider
local GroupInExperiencePrompts = require(Parent_2.Components.CoreUI.GroupInExperiencePrompts)
local v1 = {}

local function u37(a1, a2)
    -- Line: 27
    -- upvalues: RoactCompat (val), React (val), CoreScriptsRootProvider (val), RoactServices (val)
    -- upvalues: RoactNetworking (val), requestInternalWrapper (val), HttpService (val)
    -- types: a2: table
    local mount = RoactCompat.mount
    local createElement = React.createElement
    local v1 = {}
    local createElement_2 = React.createElement
    local ServiceProvider = RoactServices.ServiceProvider
    local v2 = {}
    local v3 = {}
    v3[RoactNetworking] = (requestInternalWrapper(HttpService))
    v2.services = v3
    v1.RoactServicesProvider = createElement_2(ServiceProvider, v2, a2)

    return mount(
        createElement(
            CoreScriptsRootProvider,
            {},
            v1
        ),
        a1,
        "GroupsInExperienceRoot"
    )
end

function v1.createApp()
    -- Line: 41
    -- upvalues: u37 (val), React (val), GroupInExperiencePrompts (val), RoactCompat (val)
    local u0 = {}

    function u0.mountCoreUI(a1)
        -- Line: 46
        -- upvalues: u0 (val), u37 (upval), React (upval), GroupInExperiencePrompts (upval)
        -- types: a1: userdata
        u0._coreUiHandle = u37(
            a1,
            {GroupInExperiencePrompts = React.createElement(GroupInExperiencePrompts)}
        )
    end

    function u0.unMountCoreUI() -- Line: 52; upvalues: u0 (val), RoactCompat (upval)
        if u0._coreUiHandle then
            RoactCompat.unmount(u0._coreUiHandle)

            u0._coreUiHandle = nil
        end
    end

    return u0
end

return v1