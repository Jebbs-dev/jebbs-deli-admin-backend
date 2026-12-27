-- "id" held Paystack's own transaction id. Keep those values as "paystackId".
ALTER TABLE "paystack_transactions" RENAME COLUMN "id" TO "paystackId";
ALTER INDEX "paystack_transactions_id_key" RENAME TO "paystack_transactions_paystackId_key";
-- Duplicates the unique index above.
DROP INDEX "paystack_transactions_id_idx";

-- The table had no primary key. New rows get their id from Prisma, so the
-- database default is only needed to fill existing rows.
ALTER TABLE "paystack_transactions" ADD COLUMN "id" TEXT NOT NULL DEFAULT gen_random_uuid()::text;
ALTER TABLE "paystack_transactions" ALTER COLUMN "id" DROP DEFAULT;
ALTER TABLE "paystack_transactions" ADD CONSTRAINT "paystack_transactions_pkey" PRIMARY KEY ("id");

ALTER TABLE "addresses" ADD COLUMN "updatedAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE "addresses" ALTER COLUMN "updatedAt" DROP DEFAULT;

-- An order can have several payment attempts; "payments_orderId_idx" covers lookups.
DROP INDEX "payments_orderId_key";
