-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SocialUpsell.SocialUpsell.Hooks.useAgeVerificationChangeEvent
-- Decompile time: 0.89 ms

local SocialUpsell = script:FindFirstAncestor("SocialUpsell")
local Parent = SocialUpsell.Parent
local React = require(Parent.React)
local GetAgeVerifiedChangedSignal = require(SocialUpsell.Signals.GetAgeVerifiedChangedSignal)

return function(a1) -- Line: 8; upvalues: React (val), GetAgeVerifiedChangedSignal (val); types: a1: function?
    local v1 = {a1}
    React.useEffect(
        function() -- Line: 9; upvalues: GetAgeVerifiedChangedSignal (upval), a1 (val)
            local v1 = GetAgeVerifiedChangedSignal()

            if a1 then
                v1:connect(a1)
            end

            return function() -- Line: 15
            end
        end,
        v1
    )

    return nil
end