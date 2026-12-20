-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.TrustedContacts.TrustedContacts.Utils.isCustomNil
-- Decompile time: 0.70 ms

return function(a1) -- Line: 2
    local v1 = true

    if a1 ~= nil then
        v1 = true

        if a1 ~= "" then
            v1 = true

            if a1 ~= -1 then
                v1 = false

                if typeof(a1) == "table" then
                    v1 = next(a1) == nil
                end
            end
        end
    end

    return v1
end