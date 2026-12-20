-- Script path: game:GetService("CorePackages").Packages._Index.RoduxCall.RoduxCall.Actions.UpdateCall
-- Decompile time: 0.35 ms

return require((script:FindFirstAncestor("RoduxCall")).Parent.Rodux).makeActionCreator(
    script.Name,
    function(a1) -- Line: 5
        return {payload = {call = a1}}
    end
)