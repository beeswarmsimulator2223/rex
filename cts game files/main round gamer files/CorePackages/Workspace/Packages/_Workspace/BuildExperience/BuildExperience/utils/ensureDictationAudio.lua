-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.utils.ensureDictationAudio
-- Decompile time: 0.82 ms

return function() -- Line: 5
    if game.PlaceId ~= 0 then
        return
    end

    pcall(function() -- Line: 9
        local SoundService = game:GetService("SoundService")
        local OutputDevices = SoundService:GetOutputDevices()

        if type(OutputDevices) == "table" and #OutputDevices == 0 then
            SoundService:SetSoundEnabled(true)
        end
    end)
end