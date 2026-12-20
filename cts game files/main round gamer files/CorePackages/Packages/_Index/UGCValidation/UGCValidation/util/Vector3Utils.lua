-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.util.Vector3Utils
-- Decompile time: 1.45 ms

return {
    isInRange = function(a1, a2, a3, a4) -- Line: 3; types: a1: vector, a2: vector, a3: vector, a4: boolean?
        local v1

        if a4 == true then
            v1 = false

            if a2.X < a1.X then
                v1 = false

                if a1.X < a3.X then
                    v1 = false

                    if a2.Y < a1.Y then
                        v1 = false

                        if a1.Y < a3.Y then
                            v1 = false

                            if a2.Z < a1.Z then
                                v1 = a1.Z < a3.Z
                            end
                        end
                    end
                end
            end

            return v1
        end

        v1 = false

        if a2.X <= a1.X then
            v1 = false

            if a1.X <= a3.X then
                v1 = false

                if a2.Y <= a1.Y then
                    v1 = false

                    if a1.Y <= a3.Y then
                        v1 = false

                        if a2.Z <= a1.Z then
                            v1 = a1.Z <= a3.Z
                        end
                    end
                end
            end
        end

        return v1
    end,
    isFirstLessOrEqual = function(a1, a2) -- Line: 10; types: a1: vector, a2: vector
        local v1 = false

        if a1.X <= a2.X then
            v1 = false

            if a1.Y <= a2.Y then
                v1 = a1.Z <= a2.Z
            end
        end

        return v1
    end,
}