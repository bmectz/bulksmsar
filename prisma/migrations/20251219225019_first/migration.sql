/*
  Warnings:

  - The values [CAR_ACCESSORIES,CCTV,RESELLER_CAR,RESELLER_CCTV,BATTERY] on the enum `TechnicianType` will be removed. If these variants are still used in the database, this will fail.

*/
-- AlterEnum
BEGIN;
CREATE TYPE "TechnicianType_new" AS ENUM ('RESELLER_MIKOANI', 'RESELLER_NJE_YA_NCHI', 'RESELLER_KKOO', 'MAFUNDI', 'WALKING_CUSTOMERS');
ALTER TABLE "Technician" ALTER COLUMN "type" TYPE "TechnicianType_new" USING ("type"::text::"TechnicianType_new");
ALTER TYPE "TechnicianType" RENAME TO "TechnicianType_old";
ALTER TYPE "TechnicianType_new" RENAME TO "TechnicianType";
DROP TYPE "public"."TechnicianType_old";
COMMIT;
