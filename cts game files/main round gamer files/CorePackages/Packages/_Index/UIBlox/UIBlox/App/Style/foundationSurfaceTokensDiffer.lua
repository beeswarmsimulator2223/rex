-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.Style.foundationSurfaceTokensDiffer
-- Decompile time: 0.67 ms

require(script.Parent.StyleTypes)
return function(a1, a2) -- Line: 5
    if a1 ~= nil and a2 ~= nil then
        local v1 = true

        if a1.Color.Surface.Surface_0.Color3
            == a2.Color.Surface.Surface_0.Color3 then
            v1 = true

            if a1.Color.Surface.Surface_100.Color3
                == a2.Color.Surface.Surface_100.Color3 then
                v1 = true

                if a1.Color.Surface.Surface_200.Color3
                    == a2.Color.Surface.Surface_200.Color3 then
                    v1 = a1.Color.Surface.Surface_300.Color3
                        ~= a2.Color.Surface.Surface_300.Color3
                end
            end
        end

        return v1
    end

    return false
end