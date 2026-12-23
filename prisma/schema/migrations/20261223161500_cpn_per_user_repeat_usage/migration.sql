-- CPN-E06b: allow repeat coupon usage per user up to maxUsesPerUser (or unlimited when null)
-- Drop the per-(coupon,user) uniqueness constraint and replace with a non-unique composite index.
DROP INDEX IF EXISTS "CouponUsage_couponId_userId_key";

-- CreateIndex
CREATE INDEX "CouponUsage_couponId_userId_idx" ON "CouponUsage"("couponId", "userId");
