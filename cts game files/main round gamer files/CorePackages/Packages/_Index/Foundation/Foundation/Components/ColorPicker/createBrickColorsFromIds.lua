-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.ColorPicker.createBrickColorsFromIds
-- Decompile time: 0.82 ms

return function(a1) -- Line: 8; types: a1: table
    local err, success
    local v1 = {}
    local v2 = nil
    local v3 = nil

    for i, j in a1, v2, v3 do
        success, err = pcall(BrickColor.new, j)

        if not success or not err then
            warn((("createBrickColorsFromIds: Failed to create BrickColor with ID %*"):format(j)))
        else
            table.insert(v1, err)
        end
    end

    return v1
end