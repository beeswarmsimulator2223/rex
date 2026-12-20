-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.util.CollisionTestUtil
-- Decompile time: 2.04 ms

return {
    pointInAxisAlignedBounds = function(a1, a2, a3) -- Line: 7; types: a1: vector, a2: vector, a3: vector
        local v1 = a1 - a2
        local v2 = false
        local X = v1.X

        if -a3.X / 2 <= X then
            v2 = false

            if v1.X <= a3.X / 2 then
                v2 = false
                local Y = v1.Y

                if -a3.Y / 2 <= Y then
                    v2 = false

                    if v1.Y <= a3.Y / 2 then
                        v2 = false
                        local Z = v1.Z

                        if -a3.Z / 2 <= Z then
                            v2 = v1.Z <= a3.Z / 2
                        end
                    end
                end
            end
        end

        return v2
    end,
}