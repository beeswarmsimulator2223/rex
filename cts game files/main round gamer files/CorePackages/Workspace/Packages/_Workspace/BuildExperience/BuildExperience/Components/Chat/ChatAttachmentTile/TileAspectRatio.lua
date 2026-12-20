-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Chat.ChatAttachmentTile.TileAspectRatio
-- Decompile time: 0.63 ms

return {
    Landscape = 1.3333333333333333,
    Portrait = 0.75,
    Square = 1,
    fit = function(a1) -- Line: 7; types: a1: number
        if a1 > 0 and a1 < (1 / 0) then
            if a1 > 1.05 then
                return 1.3333333333333333
            end

            if a1 < 0.95 then
                return 0.75
            end

            return 1
        end

        error((("TileAspectRatio.fit needs a positive, finite aspect ratio, got %*"):format(a1)))

        return 1
    end,
}