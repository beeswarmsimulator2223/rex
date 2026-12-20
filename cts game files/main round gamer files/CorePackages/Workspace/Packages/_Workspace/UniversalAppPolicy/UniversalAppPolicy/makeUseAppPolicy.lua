-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.UniversalAppPolicy.UniversalAppPolicy.makeUseAppPolicy
-- Decompile time: 18.64 ms

local Parent = script.Parent.Parent
local PolicyProvider = require(Parent.PolicyProvider)
local Logger = PolicyProvider.Logger
local React = require(Parent.React)
local Cryo = require(Parent.Cryo)

require(script.Parent.PolicyTypes)

local u23 = game:DefineFastFlag("UniversalAppPolicySkipUnchangedPolicy2", false)

local function sameValues(a1, a2) -- Line: 25; types: a1: table, a2: table
    if a1.n ~= a2.n then
        return false
    end

    local n = a1.n

    for i = 1, n do
        if a1[i] ~= a2[i] then
            return false
        end
    end

    return true
end

local function mergePolicies(a1, a2) -- Line: 37; upvalues: Cryo (val); types: a2: table
    local v1 = {}

    for i, v in ipairs(a2) do
        v1 = Cryo.Dictionary.join(v1, v(a1))
    end

    return v1
end

return function(a1)
    -- Line: 47
    -- upvalues: React (val), PolicyProvider (val), mergePolicies (val), Logger (val), u23 (val)
    assert(a1, "expected getPolicyImpl")
    return function(a1_2)
        -- Line: 50
        -- upvalues: React (upval), PolicyProvider (upval), mergePolicies (upval), a1 (val), Logger (upval), u23 (upval)
        -- types: a1_2: function
        local u5 = React.useContext(PolicyProvider.AppPolicyContext)
        assert(u5, "Not a descendent of PolicyProvider")

        local v1, u15 = React.useState(function()
            -- Line: 54
            -- upvalues: u5 (val), mergePolicies (upval), a1 (upval), Logger (upval)
            if u5.staticExternalPolicy then
                return (mergePolicies(u5.staticExternalPolicy, u5.presentationPolicy))
            end

            local v1 = a1.read()

            if v1 then
                return (mergePolicies(v1, u5.presentationPolicy))
            end

            Logger:trace("No app policy data available")

            return (mergePolicies(
                {},
                u5.presentationPolicy
            ))
        end)
        local u24 = nil
        local u33 = nil
        local u38 = nil

        if u23 then
            u24 = React.useRef(a1_2)
            assert(u24, "latestMapPolicies")

            u24.current = a1_2
            u33 = React.useRef(v1)
            u38 = React.useRef(nil)
        end

        local v2 = {u5}
        React.useEffect(
            function()
                -- Line: 88
                -- upvalues: u5 (val), a1 (upval), Logger (upval), u23 (upval), u24 (ref), u33 (ref), u38 (ref)
                -- upvalues: mergePolicies (upval), u15 (val)
                local u7 = nil

                if not u5.staticExternalPolicy then
                    u7 = a1.onPolicyChanged(function(a1)
                        -- Line: 91
                        -- upvalues: Logger (upval), u23 (upval), u24 (upval), u33 (upval), u38 (upval)
                        -- upvalues: mergePolicies (upval), u5 (upval), u15 (upval)
                        Logger:trace("Received policy update")

                        if u23 and u24 and u33 and u38 then
                            local v1 = mergePolicies(a1, u5.presentationPolicy)
                            u33.current = v1
                            local current = u38.current

                            if current ~= nil then
                                local v2
                                local v3 = table.pack(u24.current(v1))

                                if current.n == v3.n then
                                    local n = current.n

                                    for i = 1, n do
                                        if current[i] ~= v3[i] then
                                            if false then
                                                return
                                            end

                                            u15(v1)

                                            return
                                        end
                                    end

                                    v2 = true
                                else
                                    v2 = false
                                end

                                if v2 then
                                    return
                                end
                            end

                            u15(v1)

                            return
                        end

                        u15((mergePolicies(a1, u5.presentationPolicy)))
                    end)
                end

                return function() -- Line: 114; upvalues: u7 (ref)
                    if u7 then
                        u7:Disconnect()
                    end
                end
            end,
            v2
        )

        if u23 and u33 and u38 then
            local v3 = table.pack(a1_2(u33.current))
            u38.current = v3

            return (table.unpack(v3, 1, v3.n))
        end

        return (a1_2(v1))
    end
end