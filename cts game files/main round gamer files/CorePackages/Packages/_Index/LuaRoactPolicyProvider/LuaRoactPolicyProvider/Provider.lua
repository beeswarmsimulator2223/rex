-- Script path: game:GetService("CorePackages").Packages._Index.LuaRoactPolicyProvider.LuaRoactPolicyProvider.Provider
-- Decompile time: 1.12 ms

local Parent_2 = script.Parent.Parent
local Roact = require(Parent_2.Roact)
local AppPolicyContext = require(script.Parent.AppPolicyContext)

return function() -- Line: 6; upvalues: Roact (val), AppPolicyContext (val)
    local v1 = Roact.Component:extend("PolicyProvider")

    function v1.init(a1, a2) -- Line: 9
        assert(type(a2.policy) == "table", "Provider expects props.policy to be a table")

        a1.policy = {presentationPolicy = a2.policy, staticExternalPolicy = a2.policyData}
    end

    function v1.render(a1) -- Line: 18; upvalues: Roact (upval), AppPolicyContext (upval)
        return Roact.createElement(
            AppPolicyContext.Provider,
            {value = a1.policy},
            a1.props[Roact.Children]
        )
    end

    return v1
end