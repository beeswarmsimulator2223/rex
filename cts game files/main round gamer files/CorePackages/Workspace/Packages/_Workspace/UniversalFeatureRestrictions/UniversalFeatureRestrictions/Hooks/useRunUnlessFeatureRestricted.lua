-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.UniversalFeatureRestrictions.UniversalFeatureRestrictions.Hooks.useRunUnlessFeatureRestricted
-- Decompile time: 4.88 ms

local UniversalFeatureRestrictions = script:FindFirstAncestor("UniversalFeatureRestrictions")
local Parent = UniversalFeatureRestrictions.Parent
local React = require(Parent.React)

require(UniversalFeatureRestrictions.Common.AbuseVector)

local runUnlessFeatureRestricted = require(UniversalFeatureRestrictions.Utils.runUnlessFeatureRestricted)
require(UniversalFeatureRestrictions.Utils.showFeatureRestrictionDirect)

return function(a1) -- Line: 27; upvalues: React (val), runUnlessFeatureRestricted (val)
    local Settled_2, Settled = React.useState("Settled")
    local u9 = React.useRef(false)
    local u13 = React.useRef(true)

    React.useEffect(
        function() -- Line: 34; upvalues: u13 (val)
            u13.current = true
            return function() -- Line: 36; upvalues: u13 (upval)
                u13.current = false
            end
        end,
        {}
    )

    local v1 = {a1}
    local v2 = React.useCallback(
        function(a1_2)
            -- Line: 41
            -- upvalues: u9 (val), runUnlessFeatureRestricted (upval), a1 (val), u13 (val), Settled (val)
            -- types: a1_2: table
            if u9.current then
                return
            end

            u9.current = true
            local onRestricted = a1_2.onRestricted

            runUnlessFeatureRestricted(
                a1,
                {
                    onProceed = function(a1) -- Line: 49; upvalues: u13 (upval), a1_2 (val)
                        if u13.current then
                            a1_2.onProceed(a1)
                        end
                    end,
                    onRestricted = function(a1) -- Line: 54; upvalues: u13 (upval), onRestricted (val)
                        if u13.current and onRestricted then
                            onRestricted(a1)
                        end
                    end,
                    dialogOptions = a1_2.dialogOptions,
                    timeoutSeconds = a1_2.timeoutSeconds,
                    onPhaseChanged = function(a1) -- Line: 61; upvalues: u9 (upval), u13 (upval), Settled (upval)
                        if a1 == "Settled" then
                            u9.current = false
                        end

                        if u13.current then
                            Settled(a1)
                        end
                    end,
                }
            )
        end,
        v1
    )
    v1 = true

    if Settled_2 ~= "Checking" then
        v1 = Settled_2 == "Acknowledging"
    end

    return v2, v1
end