-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ShareSheet.ShareSheet.Utils.formatPeoplePickerUserInfo
-- Decompile time: 1.77 ms

return {
    formatDescription = function(a1) -- Line: 16; types: a1: table
        local v1 = {}

        for i, j in a1 do
            if j.username ~= nil and j.username ~= "" then
                table.insert(v1, (("@%*"):format(j.username)))
            end
        end

        return table.concat(v1, ", ")
    end,
    formatTitle = function(a1) -- Line: 8; types: a1: table
        local v1 = table.create(#a1)

        for i, j in a1 do
            v1[i] = j.displayName
        end

        return table.concat(v1, ", ")
    end,
}