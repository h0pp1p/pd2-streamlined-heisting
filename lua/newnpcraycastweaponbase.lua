if Network:is_client() then
	return
end


-- Disable player skills and ammo types affecting NPC weapons
function NewNPCRaycastWeaponBase:_update_stats_values(...)
	local can_shoot_through_shield = self._can_shoot_through_shield
	local can_shoot_through_enemy = self._can_shoot_through_enemy
	local can_shoot_through_wall = self._can_shoot_through_wall
	local bullet_class = self._bullet_class
	local bullet_slotmask = self._bullet_slotmask
	local blank_slotmask = self._blank_slotmask

	NewRaycastWeaponBase._update_stats_values(self, ...)

	self._can_shoot_through_shield = can_shoot_through_shield
	self._can_shoot_through_enemy = can_shoot_through_enemy
	self._can_shoot_through_wall = can_shoot_through_wall
	self._bullet_class = bullet_class
	self._bullet_slotmask = bullet_slotmask
	self._blank_slotmask = blank_slotmask
end

function NewNPCRaycastWeaponBase:get_add_head_shot_mul()
end

function NewNPCRaycastWeaponBase:is_stagger()
end
