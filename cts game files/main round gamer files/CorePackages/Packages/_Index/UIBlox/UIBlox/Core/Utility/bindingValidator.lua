-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.Core.Utility.bindingValidator
-- Decompile time: 0.80 ms

return function(a1) -- Line: 4
    return function(a1_2) -- Line: 5; upvalues: a1 (val)
        local v1 = string.match(tostring(a1_2), "RoactBinding")

        if typeof(a1_2) == "table" and v1 then
            local success, err = pcall(function() -- Line: 13; upvalues: a1_2 (val)
                return a1_2:getValue()
            end)

            if not success then
                warn("getValue() not defined")
                return false
            end

            local v2, v3 = a1(err)

            if v2 then
                return true
            end

            warn(string.format("RoactBinding value: %s", v3))

            return false
        end

        warn(string.format("RoactBinding expected, got %s", (typeof(a1_2))))

        return false
    end
end