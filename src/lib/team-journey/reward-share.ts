/**
 * What one member receives from a team task reward. Mirrors the database:
 * `distribute_team_rewards_v2` pays every active member
 * `round(reward / members * bonus)` and `get_v5_upmark_factor` sets the
 * bonus (1.0 / 1.3 / 1.5 / 1.7 for 1 / 2 / 3 / 4+ members). Change both
 * together.
 */
export function teamSizeBonus(memberCount: number): number {
  if (memberCount <= 1) return 1;
  if (memberCount === 2) return 1.3;
  if (memberCount === 3) return 1.5;
  return 1.7;
}

export function memberShare(
  reward: number | null | undefined,
  memberCount: number
): number {
  const total = reward ?? 0;
  if (memberCount <= 1) return total;
  return Math.round((total / memberCount) * teamSizeBonus(memberCount));
}
