-- CreateEnum
CREATE TYPE "FollowUpState" AS ENUM ('PENDING', 'DONE', 'NOT_APPLICABLE');

-- Rename old boolean columns temporarily
ALTER TABLE "Application" RENAME COLUMN "followUp1Week" TO "followUp1Week_old";
ALTER TABLE "Application" RENAME COLUMN "followUp2Week" TO "followUp2Week_old";
ALTER TABLE "Application" RENAME COLUMN "followUp3Day" TO "followUp3Day_old";

-- Add new enum columns
ALTER TABLE "Application" ADD COLUMN "followUp1Week" "FollowUpState" NOT NULL DEFAULT 'PENDING';
ALTER TABLE "Application" ADD COLUMN "followUp2Week" "FollowUpState" NOT NULL DEFAULT 'PENDING';
ALTER TABLE "Application" ADD COLUMN "followUp3Day" "FollowUpState" NOT NULL DEFAULT 'PENDING';

-- Convert old boolean values into new enum values
UPDATE "Application" SET "followUp1Week" = CASE WHEN "followUp1Week_old" = true THEN 'DONE'::"FollowUpState" ELSE 'PENDING'::"FollowUpState" END;
UPDATE "Application" SET "followUp2Week" = CASE WHEN "followUp2Week_old" = true THEN 'DONE'::"FollowUpState" ELSE 'PENDING'::"FollowUpState" END;
UPDATE "Application" SET "followUp3Day" = CASE WHEN "followUp3Day_old" = true THEN 'DONE'::"FollowUpState" ELSE 'PENDING'::"FollowUpState" END;

-- Drop the old boolean columns
ALTER TABLE "Application" DROP COLUMN "followUp1Week_old";
ALTER TABLE "Application" DROP COLUMN "followUp2Week_old";
ALTER TABLE "Application" DROP COLUMN "followUp3Day_old";