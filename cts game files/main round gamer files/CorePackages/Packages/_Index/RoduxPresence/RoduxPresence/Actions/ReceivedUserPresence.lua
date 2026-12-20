-- Script path: game:GetService("CorePackages").Packages._Index.RoduxPresence.RoduxPresence.Actions.ReceivedUserPresence
-- Decompile time: 0.47 ms

return (require(script.Parent.Parent.Parent.Rodux)).makeActionCreator(
    (require(script.Parent.ActionDomain)) .. script.Name,
    function(a1) -- Line: 6
        return {payload = a1}
    end
)