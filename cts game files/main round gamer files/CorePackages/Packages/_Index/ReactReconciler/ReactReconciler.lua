-- Script path: game:GetService("CorePackages").Packages._Index.ReactReconciler.ReactReconciler
-- Decompile time: 0.97 ms

require(script.ReactInternalTypes)
require(script.ReactRootTags)
require(script.ReactFiberHostConfig)
require(script["ReactFiberHotReloading.new"])

return function(a1) -- Line: 39
    local ReactFiberHostConfig = require(script.ReactFiberHostConfig)

    for i, j in a1 do
        ReactFiberHostConfig[i] = j
    end

    return require(script.ReactFiberReconciler)
end