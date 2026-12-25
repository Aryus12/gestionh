 'use client';
import {createContext,useContext,useEffect,useState} from "react";
import type {Session} from "@supabase/supabase-js";
import {createClient} from "@/lib/supabase/client";
import type {Profile} from "@/lib/types";
type AuthState={session:Session|null;profile:Profile|null;loading:boolean;refresh:()=>Promise<void>};
const Ctx=createContext<AuthState>({session:null,profile:null,loading:true,refresh:async()=>{}});
export function AuthProvider({children}:{children:React.ReactNode}){
 const [session,setSession]=useState<Session|null>(null),[profile,setProfile]=useState<Profile|null>(null),[loading,setLoading]=useState(true);
 const supabase=createClient();
 const load=async(s:Session|null)=>{setSession(s);if(s?.user){const {data}=await supabase.from("profiles").select("*").eq("id",s.user.id).maybeSingle();setProfile(data as Profile|null);}else setProfile(null);setLoading(false);};
 useEffect(()=>{supabase.auth.getSession().then(({data})=>load(data.session));const {data:{subscription}}=supabase.auth.onAuthStateChange((_e,s)=>{void load(s)});return()=>subscription.unsubscribe();},[]);
 return <Ctx.Provider value={{session,profile,loading,refresh:async()=>{const {data}=await supabase.auth.getSession();await load(data.session)}}}>{children}</Ctx.Provider>;
}
export const useAuth=()=>useContext(Ctx);