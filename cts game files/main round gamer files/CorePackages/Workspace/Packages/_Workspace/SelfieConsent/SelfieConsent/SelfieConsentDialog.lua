-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SelfieConsent.SelfieConsent.SelfieConsentDialog
-- Decompile time: 3.03 ms

local Parent_2 = script.Parent
local Parent = Parent_2.Parent
local HttpService = game:GetService("HttpService")
local CoreScriptsRootProvider = require(Parent.CoreScriptsRoactCommon).CoreScriptsRootProvider
local React = require(Parent.React)
local RoactCompat = require(Parent.RoactCompat)
local RoactNetworking = require(Parent.RoactServiceTags).RoactNetworking
local RoactServices = require(Parent.RoactServices).RoactServices
local SelfieConsentConnection = require(Parent_2.SelfieConsentConnection)
local requestInternalWrapper = (require(Parent.Http)).NetworkLayers.requestInternalWrapper
local v1 = {}

local function u35(a1, a2)
    -- Line: 18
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
        "SelfieConsentRoot"
    )
end

function v1.createDialog() -- Line: 30; upvalues: u35 (val), React (val), SelfieConsentConnection (val)
    local u0 = {}

    function u0.mountCoreUI(a1)
        -- Line: 33
        -- upvalues: u0 (val), u35 (upval), React (upval), SelfieConsentConnection (upval)
        -- types: a1: userdata
        u0._coreUiHandle = u35(
            a1,
            {
                SelfieConsent = React.createElement(
                    SelfieConsentConnection,
                    {}
                ),
            }
        )
    end

    return u0
end

return v1