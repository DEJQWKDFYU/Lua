local ReplicatedStorage = game:GetService("ReplicatedStorage")

local KickEvent = ReplicatedStorage:WaitForChild("KickEvent")

local BANNED_KEYWORDS = {
	dex = true,
	fly = true,
	inf = true,
	yield = true,
	vynixu = true,
	ac6 = true,
	savegame = true
}

KickEvent.OnServerEvent:Connect(function(player, word)
	-- sanity check
	if typeof(word) ~= "string" then
		player:Kick("[VHL GUARD] Detected !!")
		return
	end

	word = word:lower()

	if BANNED_KEYWORDS[word] then
		player:Kick(
			"[VHL GUARD] Detected !!"
		)
	else
		-- client a încercat să trimită fake data
		player:Kick("[VHL GUARD] Detected !!")
	end
end)
