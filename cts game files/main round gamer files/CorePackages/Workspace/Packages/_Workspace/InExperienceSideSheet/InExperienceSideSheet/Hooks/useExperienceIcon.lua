-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceSideSheet.InExperienceSideSheet.Hooks.useExperienceIcon
-- Decompile time: 1.36 ms

local InExperienceSideSheet = script:FindFirstAncestor("InExperienceSideSheet")
local Parent = InExperienceSideSheet.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local getUniverseId = require(InExperienceSideSheet.Utils.getUniverseId)
local getRbxThumb = Foundation.Utility.getRbxThumb
local ThumbnailType = Foundation.Enums.ThumbnailType
local ThumbnailSize = Foundation.Enums.ThumbnailSize

return function()
    -- Line: 13
    -- upvalues: getUniverseId (val), React (val), getRbxThumb (val), ThumbnailType (val), ThumbnailSize (val)
    local u1 = getUniverseId()
    return React.useMemo(
        function() -- Line: 16; upvalues: u1 (val), getRbxThumb (upval), ThumbnailType (upval), ThumbnailSize (upval)
            if not u1 then
                return nil
            end

            return getRbxThumb(ThumbnailType.GameIcon, u1, ThumbnailSize.Small)
        end,
        {u1}
    )
end