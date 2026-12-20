-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SelfieQr.SelfieQr.SelfieQRFactory
-- Decompile time: 2.98 ms

local HttpService = game:GetService("HttpService")
local SelfieQr = script:FindFirstAncestor("SelfieQr")
local Parent = SelfieQr.Parent
local CoreScriptsRootProvider = require(Parent.CoreScriptsRoactCommon).CoreScriptsRootProvider
local React = require(Parent.React)
local Roact = require(Parent.Roact)
local RoactNetworking = require(Parent.RoactServiceTags).RoactNetworking
local RoactServices = require(Parent.RoactServices).RoactServices
local SelfieQRConnection = require(SelfieQr.SelfieQRConnection)
local requestInternalWrapper = (require(Parent.Http)).NetworkLayers.requestInternalWrapper
local v1 = {}
local u38 = false

local function u39(a1, a2)
    -- Line: 18
    -- upvalues: React (val), CoreScriptsRootProvider (val), RoactServices (val), RoactNetworking (val)
    -- upvalues: requestInternalWrapper (val), HttpService (val), Roact (val)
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

    return Roact.mount(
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
        "SelfieQRRoot"
    )
end

function v1.createFactory() -- Line: 32; upvalues: u38 (ref), u39 (val), React (val), SelfieQRConnection (val)
    local u0 = {}

    function u0.mountCoreUI(a1)
        -- Line: 34
        -- upvalues: u38 (upval), u0 (val), u39 (upval), React (upval), SelfieQRConnection (upval)
        -- types: a1: userdata
        if u38 then
            return
        end

        u38 = true
        u0._coreUiHandle = u39(
            a1,
            {
                SelfieQR = React.createElement(
                    SelfieQRConnection,
                    {}
                ),
            }
        )
    end

    return u0
end

return v1