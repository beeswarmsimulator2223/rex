-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Analytics.Analytics.Events.buttonClick
-- Decompile time: 0.83 ms

return function(a1, a2, a3, a4) -- Line: 5; types: a2: string, a3: string, a4: string?
    assert(type(a2) == "string", "Expected eventContext to be a string")
    assert(type(a3) == "string", "Expected buttonName to be a string")

    local v1 = {btn = a3}

    if a4 ~= nil then
        assert(type(a4) == "string", "Expected extraData to be a string")

        v1.cstm = a4
    end

    a1:setRBXEventStream(a2, "buttonClick", v1)
end