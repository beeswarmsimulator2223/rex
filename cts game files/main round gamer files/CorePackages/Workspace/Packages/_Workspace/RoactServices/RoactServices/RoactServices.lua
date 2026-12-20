-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.RoactServices.RoactServices.RoactServices
-- Decompile time: 20.53 ms

local Parent = script.Parent.Parent
local Roact = require(Parent.Roact)
local Immutable = require(Parent.AppCommonLib).Immutable
local Symbol = require(Parent.AppCommonLib).Symbol
local RoactServicesContext = require(script.Parent.RoactServicesContext)

require(script.Parent.RoactServicesTypes)

local v1 = Roact.PureComponent:extend("ServiceProvider")
local v2 = {ServiceProvider = v1}

function v1.init(a1, a2) -- Line: 36; types: a1: table, a2: table
    local v1 = {}

    if a2 and a2.services then
        assert(a2.services, "Expected some services to connect, found none")
        assert(type(a2.services) == "table", "Expected the provided services to be a map")

        for k, v in pairs(a2.services) do
            if type(k) == "table" then
                k.set(v1, v)
            end
        end
    end

    a1:setState({services = v1})
end

function v1.render(a1) -- Line: 54; upvalues: Roact (val), RoactServicesContext (val)
    return Roact.createElement(
        RoactServicesContext.Provider,
        {value = a1.state.services},
        Roact.oneChild(a1.props[Roact.Children])
    )
end

function v2.createService(a1) -- Line: 62; upvalues: Symbol (val); types: a1: string
    assert(type(a1) == "string", "Expected serviceName to be a string")

    local u14 = Symbol.named(a1)

    return {
        get = function(a1) -- Line: 68; upvalues: u14 (val)
            if a1 then
                return a1[u14]
            end

            return nil
        end,
        set = function(a1, a2) -- Line: 72; upvalues: u14 (val); types: a2: userdata
            a1[u14] = a2
        end,
    }
end

function v2.connect(a1) -- Line: 81; upvalues: Roact (val), Immutable (val), RoactServicesContext (val)
    assert(a1 ~= nil, "Expected some services to connect, found none.")
    return function(a1_2)
        -- Line: 83
        -- upvalues: Roact (upval), a1 (val), Immutable (upval), RoactServicesContext (upval)
        local v1
        assert(a1_2 ~= nil, "Expected a component to connect, found none.")

        local u7 = {}
        local v2 = ("Services(%s)"):format((tostring(a1_2)))
        local u21 = Roact.PureComponent:extend(v2)

        function u21.init(a1_2, a2) -- Line: 91; upvalues: a1 (upval), u7 (val)
            local v1

            for k, v in pairs(a1) do
                v1 = string.format("serviceMap must be indexed by strings, not %s", (type(k)))
                assert(type(k) == "string", v1)
                assert(type(v) == "table", "serviceMap must have a service created by createService()")
                assert(type(v.get) == "function", "serviceMap must have a service created by createService()")
                assert(v2.innerProps[k] == nil, "Naming conflict with prop : " .. k)

                u7[k] = (v.get(v2.services))
            end
        end

        function u21.render(a1) -- Line: 105; upvalues: Immutable (upval), u7 (val), Roact (upval), a1_2 (val)
            return Roact.createElement(a1_2, (Immutable.JoinDictionaries(a1.props.innerProps, u7)))
        end

        local v3 = Roact.PureComponent:extend("ConnectionWrapper")

        function v3.render(a1) -- Line: 112; upvalues: Roact (upval), RoactServicesContext (upval), u21 (val)
            return Roact.createElement(
                RoactServicesContext.Consumer,
                {
                    render = function(a1_2) -- Line: 114; upvalues: Roact (upval), u21 (upval), a1 (val)
                        return Roact.createElement(
                            u21,
                            {innerProps = a1.props, services = a1_2}
                        )
                    end,
                }
            )
        end

        return v3
    end
end

return v2