-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.QRCodeDisplay.QRCodeDisplay.DisplayQRCodeFromMatrix.drawImage
-- Decompile time: 3.01 ms

return function(a1, a2, a3, a4, a5) -- Line: 1; types: a2: number, a3: table, a4: userdata, a5: number
    local v1, v2, v3
    local R = a4.R
    local G = a4.G
    local B = a4.B
    local v4 = 1 - a5
    local v5 = buffer.create(a2 * a2 * 4)
    local v6 = 0
    local v7 = a3

    for i = 1, a2 do
        for j = 1, a2 do
            v1 = math.floor((j - 1) / a2 * #v7) + 1

            if not (0 < v7[math.floor((i - 1) / a2 * #v7) + 1][v1]) then
                buffer.writeu8(v5, v6, 255)

                v2 = v6 + 1
                buffer.writeu8(v5, v2, 255)

                v2 = v6 + 2
                buffer.writeu8(v5, v2, 255)

                v2 = v6 + 3
                buffer.writeu8(v5, v2, 0)
            else
                v3 = R * 255
                buffer.writeu8(v5, v6, v3)

                v2 = v6 + 1
                v3 = G * 255

                buffer.writeu8(v5, v2, v3)

                v2 = v6 + 2
                v3 = B * 255

                buffer.writeu8(v5, v2, v3)

                v2 = v6 + 3
                v3 = v4 * 255

                buffer.writeu8(v5, v2, v3)
            end

            v6 = v6 + 4
        end
    end

    a1:WritePixelsBuffer(Vector2.new(0, 0), Vector2.new(a2, a2), v5)

    return v5
end