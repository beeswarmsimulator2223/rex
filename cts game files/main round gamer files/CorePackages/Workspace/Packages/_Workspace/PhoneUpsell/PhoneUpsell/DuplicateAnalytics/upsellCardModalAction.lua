-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PhoneUpsell.PhoneUpsell.DuplicateAnalytics.upsellCardModalAction
-- Decompile time: 0.68 ms

return function(a1, a2, a3, a4, a5, a6, a7) -- Line: 7
    assert(type(a2) == "string", "Expected eventContext to be a string")
    assert(type(a4) == "string", "Expected actionType to be a string")

    a1:setRBXEventStream(
        a2,
        "modalAction",
        {
            aType = a4,
            origin = a5,
            section = a6,
            errorCode = a7,
            field = a3,
        }
    )
end