// import { z } from "zod";
// import { insertTechnitianSchema } from "@/lib/validators";

//these are applicable when saving data to database, but you are not going to have some of them as fprm input
// validator.ts has all those fields that we will have in form inputs, so it validates.

// export type Technitians = z.infer<typeof insertTechnitianSchema> & {
//   id: string;
//   createdAt: Date;
// };

export type Technician = {
  id: string;
  name: string;
  phone: string;
  type:
    | "RESELLER_MIKOANI"
    | "RESELLER_NJE_YA_NCHI"
    | "RESELLER_KKOO"
    | "MAFUNDI"
    | "WALKING_CUSTOMERS";
  verified: boolean;
  createdAt: string;
};
