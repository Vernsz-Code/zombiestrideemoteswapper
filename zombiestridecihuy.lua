local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local player = Players.LocalPlayer

-- Fungsi untuk mencari "BoldMarch" secara otomatis di ReplicatedStorage
local function getBoldMarchAnimation()
	-- Parameter 'true' membuat pencarian secara rekursif ke seluruh isi folder/subfolder
	local boldMarch = ReplicatedStorage:FindFirstChild("FlashingLights", true)
	
	if not boldMarch then
		warn("Objek 'BoldMarch' tidak ditemukan di ReplicatedStorage!")
		return nil
	end
	
	-- Mencari objek AnimationClassic atau Animation biasa di dalamnya
	local animation = boldMarch:FindFirstChild("AnimationClassic") or boldMarch:FindFirstChildOfClass("Animation")
	
	if not animation then
		warn("Animation tidak ditemukan di dalam BoldMarch!")
		return nil
	end
	
	return animation
end

-- Ambil objek animasi awal
local animationObject = getBoldMarchAnimation()
local OriginalID = animationObject and animationObject.AnimationId or ""

local BoldMarchIDs = {
	"rbxassetid://125497596837433",
	"rbxassetid://84248734120911",
	"rbxassetid://73383479205643",
	OriginalID, -- Menggunakan ID asli sebagai default
}

local selectedIndex = 3

local function changeBoldMarchAnimation(index)
	if index < 1 or index > #BoldMarchIDs then
		warn("Pilihan tidak valid! Gunakan 1-"..#BoldMarchIDs)
		return
	end
	
	local animObj = getBoldMarchAnimation()
	if animObj then
		selectedIndex = index
		animObj.AnimationId = BoldMarchIDs[index]
		print("Animasi BoldMarch berhasil diubah ke opsi: " .. index)
	end
end

-- Command di chat
player.Chatted:Connect(function(message)
	local msg = message:lower()
	
	if msg == "zs 1" or msg == "zs1" then
		changeBoldMarchAnimation(1)
	elseif msg == "zs 2" or msg == "zs2" then
		changeBoldMarchAnimation(2)
	elseif msg == "zs 3" or msg == "zs3" then
		changeBoldMarchAnimation(3)
	elseif msg == "bold" then
		changeBoldMarchAnimation(4)
	end
end)

task.wait(3)
changeBoldMarchAnimation(3)
