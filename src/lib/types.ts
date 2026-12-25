export type Role="admin";
export type Profile={id:string;full_name:string;role:Role;is_active:boolean;created_at:string};
export const roleNames:Record<Role,string>={admin:"ADMIN"};
export const roleDescriptions:Record<Role,string>={
 admin:"Administrateur unique - Accès total à tous les modules et paramètres."
};