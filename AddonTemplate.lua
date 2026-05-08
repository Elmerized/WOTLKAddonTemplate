local AddonTemplate = CreateFrame("Frame")
_G["AddonTemplate"] = AddonTemplate

function AddonTemplate:PLAYER_LOGIN()
    print('loaded - AddonTemplate')
end

function AddonTemplate:PLAYER_LOGOUT()
end

AddonTemplate:SetScript("OnEvent", function(self, event, ...)
    if self[event] then
        self[event](self, event, ...)
    end
end)

AddonTemplate:RegisterEvent("PLAYER_LOGIN")
AddonTemplate:RegisterEvent("PLAYER_LOGOUT")
