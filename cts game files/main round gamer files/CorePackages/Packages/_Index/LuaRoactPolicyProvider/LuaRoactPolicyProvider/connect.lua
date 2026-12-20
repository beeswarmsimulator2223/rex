-- Script path: game:GetService("CorePackages").Packages._Index.LuaRoactPolicyProvider.LuaRoactPolicyProvider.connect
-- Decompile time: 4.35 ms

local Parent = script.Parent.Parent
local Roact = require(Parent.Roact)
local Cryo = require(Parent.Cryo)
local Logger = require(script.Parent.Logger)
local AppPolicyContext = require(script.Parent.AppPolicyContext)

local function mergePolicies(a1, a2) -- Line: 9; upvalues: Cryo (val)
    local v1 = {}

    for i, v in ipairs(a2) do
        v1 = Cryo.Dictionary.join(v1, v(a1))
    end

    return v1
end

return function(a1)
    -- Line: 19
    -- upvalues: Logger (val), Roact (val), mergePolicies (val), Cryo (val), AppPolicyContext (val)
    assert(a1, "expected getPolicyImpl")
    return function(a1_2)
        -- Line: 22
        -- upvalues: Logger (upval), Roact (upval), mergePolicies (upval), a1 (val), Cryo (upval)
        -- upvalues: AppPolicyContext (upval)
        assert(type(a1_2) == "function", "connect expects mapper to be a function")
        return function(a1_3)
            -- Line: 25
            -- upvalues: Logger (upval), Roact (upval), mergePolicies (upval), a1 (upval), a1_2 (val), Cryo (upval)
            -- upvalues: AppPolicyContext (upval)
            local v1 = ("AppPolicy(%s)"):format((tostring(a1_3)))
            local u12 = Logger:new(v1)

            u12:setContext({prefix = string.format("%s: ", v1)})

            local u24 = string.format("%s: Not a descendent of PolicyProvider", v1)
            local u30 = Roact.PureComponent:extend(v1)

            u12:trace("Connected to component: {}", (tostring(a1_3)))

            function u30.init(a1_2, a2) -- Line: 37; upvalues: u24 (val), mergePolicies (upval), a1 (upval), u12 (val)
                a1_2.policyContext = a2.policy
                assert(a1_2.policyContext, u24)

                function a1_2.setWithEmptyPolicy() -- Line: 41; upvalues: a1_2 (val), mergePolicies (upval)
                    a1_2.state = {
                        policy = mergePolicies(
                            {},
                            a1_2.policyContext.presentationPolicy
                        ),
                    }
                end

                if a1_2.policyContext.staticExternalPolicy then
                    a1_2.state = {
                        policy = mergePolicies(a1_2.policyContext.staticExternalPolicy, a1_2.policyContext.presentationPolicy),
                    }
                    return
                end

                local v1 = a1.read()

                if not v1 then
                    a1_2.setWithEmptyPolicy()
                    u12:trace("No app policy data available")
                else
                    a1_2.state = {
                        policy = mergePolicies(v1, a1_2.policyContext.presentationPolicy),
                    }
                end

                function a1_2.onPolicyChanged(a1) -- Line: 67; upvalues: a1_2 (val), mergePolicies (upval)
                    a1_2:setState({
                        policy = mergePolicies(a1, a1_2.policyContext.presentationPolicy),
                    })
                end
            end

            function u30.didMount(a1_2) -- Line: 75; upvalues: a1 (upval), u12 (val)
                if a1_2.policyContext.staticExternalPolicy then
                    return
                end

                a1_2.connection = a1.onPolicyChanged(function(a1) -- Line: 79; upvalues: u12 (upval), a1_2 (val)
                    u12:trace("Received policy update from MemStorageService")
                    a1_2.onPolicyChanged(a1)
                end)
            end

            function u30.render(a1) -- Line: 85; upvalues: a1_2 (upval), Cryo (upval), Roact (upval), a1_3 (val)
                return Roact.createElement(a1_3, (Cryo.Dictionary.join(a1.props.innerProps, (a1_2(a1.state.policy, a1.props.innerProps)))))
            end

            function u30.willUnmount(a1) -- Line: 91
                if a1.connection then
                    a1.connection:Disconnect()
                end

                a1.onPolicyChange = nil
            end

            return function(a1) -- Line: 99; upvalues: Roact (upval), AppPolicyContext (upval), u30 (val)
                return Roact.createElement(
                    AppPolicyContext.Consumer,
                    {
                        render = function(a1_2) -- Line: 101; upvalues: Roact (upval), u30 (upval), a1 (val)
                            return Roact.createElement(
                                u30,
                                {innerProps = a1, policy = a1_2}
                            )
                        end,
                    }
                )
            end
        end
    end
end