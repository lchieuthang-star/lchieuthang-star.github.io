-- Đặt trong LocalScript (chỉ ảnh hưởng màn hình của người chơi đó)
local Lighting = game:GetService("Lighting")
local Workspace = game:GetService("Workspace")

local function enableLowGraphics()
	-- 1. Tắt bóng đổ toàn cục và hiệu ứng ánh sáng nặng
	Lighting.GlobalShadows = false
	Lighting.FogEnd = 9e9

	for _, obj in ipairs(Lighting:GetChildren()) do
		if obj:IsA("PostEffect") then -- Blur, Bloom, SunRays, DepthOfField...
			obj.Enabled = false
		end
	end

	-- 2. Giảm chất lượng bề mặt và tắt hiệu ứng hạt trong map
	for _, v in ipairs(Workspace:GetDescendants()) do
		if v:IsA("BasePart") then
			v.Material = Enum.Material.Plastic -- Bỏ vật liệu phản chiếu nặng
			v.CastShadow = false
		elseif v:IsA("Decal") or v:IsA("Texture") then
			v.Transparency = 1 -- Ẩn ảnh dán (không xóa hẳn để dễ bật lại)
		elseif v:IsA("ParticleEmitter") or v:IsA("Trail") or v:IsA("Beam") then
			v.Enabled = false
		end
	end
end

enableLowGraphics()
