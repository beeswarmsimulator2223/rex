-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.HttpClient.HttpClient.parseLegacyError
-- Decompile time: 0.83 ms

require(script.Parent.types)
return function(a1) -- Line: 6
    if typeof(a1) == "table" and typeof(a1.errors) == "table" then
        local v1 = {}

        for i, j in a1.errors do
            if typeof(j) == "table"
                and typeof(j.code) == "number"
                and typeof(j.message) == "string" then
                table.insert(
                    v1,
                    {
                        code = j.code,
                        message = j.message,
                        userFacingMessage = j.userFacingMessage,
                        field = j.field,
                    }
                )
            end
        end

        if #v1 == 0 then
            return nil
        end

        return {errors = v1}
    end

    return nil
end