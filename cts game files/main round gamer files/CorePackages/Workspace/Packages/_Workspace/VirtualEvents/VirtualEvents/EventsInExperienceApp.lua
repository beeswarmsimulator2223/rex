-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VirtualEvents.VirtualEvents.EventsInExperienceApp
-- Decompile time: 29.97 ms

local Parent_2 = script.Parent
local Parent = Parent_2.Parent
local HttpService = game:GetService("HttpService")
local React = require(Parent.React)
local RoactCompat = require(Parent.RoactCompat)
local RoactNetworking = require(Parent.RoactServiceTags).RoactNetworking
local RoactServices = require(Parent.RoactServices).RoactServices
local requestInternalWrapper = require(Parent.Http).NetworkLayers.requestInternalWrapper
local CoreScriptsRootProvider = require(Parent.CoreScriptsRoactCommon).CoreScriptsRootProvider
local EventInExperiencePrompts = require(Parent_2.Components.CoreUI.EventInExperiencePrompts)
local v1 = {}

local function u37(a1, a2)
    -- Line: 27
    -- upvalues: React (val), CoreScriptsRootProvider (val), RoactServices (val), RoactNetworking (val)
    -- upvalues: requestInternalWrapper (val), HttpService (val), RoactCompat (val)
    -- types: a2: table
    local createElement = React.createElement
    local v1 = {}
    local createElement_2 = React.createElement
    local ServiceProvider = RoactServices.ServiceProvider
    local v2 = {}
    local v3 = {}
    v3[RoactNetworking] = (requestInternalWrapper(HttpService))
    v2.services = v3
    v1.RoactServicesProvider = createElement_2(ServiceProvider, v2, a2)

    return RoactCompat.mount(
        React.createElement(
            "Folder",
            nil,
            (createElement(
                CoreScriptsRootProvider,
                {},
                v1
            ))
        ),
        a1,
        "EventsInExperienceRoot"
    )
end

function v1.createApp()
    -- Line: 39
    -- upvalues: u37 (val), React (val), EventInExperiencePrompts (val), RoactCompat (val)
    local u0 = {}

    function u0.mountCoreUI(a1)
        -- Line: 44
        -- upvalues: u0 (val), u37 (upval), React (upval), EventInExperiencePrompts (upval)
        -- types: a1: userdata
        u0._coreUiHandle = u37(
            a1,
            {EventInExperiencePrompts = React.createElement(EventInExperiencePrompts)}
        )
    end

    function u0.unMountCoreUI() -- Line: 50; upvalues: u0 (val), RoactCompat (upval)
        if u0._coreUiHandle then
            RoactCompat.unmount(u0._coreUiHandle)

            u0._coreUiHandle = nil
        end
    end

    return u0
end

return v1