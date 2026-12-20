-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PhoneUpsell.PhoneUpsell.DuplicateAnalytics.upsellCardFormInteraction
-- Decompile time: 1.05 ms

return function(a1, a2, a3, a4, a5, a6, a7) -- Line: 8
    assert(type(a2) == "string", "Expected eventContext to be a string")
    assert(type(a3) == "string", "Expected field to be a string")
    assert(type(a4) == "string", "Expected actionType to be a string")

    if a5 ~= nil then
        assert(type(a5) == "string", "Expected origin to be a string")
    end

    if a6 ~= nil then
        assert(type(a6) == "string", "Expected btn to be a string")
    end

    a1:setRBXEventStream(
        a2,
        "formInteraction",
        {
            field = a3,
            aType = a4,
            origin = a5,
            btn = a6,
            section = a7,
        }
    )
end